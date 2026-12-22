"""Local HTTP bridge: MT4 EA (WebRequest) -> IQ Option Streamable-HTTP MCP."""

import ctypes
from ctypes import wintypes
from datetime import date
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import io
import json
import os
from pathlib import Path
import sys
import threading
import time
import urllib.error
import urllib.parse

# ================= 配置区 =================
HOST = "127.0.0.1"
PORT = 80

# "training" = 模拟账户 (demo), "regular" = 实盘账户 (real money)
ACCOUNT_TYPE = "training"
# 默认预热/校验的市场（与 MT4 默认 IQ_Market 一致）
DEFAULT_MARKET = "binary-options"

# 本地代理设置（留空 "" 则直连；默认走本机 10808 端口 HTTP 代理）
PROXY_URL = "http://127.0.0.1:7896"

ALLOWED_MARKETS = {"binary-options", "turbo-options", "digital-options", "blitz-options"}
# MT4 图表品种名 -> IQ Option 品种名映射（若在 MT4 的 IQ_Symbol 里直接填了 IQ 名称如 "EUR/USD"，会直接使用）未收录的冷门品种，可以在下面自己添加
MT4_TO_IQ_SYMBOLS = {
    "EURUSD": "EUR/USD",
    "GBPUSD": "GBP/USD",
    "USDJPY": "USD/JPY",
    "AUDUSD": "AUD/USD",
    "XAUUSD": "Gold",
    "GOLD": "Gold",
    "XAGUSD": "Silver",
    "SILVER": "Silver",
    "BTCUSD": "Bitcoin",
    "ETHUSD": "Ethereum",
}
TIMEFRAME_SECONDS = {"M1": 60, "M5": 300, "M15": 900, "H1": 3600}

# 风控与防重配置
DEDUP_COOLDOWN_SEC = 10       # 同品种+周期+方向 最小间隔秒数
SAME_BAR_DEDUP = False        # 同一根K线内不重复下单开关 (False=关闭, True=开启)
MAX_ORDERS_PER_HOUR = 10      # 每小时最大下单次数
MAX_ORDERS_PER_DAY = 30       # 当日最大下单次数
MIN_LEAD_SECONDS = 30         # 距本根K线收盘不足该秒数时，自动顺延至下一根K线收盘下单
MIN_PROFIT_PERCENT = 70       # 最低收益率(%)限制，低于该值不下单 (0=不限制)
# ==========================================

MCP_URLS = {
    "binary-options": "https://binary-options.mcp.iqoption.com",
    "turbo-options": "https://turbo-options.mcp.iqoption.com",
    "digital-options": "https://digital-options.mcp.iqoption.com",
    "blitz-options": "https://blitz-options.mcp.iqoption.com",
}
# 加密令牌存放在当前用户本机 AppData\Local 下，不随 MQL4 目录打包/同步
TOKEN_FILE = Path(os.environ.get("LOCALAPPDATA", Path.home())) / "IQ_Option_Bridge" / "token.dpapi"


class _DATA_BLOB(ctypes.Structure):
    _fields_ = [("cbData", wintypes.DWORD), ("pbData", ctypes.POINTER(ctypes.c_byte))]


_crypt32 = ctypes.windll.crypt32
_kernel32 = ctypes.windll.kernel32
_CRYPTPROTECT_UI_FORBIDDEN = 0x1


def _dpapi_call(fn, data: bytes) -> bytes:
    buf = ctypes.create_string_buffer(data, len(data))
    blob_in = _DATA_BLOB(len(data), ctypes.cast(buf, ctypes.POINTER(ctypes.c_byte)))
    blob_out = _DATA_BLOB()
    if not fn(ctypes.byref(blob_in), None, None, None, None, _CRYPTPROTECT_UI_FORBIDDEN, ctypes.byref(blob_out)):
        raise ctypes.WinError()
    try:
        return ctypes.string_at(blob_out.pbData, blob_out.cbData)
    finally:
        _kernel32.LocalFree(blob_out.pbData)


def dpapi_encrypt(plaintext: str) -> bytes:
    return _dpapi_call(_crypt32.CryptProtectData, plaintext.encode("utf-8"))


