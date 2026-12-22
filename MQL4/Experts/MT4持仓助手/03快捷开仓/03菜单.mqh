//快捷开仓
void menu03()//绘制菜单
  {
   string name;
   int inx = 3;
   string p2 = p + "03_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 9, h = gh, h2 = h / 2, x = X[inx], y = Y[inx], x1 = x, y1 = y;
   double x3 = x + d(4.6);
   w = h;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h);  //关闭按钮
   x += d(w);
   w = 17;
   Edit(B[inx], p2 + "m", s03viewtxt, "可拖动\n点差与收K线倒计时", x, y, w, h);  //标题不可编辑,可移动
   xm(3);
   y += d(h);
   x = x1;
   w = 4.5;
   Edit(B[inx], p2 + "00", "清仓", "清空所有订单,包含挂单",  x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "01", "平多", "平仓多单,仅当前图表对应的",  x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "02", "平空", "平仓空单,仅当前图表对应的",  x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "03", "平盈利", "平仓盈利单,仅当前图表对应的",  x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "04", "平亏损", "平仓亏损单,仅当前图表对应的",  x, y, w, h);
   x = x3;
   y = y1 + d(h);
   w = h * 2 / 3;
   Edit(B[inx], p2 + "sym+", "5", "+改变当前图表货币名",  x, y, w, h / 2);
   oft(p2 + "sym+", "Webdings");
   y += d(h / 2);
   Edit(B[inx], p2 + "sym-", "6", "-改变当前图表货币名", x, y, w, h / 2);
   oft(p2 + "sym-", "Webdings");
   x += d(w);
   y = y - d(h / 2);
   w = StringLen(Symbol()) / 1.2 + 2;
   Edit(B[inx], p2 + "sym", Symbol(), "选择交易对象", x, y, w, h);
   isym = isymbol();
   x += d(w);
   string bidtostr = DoubleToStr(Bid, Digits());
   w = StringLen(bidtostr) / 1.8 + 2;
   Edit(B[inx], p2 + "bidP", bidtostr, "Bid价", x, y, w, h);
   x = x3;
   w = 4;
   y += d(h);
   Edit(B[inx], p2 + "手", DoubleToStr(G_lot, 2), "设置下单量手数", x, y, w, h, false);
   x += d(w);
   w = 1.5;
   Edit(B[inx], p2 + "手标签", "手", "", x, y, w, h);
   x += d(w);
   double x2 = x;
   Edit(B[inx], p2 + "+1", "+", "+1手", x, y, h2, h2);
   x += d(h2);
   Edit(B[inx], p2 + "+0.1", "+", "+0.1手", x, y, h2, h2);
   x += d(h2);
   Edit(B[inx], p2 + "+0.01", "+", "+0.01手", x, y, h2, h2);
   x += d(h2);
   Edit(B[inx], p2 + "×", "×", "乘以倍数", x, y, h2, h2);
   y += d(h2);
   x = x2;
   Edit(B[inx], p2 + "-1", "-", "-1手", x, y, h2, h2);
   x += d(h2);
   Edit(B[inx], p2 + "-0.1", "-", "-0.1手", x, y, h2, h2);
   x += d(h2);
   Edit(B[inx], p2 + "-0.01", "-", "-0.01手", x, y, h2, h2);
   x += d(h2);
   Edit(B[inx], p2 + "÷", "÷", "除以倍数", x, y, h2, h2);
   x += d(h2);
   y -= d(h2);
   w = 3;
   d03倍数 = StrToDouble(otxt(p2 + "倍"));
   if(d03倍数 <= 0)
      d03倍数 = 2;
   Edit(B[inx], p2 + "倍", DoubleToStr(d03倍数, 1), "点击修改倍数\n用于前边乘除", x, y, w, h, false);
   x += d(w);
   w = 1.5;
   Edit(B[inx], p2 + "倍标签", "倍", "用于前边乘除", x, y, w, h);
   y += d(h);
   x = x3;
   w = 6;
   Edit(B[inx], p2 + "sell", "卖 空", "", x, y, w, h * 2);
   x += d(w);
   Edit(B[inx], p2 + "buy", "买 多", "", x, y, w, h * 2);
   obg(p2 + "sell", C'255,128,128');
   obg(p2 + "buy", C'160,192,255');
   x += d(w);
   Edit(B[inx], p2 + "ask", "", "Ask价增减", x, y, 2, h);
   y += d(h);
   Edit(B[inx], p2 + "bid", "", "Bid价增减", x, y, 2, h);
