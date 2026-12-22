//+------------------------------------------------------------------+
//| MT4_IQ_Bridge_Snippet.mqh                                        |
//| 将本文件放到 MQL4/Include/ 目录，或在你的 .mq4 源码中直接复制使用 |
//| 使用前务必在 MT4: 工具 -> 选项 -> EA交易 中勾选允许 WebRequest， |
//| 并添加 URL: http://127.0.0.1                                     |
//+------------------------------------------------------------------+
#property strict

enum ENUM_IQ_MARKET
  {
   IQ_MARKET_BINARY  = 0, // binary-options (二元期权 / M1-M5自动走turbo)
   IQ_MARKET_DIGITAL = 1, // digital-options (数字期权)
   IQ_MARKET_BLITZ   = 2  // blitz-options (闪电倒计时期权)
  };

enum ENUM_IQ_BLITZ_SEC
  {
   BLITZ_30S  = 30,  // 30 秒
   BLITZ_45S  = 45,  // 45 秒
   BLITZ_60S  = 60,  // 1 分钟 (60秒)
   BLITZ_120S = 120, // 2 分钟 (120秒)
   BLITZ_180S = 180, // 3 分钟 (180秒)
   BLITZ_300S = 300, // 5 分钟 (300秒)
   BLITZ_600S = 600, // 10 分钟 (600秒)
   BLITZ_900S = 900  // 15 分钟 (900秒)
  };

enum ENUM_IQ_ACCOUNT
  {
   IQ_ACCOUNT_TRAINING = 0, // training (模拟账户)
   IQ_ACCOUNT_REGULAR  = 1  // regular (实盘账户)
  };