def dpapi_decrypt(ciphertext: bytes) -> str:
    return _dpapi_call(_crypt32.CryptUnprotectData, ciphertext).decode("utf-8")


def _is_valid_token(token: str) -> bool:
    return len(token) >= 16 and all(33 <= ord(ch) <= 126 for ch in token)


def load_or_prompt_token(force_prompt: bool = False) -> str:
    if not force_prompt and TOKEN_FILE.exists():
        try:
            raw = dpapi_decrypt(TOKEN_FILE.read_bytes()).strip()
            if raw.lower().startswith("bearer "):
                raw = raw[7:].strip()
            if _is_valid_token(raw):
                return f"Bearer {raw}"
            print("检测到本机保存的令牌格式无效（可能误录入了控制字符），需要重新输入。")
        except Exception as e:
            print(f"本机加密令牌读取/解密失败 ({e})，需要重新输入。")

    if not TOKEN_FILE.exists() and not force_prompt:
        print(f"未检测到本机加密令牌文件: {TOKEN_FILE}")
    while True:
        token = input("请粘贴 IQ Option MCP 新令牌 (仅支持 Ctrl + V 粘贴，回车确认): ").strip()
        if token.lower().startswith("bearer "):
            token = token[7:].strip()
        if _is_valid_token(token):
            break
        print("令牌格式无效（长度需>=16且不能包含空格或控制字符），请重新粘贴。")

    TOKEN_FILE.parent.mkdir(parents=True, exist_ok=True)
    TOKEN_FILE.write_bytes(dpapi_encrypt(token))
    os.system("cls")
    print(f"新令牌已使用 Windows DPAPI 加密保存至: {TOKEN_FILE}（已清屏隐藏明文）")
    return f"Bearer {token}"


class McpClient:
    """Minimal Streamable-HTTP JSON-RPC client for one IQ Option MCP endpoint."""

    def __init__(self, url: str, auth_header: str):
        self.url = url
        parsed = urllib.parse.urlparse(url)
        self._host = parsed.hostname or ""
        self._port = parsed.port or 443
        self._path = parsed.path or "/"
        self.auth_header = auth_header
        self.session_id: str | None = None
        self._req_id = 0
        self._lock = threading.Lock()
        self._proxy_url: str | None = None
        self._conn: http.client.HTTPSConnection | None = None
        self.set_proxy(PROXY_URL)

    def _close_conn(self) -> None:
        if self._conn is not None:
            try:
                self._conn.close()
            except Exception:
                pass
            self._conn = None

    def _get_conn(self) -> http.client.HTTPSConnection:
        if self._conn is not None:
            return self._conn
        if self._proxy_url:
            p = urllib.parse.urlparse(self._proxy_url)
            conn = http.client.HTTPSConnection(p.hostname, p.port or 80, timeout=15)
            conn.set_tunnel(self._host, self._port)
        else:
            conn = http.client.HTTPSConnection(self._host, self._port, timeout=15)
        self._conn = conn
        return conn

    def set_proxy(self, proxy_url: str) -> None:
        proxy_url = proxy_url.strip()
        with self._lock:
            if proxy_url == self._proxy_url and self._conn is not None:
                return
            self._proxy_url = proxy_url
            self._close_conn()

    def _post(self, method: str, params: dict | None = None, is_notify: bool = False) -> dict | None:
        payload: dict = {"jsonrpc": "2.0", "method": method}
        if params is not None:
            payload["params"] = params
        if not is_notify:
            self._req_id += 1
            payload["id"] = self._req_id

        body_bytes = json.dumps(payload).encode("utf-8")
        headers = {
            "Authorization": self.auth_header,
            "Content-Type": "application/json",
            "Accept": "application/json, text/event-stream",
            "Connection": "keep-alive",
        }
        if self.session_id:
            headers["Mcp-Session-Id"] = self.session_id

        for attempt in range(2):
            try:
                conn = self._get_conn()
                conn.request("POST", self._path, body=body_bytes, headers=headers)
                resp = conn.getresponse()
                raw_bytes = resp.read()
                if resp.status >= 400:
                    raise urllib.error.HTTPError(
                        self.url, resp.status, resp.reason, resp.headers, io.BytesIO(raw_bytes)
                    )
                sid = resp.getheader("Mcp-Session-Id")
                if sid:
                    self.session_id = sid
                raw = raw_bytes.decode("utf-8", errors="replace").strip()
                return json.loads(raw) if raw else None
            except urllib.error.HTTPError:
                raise
            except (http.client.HTTPException, OSError):
                # Keep-Alive 连接若被远端或代理空闲断开，自动重连一次
                self._close_conn()
                if attempt == 1:
                    raise

    def ensure_session(self) -> None:
        if self.session_id:
            return
        self._post(
            "initialize",
            {
                "protocolVersion": "2025-03-26",
                "capabilities": {},
                "clientInfo": {"name": "mt4-iq-bridge", "version": "1.0"},
            },
        )
        self._post("notifications/initialized", {}, is_notify=True)

    def call_tool(self, name: str, arguments: dict) -> dict:
        with self._lock:
            self.ensure_session()
            try:
                res = self._post("tools/call", {"name": name, "arguments": arguments})
            except urllib.error.HTTPError as e:
                if e.code != 404:
                    raise
                print(f"[SESSION] {self._host} 会话已过期 (HTTP 404)，自动重建会话并重试...", flush=True)
                self.session_id = None
                self._close_conn()
                self.ensure_session()
                res = self._post("tools/call", {"name": name, "arguments": arguments})
            # Session expired on server side (JSON-RPC error): re-init once and retry.
            if res and "error" in res and "session" in str(res["error"]).lower():
                self.session_id = None
                self.ensure_session()
                res = self._post("tools/call", {"name": name, "arguments": arguments})
            return res or {}