//开关
   y += d(0.2);
   x = x3;
   y += d(h);
   w = 7;
   Edit(B[inx], p2 + "持仓单", "持仓单↓", "已开仓的订单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "挂单", "挂单↓", "未成交的挂单", x, y, w, h);
   obg(p  + "03_持仓单", (b03挂单) ? c0 : c1);
   obg(p  + "03_挂单", (b03挂单) ? c1 : c0);
   x += d(w);
//默认止损与滑点----------
   x = x1;
   w = 4.5;
   y += d(h);
   Edit(B[inx], p2 + "SetSL", "设止损", "基于开仓价\n手工设置止损点数\n全部 " + Symbol(), x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "G_SL", is(G_SL), "点击修改\n本程序开仓时\n初始止损点数\n如果太小修改为点差的2倍", x, y, w, h, false);
   x += d(w);
   w = h;
   Edit(B[inx], p2 + "DelSL", "删", "删除止损改为0 " + Symbol(), x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "鼠标设止损", "8", "" + Symbol() + "\n用鼠标选取设置止损的位置\n立即设置", x, y, w, h);
   oft(p2 + "鼠标设止损", "Wingdings");
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "DrawOrdHistory", "复盘显示", "历史订单显示到图表上\n用连线和箭头", x, y, w, h);
   obb(p2 + "DrawOrdHistory", b03History[0]);
   w = 4.5;
   x = x1;
   y += d(h);
   Edit(B[inx], p2 + "SetTP", "设止盈", "基于开仓价\n手工设置止盈点数\n全部 " + Symbol(), x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "G_TP", is(G_TP), "点击修改\n本程序开仓时\n初始止盈点数\n如果太小修改为点差的2倍", x, y, w, h, false);
   x += d(w);
   w = h;
   Edit(B[inx], p2 + "DelTP", "删", "删除止盈改为0 " + Symbol(), x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "鼠标设止盈", "8",  "" + Symbol() + "\n用鼠标选取设置止盈的位置\n立即设置", x, y, w, h);
   oft(p2 + "鼠标设止盈", "Wingdings");
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "DrawOrdHistory2", "持仓位置", "持仓单位置画线显示到图表上", x, y, w, h);
   obb(p2 + "DrawOrdHistory2", b03History[1]);
//保本
   x = x1;
   y += d(h);
   w = 4;
   name = p2 + "protect_point";
   Edit(B[inx], name, its(G_protect_int), "附加盈利点数\n保本止损和保本止盈的", x, y, w, h, false);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "protectSL", "保本止损", "仅对已经盈利的单子\n手工设置止损价为开仓价附近\n全部 " + Symbol(), x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "protectTP", "保本止盈", "仅对已经亏损的单子\n手工设置止盈价为开仓价附近\n全部 " + Symbol(), x, y, w, h);
//鼠标挂单==================================================
   y += d(0.2);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "鼠标挂单:", "鼠标挂单:", " 挂单操作", x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "鼠标挂空单", "挂空", Symbol() + " 鼠标点哪,哪就挂一空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "鼠标挂多单", "挂多", Symbol() + " 鼠标点哪,哪就挂一多单", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "删除挂单", "删除挂单", Symbol() + " 删除全部挂单", x, y, w, h);
//批量挂单
   x = x1;
   y += d(h);
   w = 3.5;
   Edit(B[inx], p2 + "批量", "批量:", "批量挂单的数量", x, y, w, h);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "数量", is(i03挂单数量), "批量挂单的数量", x, y, w, h, false);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "间隔标签", "间隔", "批量挂单间隔点数\n如果点击ATR按钮\n可获取当前图表K线平均振幅", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "间隔", is(i03挂单间隔), "批量挂单间隔点数\n如果点击ATR按钮\n可获取当前图表K线平均振幅", x, y, w, h, false);
   x += d(w);
   w = 3;
   s = "可以设置为0不增量\n每个间隔增加的增量手数\n注意不是初始手数\n初始手数在最上边设置\n增量是累加不是倍乘";
   Edit(B[inx], p2 + "增量标签", "增量", s, x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "增量", DoubleToStr(d03挂单增量, 2), s, x, y, w, h, false);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "增量手", "手", s, x, y, w, h);
   y += d(h);
   x = x1;
   w = 4;
   Edit(B[inx], p2 + "上下", (b03上下) ? "向上↑" : "向下↓", "可选择向上还是向下\n从下往上依次挂单,还是从上往下依次挂单", x, y, w, h);
   obg(p2 + "上下", c1);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "批量挂空", "批量挂空", "用鼠标选择挂单的起始位置\n批量挂空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "批量挂多", "批量挂多", "用鼠标选择挂单的起始位置\n批量挂多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "批量删除", "批量删除", "删除全部未成交的批量挂单", x, y, w, h);
  }
int isym = 0;
int  isymbol()
  {
   for(int i = 0; i < SymbolsTotal(true) ; i++)
     {
      if(SymbolName(i, true) == Symbol())
         return(i);
     }
   return(-1);
  }
//+------------------------------------------------------------------+