string                  IQ_BridgeUrl    = "http://127.0.0.1/trade";
extern bool IQ_switch                   = false;//IQ Option 期权 下单 总开关 开启后 9 6 下 期权单  测试中 勿用  
input ENUM_IQ_ACCOUNT   IQ_AccountType  = IQ_ACCOUNT_TRAINING;       // 账户类型
input ENUM_IQ_MARKET    IQ_Market       = IQ_MARKET_BINARY;          // 期权市场
input ENUM_IQ_BLITZ_SEC IQ_BlitzSeconds = BLITZ_60S;                 // Blitz到期秒数(仅blitz-options生效)
input double            IQ_TradeAmount  = 1.0;                       // 单笔下单金额 (USD)
input string            IQ_ProxyUrl     = "http://127.0.0.1:7896";  // 脚本本地代理 (留空则直连)
input string            IQ_Symbol       = ""; //IQ品种名(留空用当前图表) 常见的已映射，如果冷门直接填 IQ 里的品种名 或在IQ_Option_Bridge.py脚本里增加映射
input string            IQ_Timeframe    = ""; //交易周期(留空用当前图表, 可选 "M1" / "M5" / "M15" / "H1", Blitz不限制) 更多参数在脚本里
input string IQQQQQQ="==========================================";
// IQ常见参考: "EUR/USD", "GBP/USD", "USD/JPY", "Gold", "Silver", "Bitcoin", "EUR/USD (OTC)", "XAUUSD (OTC)"

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string GetIQMarketName()
  {
   if(IQ_Market == IQ_MARKET_BINARY)
      return "binary-options";
   if(IQ_Market == IQ_MARKET_BLITZ)
      return "blitz-options";
   return "digital-options";
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string GetIQAccountName()
  {
   return (IQ_AccountType == IQ_ACCOUNT_REGULAR) ? "regular" : "training";
  }

// 将周期转换为桥接脚本支持的 "M1" / "M5" / "M15" / "H1"
string GetIQTimeframe()
  {
   if(IQ_Timeframe != "")
      return IQ_Timeframe;
   if(_Period == PERIOD_M1)
      return "M1";
   if(_Period == PERIOD_M5)
      return "M5";
   if(_Period == PERIOD_M15)
      return "M15";
   if(_Period == PERIOD_H1)
      return "H1";
   return "";
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string GetWebRequestErrorHint(int err)
  {
   switch(err)
     {
      case 4014:
      case 4060:
         return "当前图表或系统未允许调用 WebRequest，请检查 EA 权限设置";
      case 5200:
         return "URL 非法或未加入白名单(MT4 仅支持标准 80/443 端口；请在 工具->选项->EA交易 勾选允许 WebRequest，添加 http://127.0.0.1 并按回车保存)";
      case 5201:
         return "无法连接本地桥接服务，请确认 IQ_Option_Bridge.py 已启动且 80 端口未被占用";
      case 5202:
         return "请求超时(20秒)，请检查本地代理或网络状态";
      case 5203:
         return "HTTP 请求失败(可能原因: IQ_Option_Bridge.py 未启动、80 端口被拒，或下单耗时超过 20 秒超时)";
      default:
         return "未知 WebRequest 错误，请对照 MQL4 错误码排查";
     }
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string GetHttpErrorHintCN(int status, string resp)
  {
   if(status == 401)
      return "令牌无效或已过期，请重启 IQ_Option_Bridge.py 重新输入新令牌";
   if(status == 404)
      return "IQ Option 当前未开放该品种交易，或品种名称与平台不一致";
   if(status == 400)
     {
      if(StringFind(resp, "profit_percent_too_low") >= 0)
         return "收益率低于脚本最低限制，已拒绝下单";
      return "请求参数有误（请检查品种名、M1/M5/M15/H1 周期、Blitz 秒数或下单金额）";
     }
   if(status == 429)
     {
      if(StringFind(resp, "same_bar_duplicate_blocked") >= 0)
         return "同一根K线内禁止重复下单";
      if(StringFind(resp, "duplicate_order_blocked") >= 0)
         return "触发最小下单间隔冷却保护，请稍后再试";
      if(StringFind(resp, "hourly_limit_reached") >= 0)
         return "已达到每小时最大下单次数上限";
      if(StringFind(resp, "daily_limit_reached") >= 0)
         return "已达到当日最大下单次数上限";
      return "触发本地风控限流拦截";
     }
   if(status == 502)
     {
      if(StringFind(resp, "profit_percent_changed") >= 0)
         return "平台收益率已变动，脚本已更新为最新收益率，请再次下单";
      if(StringFind(resp, "idempotency_conflict") >= 0)
         return "官方限制 IQ Option 1小时防重拦截 （相同参数订单已存在，请改金额/方向或等下一根K线）";
      if(StringFind(resp, "forbidden_permission") >= 0)
         return "令牌权限不足，请在 IQ Option 后台开启对应市场的 Trade 交易权限";
      if(StringFind(resp, "insufficient_funds") >= 0)
         return "账户余额不足";
      if(StringFind(resp, "trading_access_denied") >= 0)
         return "账户交易权限受限，无法开仓";
      if(StringFind(resp, "validation_error") >= 0)
         return "参数校验失败或收益率已实时变动，请重试";
      return "IQ Option 网关或本地代理请求失败，请检查代理(10808)与网络";
     }
   if(status == 500)
      return "本地桥接脚本内部异常，请查看 Python 控制台报错";
   return "请求未成功，请结合上方返回内容排查";
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool SendBridgePost(string url, string json, string &outResp, int timeoutMs = 20000)
  {
   outResp = "";
   char postData[];
   char resultData[];
   string resultHeaders;
// StringToCharArray 末尾会带 '\0'，长度需减 1，否则 JSON 解析末尾多空字符
   int len = StringToCharArray(json, postData, 0, WHOLE_ARRAY, CP_UTF8) - 1;
   ArrayResize(postData, len);

   string headers = "Content-Type: application/json\r\n";
   int status = WebRequest("POST", url, headers, timeoutMs, postData, resultData, resultHeaders);

   if(status == -1)
     {
      int err = GetLastError();
      Print("[IQ Bridge] WebRequest 失败, 错误码=", err, " -> ", GetWebRequestErrorHint(err));
      return false;
     }

   outResp = CharArrayToString(resultData, 0, WHOLE_ARRAY, CP_UTF8);
   if(status >= 200 && status < 300)
     {
      Print("[IQ Bridge] HTTP ", status, " -> ", outResp);
      return true;
     }

   Print("[IQ Bridge] 下单/请求失败 (HTTP ", status, "): ", GetHttpErrorHintCN(status, outResp), " | 原始返回: ", outResp);
   return false;
  }

// 在 EA 的 OnInit() 中调用一次，即可在修改参数后实时同步给运行中的 IQ_Option_Bridge.py（无需重启脚本）
bool SyncConfigToIQ()
  {
   string cfgUrl = IQ_BridgeUrl;
   StringReplace(cfgUrl, "/trade", "/config");
   string sym = (IQ_Symbol != "") ? IQ_Symbol : _Symbol;
   string tf  = GetIQTimeframe();
   string json = StringFormat(
                    "{\"account_type\":\"%s\",\"proxy_url\":\"%s\",\"market\":\"%s\",\"symbol\":\"%s\",\"timeframe\":\"%s\",\"blitz_seconds\":%d,\"amount\":%.2f}",
                    GetIQAccountName(), IQ_ProxyUrl, GetIQMarketName(), sym, tf, (int)IQ_BlitzSeconds, IQ_TradeAmount
                 );
   string resp;
// 本地 /config 仅更新内存，用 500ms 短超时避免脚本未启动时卡顿 OnInit()
   return SendBridgePost(cfgUrl, json, resp, 500);
  }

// K线收盘后查询余额变化：盈利(余额增加)返回 true，未增加(亏损/平局)返回 false
bool CheckLastTradeWinIQ()
  {
   string checkUrl = IQ_BridgeUrl;
   StringReplace(checkUrl, "/trade", "/check_win");
   string json = StringFormat(
                    "{\"account_type\":\"%s\",\"market\":\"%s\",\"proxy_url\":\"%s\"}",
                    GetIQAccountName(), GetIQMarketName(), IQ_ProxyUrl
                 );
   string resp;
   if(!SendBridgePost(checkUrl, json, resp))
      return false;
   return (StringFind(resp, "\"win\":true") >= 0);
  }

// 发送信号到本地 Python 桥接服务
// direction: "call" (看涨/买) 或 "put" (看跌/卖)
bool SendSignalToIQ(string direction)
  {
   string sym = (IQ_Symbol != "") ? IQ_Symbol : _Symbol;
   string tf  = GetIQTimeframe();
   if(IQ_Market != IQ_MARKET_BLITZ && tf == "")
     {
      Print("[IQ Bridge] digital/binary 仅支持 M1、M5、M15 或 H1 周期，当前周期: ", _Period);
      return false;
     }
   if(IQ_Market == IQ_MARKET_DIGITAL && tf == "H1")
     {
      Print("[IQ Bridge] digital-options 不支持 H1 (1小时) 周期，请改用 M1/M5/M15，或将期权市场切换为 binary-options");
      return false;
     }

   string json = StringFormat(
                    "{\"account_type\":\"%s\",\"proxy_url\":\"%s\",\"market\":\"%s\",\"symbol\":\"%s\",\"timeframe\":\"%s\",\"blitz_seconds\":%d,\"direction\":\"%s\",\"amount\":%.2f}",
                    GetIQAccountName(), IQ_ProxyUrl, GetIQMarketName(), sym, tf, (int)IQ_BlitzSeconds, direction, IQ_TradeAmount
                 );
   string resp;
   return SendBridgePost(IQ_BridgeUrl, json, resp);
  }

/*
// ================= .mq4 源码接入示例 =================
// 1) 在你的 EA 顶部加上:
//    #include <MT4_IQ_Bridge_Snippet.mqh>   (或直接把上面函数粘贴到 .mq4 里)
//
// 2) K线收盘确认信号防重（推荐在 OnTick 里用新K线开盘瞬间触发上一根K线收盘信号）:
datetime g_lastSignalBarTime = 0;

void OnTick()
{
   // 仅在新K线第一跳检查上一根已收盘K线(shift=1)，天然避免一根K线反复触发
   if(Time[0] == g_lastSignalBarTime) return;

   bool buySignal  = false; // 替换为你的看涨条件 (建议用 shift=1)
   bool sellSignal = false; // 替换为你的看跌条件 (建议用 shift=1)

   if(buySignal)
   {
      g_lastSignalBarTime = Time[0];
      SendSignalToIQ("call");
      // 如果你同时还要在 MT4 自己下单，保留原 OrderSend(...) 即可
   }
   else if(sellSignal)
   {
      g_lastSignalBarTime = Time[0];
      SendSignalToIQ("put");
   }
}
*/