class RiskGuard:
    """Thread-safe deduplication and hourly/daily order rate limiter."""

    def __init__(self) -> None:
        self._lock = threading.Lock()
        self._recent_keys: dict[tuple, float] = {}
        self._bar_keys: set[tuple] = set()
        self._hour_timestamps: list[float] = []
        self._day_date: date = date.today()
        self._day_count: int = 0

    def check_and_reserve(self, cooldown_key: tuple, bar_key: tuple) -> tuple[bool, str]:
        now = time.time()
        today = date.today()
        with self._lock:
            if today != self._day_date:
                self._day_date = today
                self._day_count = 0

            if SAME_BAR_DEDUP and bar_key[-1] > 0 and bar_key in self._bar_keys:
                return False, "same_bar_duplicate_blocked"

            last_ts = self._recent_keys.get(cooldown_key)
            if last_ts is not None and (now - last_ts) < DEDUP_COOLDOWN_SEC:
                return False, f"duplicate_order_blocked (cooldown {DEDUP_COOLDOWN_SEC}s)"

            cutoff = now - 3600.0
            self._hour_timestamps = [t for t in self._hour_timestamps if t > cutoff]
            if len(self._hour_timestamps) >= MAX_ORDERS_PER_HOUR:
                return False, f"hourly_limit_reached ({MAX_ORDERS_PER_HOUR}/h)"

            if self._day_count >= MAX_ORDERS_PER_DAY:
                return False, f"daily_limit_reached ({MAX_ORDERS_PER_DAY}/day)"

            # Reserve slot before network call to block concurrent duplicates.
            self._recent_keys[cooldown_key] = now
            if SAME_BAR_DEDUP and bar_key[-1] > 0:
                self._bar_keys.add(bar_key)
            self._hour_timestamps.append(now)
            self._day_count += 1
            return True, "ok"

    def rollback(self, cooldown_key: tuple, bar_key: tuple) -> None:
        """Release quota if order failed before execution (e.g. validation/read-only)."""
        with self._lock:
            self._recent_keys.pop(cooldown_key, None)
            self._bar_keys.discard(bar_key)
            if self._hour_timestamps:
                self._hour_timestamps.pop()
            if self._day_count > 0:
                self._day_count -= 1


def normalize_symbol(raw: str) -> str | None:
    raw = raw.strip()
    if not raw:
        return None
    # 若已填写 IQ Option 名称（例如 "EUR/USD"、"XAU/USD"、"EUR/USD (OTC)"），直接使用
    if "/" in raw or " " in raw:
        return raw
    cleaned = "".join(ch for ch in raw.upper() if ch.isalpha())
    for key, iq_name in MT4_TO_IQ_SYMBOLS.items():
        if cleaned.startswith(key):
            return iq_name
    return raw


def parse_iso_utc(ts_str: str) -> int:
    # Format: "2026-12-01T16:52:00Z"
    from datetime import datetime, timezone

    return int(datetime.strptime(ts_str, "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=timezone.utc).timestamp())


_BALANCE_CACHE: dict[tuple[int, str], int] = {}
_ASSET_CACHE: dict[tuple[str, str], dict] = {}
_LAST_PRE_BALANCE: dict[str, float] = {}


def fetch_balance(client: McpClient, account_type: str) -> tuple[int, float]:
    res = client.call_tool("list_balances", {"types": "ALL"})
    balances = res.get("result", {}).get("structuredContent", {}).get("balances", [])
    for b in balances:
        btype = b.get("type")
        if btype:
            _BALANCE_CACHE[(id(client), btype)] = int(b["balance_id"])
            _LAST_PRE_BALANCE.setdefault(btype, float(b["amount"]))
        if btype == account_type:
            return int(b["balance_id"]), float(b["amount"])
    raise RuntimeError(f"Balance type '{account_type}' not found in {balances}")


def fetch_balance_cached(client: McpClient, account_type: str) -> tuple[int, float]:
    key = (id(client), account_type)
    if key in _BALANCE_CACHE and account_type in _LAST_PRE_BALANCE:
        return _BALANCE_CACHE[key], _LAST_PRE_BALANCE[account_type]
    return fetch_balance(client, account_type)


def get_cached_asset(client: McpClient, market: str, iq_symbol: str, force_refresh: bool = False) -> dict | None:
    key = (market, iq_symbol)
    if not force_refresh and key in _ASSET_CACHE:
        return _ASSET_CACHE[key]
    assets_res = client.call_tool("list_assets", {"only_enabled": True})
    assets = assets_res.get("result", {}).get("structuredContent", {}).get("assets", [])
    found = False
    for a in assets:
        if a.get("is_open") and a.get("name"):
            _ASSET_CACHE[(market, a["name"])] = a
            if a["name"] == iq_symbol:
                found = True
    if force_refresh and not found:
        _ASSET_CACHE.pop(key, None)
    return _ASSET_CACHE.get(key)


def execute_signal(clients: dict[str, McpClient], guard: RiskGuard, data: dict) -> tuple[int, dict]:
    account_type = str(data.get("account_type", ACCOUNT_TYPE)).strip().lower()
    if account_type not in {"training", "regular"}:
        return 400, {"ok": False, "error": f"unsupported account_type: {account_type}"}

    proxy_url = str(data["proxy_url"]).strip() if "proxy_url" in data else PROXY_URL

    market = str(data.get("market", DEFAULT_MARKET)).strip()
    if market not in ALLOWED_MARKETS:
        return 400, {"ok": False, "error": f"unsupported market: {market}"}

    iq_symbol = normalize_symbol(str(data.get("symbol", "")))
    if not iq_symbol:
        return 400, {"ok": False, "error": f"unsupported symbol: {data.get('symbol')}"}

    direction = str(data.get("direction", "")).lower().strip()
    if direction not in {"call", "put"}:
        return 400, {"ok": False, "error": f"invalid direction: {direction} (use call or put)"}

    amount = float(data.get("amount", 0))
    if amount <= 0:
        return 400, {"ok": False, "error": "amount must be > 0"}

    now = int(time.time())
    if market == "blitz-options":
        try:
            blitz_seconds = int(data.get("blitz_seconds", 0))
        except (TypeError, ValueError):
            return 400, {"ok": False, "error": f"invalid blitz_seconds: {data.get('blitz_seconds')}"}
        if blitz_seconds <= 0:
            return 400, {"ok": False, "error": "blitz_seconds must be > 0"}
        tf_sec = 0
        bar_open = 0
        target_close = 0
        cooldown_key = (market, iq_symbol, blitz_seconds, direction)
        bar_key = (market, iq_symbol, blitz_seconds, direction, 0)
    else:
        tf = str(data.get("timeframe", "")).upper().strip()
        if tf not in TIMEFRAME_SECONDS:
            return 400, {"ok": False, "error": f"unsupported timeframe: {tf} (use M1, M5, M15 or H1)"}
        if market == "digital-options" and tf == "H1":
            return 400, {"ok": False, "error": "digital-options does not support H1 (use M1/M5/M15 or binary-options)"}
        tf_sec = TIMEFRAME_SECONDS[tf]
        bar_open = (now // tf_sec) * tf_sec
        target_close = bar_open + tf_sec
        # 距本根K线收盘不足 MIN_LEAD_SECONDS 时，顺延到下一根K线收盘
        remain = target_close - now
        if remain < MIN_LEAD_SECONDS:
            target_close += tf_sec
            print(f"[ROLLOVER] {iq_symbol} {tf} 距本根收盘仅剩 {remain} 秒 (<{MIN_LEAD_SECONDS}秒)，已顺延至下一根K线收盘 ({target_close})", flush=True)
        # M1/M5 二元期权，或 M15 距离当前K线收盘剩余 <= 5分钟(300秒) 时，自动路由到 turbo-options 确保下在当前K线
        if market == "binary-options" and (tf in {"M1", "M5"} or (target_close - now) <= 300):
            market = "turbo-options"
        cooldown_key = (market, iq_symbol, tf, direction)
        bar_key = (market, iq_symbol, tf, direction, bar_open)

    allowed, reason = guard.check_and_reserve(cooldown_key, bar_key)
    if not allowed:
        return 429, {"ok": False, "error": reason}

    client = clients[market]
    try:
        client.set_proxy(proxy_url)
        balance_id, pre_balance = fetch_balance_cached(client, account_type)

        if market in {"binary-options", "turbo-options", "blitz-options"}:
            asset = get_cached_asset(client, market, iq_symbol)
            if not asset:
                guard.rollback(cooldown_key, bar_key)
                return 404, {"ok": False, "error": f"asset '{iq_symbol}' not open on {market}"}

            asset_id = int(asset["asset_id"])
            profit_pct = float(asset.get("profit_percent", 0))
            if profit_pct < MIN_PROFIT_PERCENT:
                guard.rollback(cooldown_key, bar_key)
                return 400, {"ok": False, "error": f"profit_percent_too_low: 当前收益率 {profit_pct}% 低于最低限制 {MIN_PROFIT_PERCENT}%，已拦截下单"}

            if market == "blitz-options":
                avail_sizes = [int(x) for x in asset.get("expiration_sizes_seconds", [])]
                if blitz_seconds not in avail_sizes:
                    guard.rollback(cooldown_key, bar_key)
                    return 400, {"ok": False, "error": f"blitz_seconds {blitz_seconds} not available for {iq_symbol}; available={avail_sizes}"}
                trade_args = {
                    "balance_id": balance_id,
                    "asset_id": asset_id,
                    "direction": direction,
                    "amount": amount,
                    "expiration_size": blitz_seconds,
                    "profit_percent": asset["profit_percent"],
                }
            else:
                # 直接按本地计算的K线收盘时间戳提交，不再每次拉取 list_assets
                trade_args = {
                    "balance_id": balance_id,
                    "asset_id": asset_id,
                    "direction": direction,
                    "amount": amount,
                    "expired": target_close,
                    "profit_percent": asset["profit_percent"],
                }
        else:
            asset = get_cached_asset(client, market, iq_symbol)
            if not asset:
                guard.rollback(cooldown_key, bar_key)
                return 404, {"ok": False, "error": f"asset '{iq_symbol}' not open on {market}"}
            asset_id = int(asset["asset_id"])
            inst_res = client.call_tool("get_instruments", {"asset_id": asset_id, "direction": direction})
            groups = inst_res.get("result", {}).get("structuredContent", {}).get("instruments", [])
            candidates = []
            for g in groups:
                if int(g.get("period_seconds", 0)) != tf_sec:
                    continue
                exp_ts = parse_iso_utc(g["expiration"])
                dl_ts = parse_iso_utc(g["deadline"])
                if now >= dl_ts or exp_ts < target_close:
                    continue
                spt = next((i for i in g.get("instruments", []) if i.get("strike") == "SPT"), None)
                if spt:
                    candidates.append((exp_ts, g["instrument_index"], spt["instrument_id"]))
            if not candidates:
                guard.rollback(cooldown_key, bar_key)
                return 400, {"ok": False, "error": f"no open {tf} SPT instrument for {iq_symbol}"}
            candidates.sort(key=lambda x: x[0])
            chosen_exp, inst_index, inst_id = candidates[0]
            trade_args = {
                "balance_id": balance_id,
                "asset_id": asset_id,
                "instrument_index": inst_index,
                "instrument_id": inst_id,
                "amount": amount,
            }

        trade_res = client.call_tool("place_trade", trade_args)
        if "error" in trade_res or trade_res.get("result", {}).get("isError"):
            guard.rollback(cooldown_key, bar_key)
            err_txt = str(trade_res).lower()
            if "profit_percent" in err_txt:
                old_p = trade_args.get("profit_percent")
                fresh = get_cached_asset(client, market, iq_symbol, force_refresh=True)
                new_p = fresh.get("profit_percent") if fresh else None
                msg = (
                    f"profit_percent_changed: 收益率已变动(原 {old_p}% -> 最新 {new_p}%)，已更新为最新收益率，请再次下单"
                    if new_p is not None
                    else f"profit_percent_changed: 收益率已变动(原 {old_p}%)且当前品种暂未开放，请稍后再试"
                )
                return 502, {"ok": False, "error": msg, "raw_error": trade_res}
            if any(k in err_txt for k in ("asset_not_available", "not found")):
                get_cached_asset(client, market, iq_symbol, force_refresh=True)
            return 502, {"ok": False, "error": trade_res}

        _LAST_PRE_BALANCE[account_type] = pre_balance
        print(f"[EXECUTED] {market} ({account_type}) -> {json.dumps(trade_args)}")
        return 200, {"ok": True, "account_type": account_type, "market": market, "pre_balance": pre_balance, "result": trade_res.get("result")}

    except urllib.error.HTTPError as e:
        guard.rollback(cooldown_key, bar_key)
        if e.code in (401, 403):
            TOKEN_FILE.unlink(missing_ok=True)
            print(f"[AUTH] 令牌无效或已失效 (HTTP {e.code})，已自动清除旧缓存，重启 bridge.py 后将提示输入新令牌。")
            return 401, {"ok": False, "error": f"token invalid/expired (HTTP {e.code}); restart bridge.py to re-enter"}
        return 502, {"ok": False, "error": f"HTTP {e.code}: {e.read().decode('utf-8', errors='replace')}"}
    except Exception as e:
        guard.rollback(cooldown_key, bar_key)
        return 500, {"ok": False, "error": str(e)}


def print_active_config(source: str, mt4: dict | None = None) -> None:
    addr = f"http://{HOST}/trade" if PORT == 80 else f"http://{HOST}:{PORT}/trade"
    acc_cn = "模拟账户 (training)" if ACCOUNT_TYPE == "training" else "实盘账户 (regular)"
    same_bar_cn = "开启" if SAME_BAR_DEDUP else "关闭"
    print(f"================ [{source}] 当前生效参数 ================")
    print(f"  1. 监听地址       : {addr}")
    print(f"  2. 账户类型       : {acc_cn}")
    print(f"  3. 本地代理       : {PROXY_URL or '直连 (无代理)'}")
    print(f"  4. 最小下单间隔   : {DEDUP_COOLDOWN_SEC} 秒")
    print(f"  5. 同K线防重开关  : {same_bar_cn}")
    print(f"  6. 每小时最大次数 : {MAX_ORDERS_PER_HOUR} 次")
    print(f"  7. 当日最大次数   : {MAX_ORDERS_PER_DAY} 次")
    print(f"  8. 收盘顺延阈值   : 距收盘不足 {MIN_LEAD_SECONDS} 秒时顺延至下一根K线")
    print(f"  9. 最低收益率限制 : {MIN_PROFIT_PERCENT}% (低于此值不下单)")
    if mt4:
        market = mt4.get("market", "-")
        market_labels = {
            "digital-options": "digital-options (数字期权)",
            "binary-options": "binary-options (二元期权)",
            "blitz-options": "blitz-options (闪电倒计时期权)",
        }
        market_cn = market_labels.get(market, market)
        sym = mt4.get("symbol") or "跟随当前图表"
        tf = mt4.get("timeframe") or "跟随当前图表"
        blitz_sec = mt4.get("blitz_seconds", "-")
        amount = mt4.get("amount", "-")
        print("  --- MT4 EA 同步参数 ---")
        print(f"  9.  期权市场      : {market_cn}")
        if market == "blitz-options":
            print(f"      Blitz到期秒数 : {blitz_sec} 秒")
        print(f"  10. 单笔下单金额  : {amount} USD")
        print(f"  11. 交易品种      : {sym}")
        print(f"  12. 交易周期      : {tf}")
    print("==========================================================", flush=True)


def _warm_market_async(client: McpClient, market: str, account_type: str, iq_symbol: str | None) -> None:
    def _warm() -> None:
        try:
            with client._lock:
                client.ensure_session()
            fetch_balance_cached(client, account_type)
            if iq_symbol:
                get_cached_asset(client, market, iq_symbol)
        except Exception:
            pass

    threading.Thread(target=_warm, daemon=True).start()


def apply_config(clients: dict[str, McpClient], data: dict) -> tuple[int, dict]:
    global ACCOUNT_TYPE, PROXY_URL
    if "account_type" in data:
        acc = str(data["account_type"]).strip().lower()
        if acc not in {"training", "regular"}:
            return 400, {"ok": False, "error": f"unsupported account_type: {acc}"}
        ACCOUNT_TYPE = acc
    if "proxy_url" in data:
        PROXY_URL = str(data["proxy_url"]).strip()
        for c in clients.values():
            c.set_proxy(PROXY_URL)
    print_active_config("MT4 热更新", data)

    # 按 MT4 当前选中的市场异步预热会话 + 余额ID + 品种缓存（不阻塞 /config 返回）
    target_market = str(data.get("market", "")).strip()
    tf = str(data.get("timeframe", "")).upper().strip()
    if target_market == "binary-options" and tf in {"M1", "M5"}:
        target_market = "turbo-options"
    iq_symbol = normalize_symbol(str(data.get("symbol", "")))
    if target_market in clients:
        _warm_market_async(clients[target_market], target_market, ACCOUNT_TYPE, iq_symbol)

    return 200, {"ok": True, "account_type": ACCOUNT_TYPE, "proxy_url": PROXY_URL}


def check_last_win(clients: dict[str, McpClient], data: dict) -> tuple[int, dict]:
    account_type = str(data.get("account_type", ACCOUNT_TYPE)).strip().lower()
    if account_type not in {"training", "regular"}:
        return 400, {"ok": False, "win": False, "error": f"unsupported account_type: {account_type}"}
    market = str(data.get("market", DEFAULT_MARKET)).strip()
    if market not in ALLOWED_MARKETS:
        market = DEFAULT_MARKET
    proxy_url = str(data["proxy_url"]).strip() if "proxy_url" in data else PROXY_URL

    client = clients[market]
    try:
        client.set_proxy(proxy_url)
        _, after_balance = fetch_balance(client, account_type)
        before_balance = _LAST_PRE_BALANCE.get(account_type)
        if before_balance is None:
            _LAST_PRE_BALANCE[account_type] = after_balance
            return 200, {"ok": True, "win": False, "before": after_balance, "after": after_balance}
        win = after_balance > (before_balance + 1e-6)
        _LAST_PRE_BALANCE[account_type] = after_balance
        print(f"[CHECK_WIN] {account_type}: before={before_balance:.2f} after={after_balance:.2f} -> win={win}")
        return 200, {"ok": True, "win": win, "before": before_balance, "after": after_balance}
    except Exception as e:
        return 500, {"ok": False, "win": False, "error": str(e)}


def make_handler(clients: dict[str, McpClient], guard: RiskGuard):
    class Handler(BaseHTTPRequestHandler):
        def do_POST(self) -> None:
            path = self.path.rstrip("/")
            if path not in {"/trade", "/config", "/check_win"}:
                self._send(404, {"ok": False, "error": "use POST /trade, /config or /check_win"})
                return
            length = int(self.headers.get("Content-Length", "0"))
            raw = self.rfile.read(length).decode("utf-8", errors="replace")
            try:
                data = json.loads(raw)
            except json.JSONDecodeError:
                self._send(400, {"ok": False, "error": "invalid json"})
                return
            if path == "/config":
                code, body = apply_config(clients, data)
            elif path == "/check_win":
                code, body = check_last_win(clients, data)
            else:
                code, body = execute_signal(clients, guard, data)
            self._send(code, body)

        def _send(self, code: int, body: dict) -> None:
            raw = json.dumps(body, ensure_ascii=False).encode("utf-8")
            try:
                self.send_response(code)
                self.send_header("Content-Type", "application/json; charset=utf-8")
                self.send_header("Content-Length", str(len(raw)))
                self.end_headers()
                self.wfile.write(raw)
            except (ConnectionResetError, BrokenPipeError):
                print("[HTTP] 客户端已提前断开连接 (可能是 MT4 请求超时)")

        def log_message(self, format: str, *args) -> None:
            print(f"[HTTP] {self.address_string()} - {format % args}")

    return Handler


def verify_clients_or_reprompt() -> dict[str, McpClient]:
    force = False
    while True:
        auth_header = load_or_prompt_token(force_prompt=force)
        clients = {m: McpClient(MCP_URLS[m], auth_header) for m in ALLOWED_MARKETS}
        try:
            print(f"[AUTH] 正在校验令牌有效性 ({DEFAULT_MARKET})...")
            res = clients[DEFAULT_MARKET].call_tool("get_capabilities", {})
            mode = res.get("result", {}).get("structuredContent", {}).get("mode", "")
            if mode == "none":
                print("[AUTH] 当前令牌无任何访问权限 (mode=none)，请重新输入新令牌。")
                force = True
                continue
            if mode == "read-only":
                print("[WARN] 当前令牌仅只读权限 (read-only)，无法下单，请在 IQ Option 后台勾选 Trade 权限。")
            else:
                print(f"[AUTH] 令牌校验通过 (mode={mode or 'ok'})。")
            return clients
        except urllib.error.HTTPError as e:
            if e.code in (400, 401, 403):
                print(f"[AUTH] 令牌无效、格式异常或已吊销 (HTTP {e.code})，请重新输入新令牌。")
                force = True
                continue
            print(f"[WARN] 启动校验返回 HTTP {e.code}，将继续启动服务。")
            return clients
        except Exception as e:
            print(f"[WARN] 启动网络校验未连通 ({e})，将继续启动服务（不清除已存令牌）。")
            return clients


def acquire_single_instance_mutex():
    """Ensure only one bridge instance runs on this Windows session."""
    mutex = _kernel32.CreateMutexW(None, False, "Local\\IQ_Option_Bridge_Lock")
    if _kernel32.GetLastError() == 183:  # ERROR_ALREADY_EXISTS
        print("[EXIT] 检测到已有 IQ_Option_Bridge.py 实例正在运行，请勿重复启动。")
        sys.exit(2)
    return mutex


def disable_quick_edit() -> None:
    """Disable Windows console QuickEdit mode so mouse clicks never freeze output."""
    h_stdin = _kernel32.GetStdHandle(-10)  # STD_INPUT_HANDLE
    mode = wintypes.DWORD()
    if _kernel32.GetConsoleMode(h_stdin, ctypes.byref(mode)):
        new_mode = (mode.value & ~0x0040) | 0x0080  # clear ENABLE_QUICK_EDIT_MODE, set ENABLE_EXTENDED_FLAGS
        _kernel32.SetConsoleMode(h_stdin, new_mode)


def main() -> None:
    disable_quick_edit()
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(line_buffering=True, write_through=True)
    if hasattr(sys.stderr, "reconfigure"):
        sys.stderr.reconfigure(line_buffering=True, write_through=True)
    _mutex = acquire_single_instance_mutex()
    clients = verify_clients_or_reprompt()
    guard = RiskGuard()
    try:
        server = ThreadingHTTPServer((HOST, PORT), make_handler(clients, guard))
    except OSError as e:
        print(f"[EXIT] 端口 {PORT} 已被占用或无法绑定 ({e})，请勿重复运行。")
        sys.exit(2)
    print_active_config("启动加载")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\n[EXIT] 已停止桥接服务。")
        server.server_close()


if __name__ == "__main__":
    main()
