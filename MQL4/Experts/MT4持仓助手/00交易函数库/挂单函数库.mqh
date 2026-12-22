//bool b03上下;
//int i03挂单数量;
//int i03挂单间隔;
//i03挂单增量手;
//批量挂单
void v03批量挂单(const bool dk = true, const bool sx = true, double openPrice = 0)
  {
   b03FollowMouse = false;
   if(openPrice == 0)
     {
      tc("挂单位置价格不对");
      return;
     }
   int sl_int = G_SL,
       tp_int = G_TP,
       cmd = 0,
       magic = G_magic;
   double lot = G_lot;
   string comm = G_comment;
   datetime  expiration = TimeCurrent() + i06挂单时效 * 60;
   if(i06挂单时效 == 0)
      expiration = 0;
   string symbol = Symbol();
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   string title = Symbol();
   if(sx)
      title += "[往上]依次挂" + (string)i03挂单数量;
   else
      title += "[往下]依次挂" + (string)i03挂单数量;
   if(dk)
      title += "个多单";
   else
      title += "个空单";
   s = "";
   s += "\n间隔 " + (string)i03挂单间隔
        + " 点 依次挂 " + (string)i03挂单数量 +" 单";
   s += "\n初始手数 " + DoubleToStr(G_lot, 2)
        + " 每单增加 " + DoubleToStr(d03挂单增量, 2);
   if(!box(b06挂单确认, title, s))//批量执行确认要放for前面
      return;
   for(int i = 0; i < i03挂单数量; i++)
     {
      int ticket;
      comm = is(i) + " " + G_comment;
      if(dk)//多
        {
         if(openPrice > bid)
            ticket = OrderSend(symbol, OP_BUYSTOP, N2(G_lot + lot), N(openPrice), G_slip, N(openPrice - sl_int * Point), N(openPrice + tp_int * Point), comm, 54321, expiration);
         else
            ticket = OrderSend(symbol, OP_BUYLIMIT, N2(G_lot + lot), N(openPrice), G_slip, N(openPrice - sl_int * Point), N(openPrice + tp_int * Point), comm, 54321, expiration);
        }
      else//空
        {
         if(openPrice < bid)
            ticket = OrderSend(symbol, OP_SELLSTOP, N2(G_lot + lot), N(openPrice), G_slip, N(openPrice + sl_int * Point), N(openPrice - tp_int * Point), comm, 54321, expiration);
         else
            ticket = OrderSend(symbol, OP_SELLLIMIT, N2(G_lot + lot), N(openPrice), G_slip, N(openPrice + sl_int * Point), N(openPrice - tp_int * Point), comm, 54321, expiration);
        }
      if(ticket < 1)
        {
         error("批量挂单报错");
         return;//防止连续报错
        }
      if(sx)
         openPrice += i03挂单间隔*Point;
      else
         openPrice -= i03挂单间隔*Point;
      lot += d03挂单增量;
     }
   return;
  }
//鼠标选价内执行位于03快捷开仓
//0708关键点挂单
void mouseguadan(const bool bs = true, double op_price = 0, const string comm2 = "")
  {
   b03FollowMouse = false;
   if(op_price <= 0)
     {
      tc("挂单价格为0,请检查");
      return;
     }
   int sl_int = G_SL,
       tp_int = G_TP,
       cmd = 0,
       magic = G_magic;
   double  sl_price = 0,
           tp_price = 0,
           lot = G_lot;
   string comm = comm2 + G_comment;
   datetime expiration = TimeCurrent() + i06挂单时效 * 60;
   if(i06挂单时效 == 0)
      expiration = 0;
   string symbol = Symbol();
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   double tick_value = (SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE) * lot);//点值
   string title = "确定在 " + ds(op_price) + ((bs) ? " 挂多单" : " 挂空单") + "?";
   string txt = symbol + " " + ((bs) ? " 挂多单" : " 挂空单") + " "
                + ds2(lot) + " 手" + " " + ds(op_price)
                + ((comm2 != "") ? "\n" + comm2 : "")
                + "\n止损:" + is(sl_int)
                + "点 风险-" + ds2(tick_value * sl_int) + usd
                + "\n止盈:" + is(tp_int)
                + "点 可能的利润:" + ds2(tick_value * tp_int) + usd;
   if(!box(b06挂单确认, title, txt))
      return;
   if(bs)
     {
      if(sl_int > 0)
         sl_price = op_price - sl_int * Point;
      if(tp_int > 0)
         tp_price = op_price + tp_int * Point;
      if(op_price > bid)//挂单是基于开仓价与止损价的相对位置来确定方向
         cmd = OP_BUYSTOP;//追多
      else
         cmd = OP_BUYLIMIT;//截多
     }
   else
     {
      if(sl_int > 0)
         sl_price = op_price + sl_int * Point;//空单的止损在上方
      if(tp_int > 0)
         tp_price = op_price - tp_int * Point; //止盈在下方
      if(op_price > bid)//挂单是基于开仓价与止损价的相对位置来确定方向
         cmd = OP_SELLLIMIT;//截空
      else
         cmd = OP_SELLSTOP;//追空
     }
   int ordersend = OrderSend(symbol, cmd, N2(lot), N(op_price), (int)G_slip, N(sl_price), N(tp_price), comm, magic, expiration);
   error(comm);
  }
//挂单 追单/截单
//应用于关键点开仓
void guadanzj(const bool zj = true, double op_price = 0, const string comm2 = "")
  {
   if(op_price <= 0)
     {
      tc("挂单价格为0,请检查");
      return;
     }
   int sl_int = G_SL,
       tp_int = G_TP,
       cmd = 0,
       magic = G_magic;
   double  sl_price = 0,
           tp_price = 0,
           lot = G_lot;
   datetime expiration = TimeCurrent() + i06挂单时效 * 60;
   if(i06挂单时效 == 0)
      expiration = 0;
   string comm = comm2 + G_comment;
   string symbol = Symbol();
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   double tick_value = (SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE) * lot);//点值
   if(zj)//追单stop
     {
      if(op_price > bid)//挂单是基于开仓价与止损价的相对位置来确定方向
         cmd = OP_BUYSTOP;//追多
      else
         cmd = OP_SELLSTOP;//追空
     }
   else//截单 LIMIT
     {
      if(op_price > bid)//挂单是基于开仓价与止损价的相对位置来确定方向
         cmd = OP_SELLLIMIT;//截空
      else
         cmd = OP_BUYLIMIT;//追空
     }
   if(cmd == OP_BUYLIMIT || cmd == OP_BUYSTOP)
     {
      if(sl_int > 0)
         sl_price = op_price - sl_int * Point;
      if(tp_int > 0)
         tp_price = op_price + tp_int * Point;
     }
   else
      if(cmd == OP_SELLSTOP || cmd == OP_SELLLIMIT)
        {
         if(sl_int > 0)
            sl_price = op_price + sl_int * Point;//空单的止损在上方
         if(tp_int > 0)
            tp_price = op_price - tp_int * Point; //止盈在下方
        }
   string title2;
   switch(cmd)
     {
      case  OP_BUYSTOP:
         s = "突破 ";
         title2 = " 顺势追多单";
         break;
      case  OP_SELLSTOP:
         s = "突破";
         title2 = " 顺势追空单";
         break;
      case  OP_SELLLIMIT:
         s = "在边界 ";
         title2 = " 逆向截空单";
         break;
      case  OP_BUYLIMIT:
         s = "在边界 ";
         title2 = " 逆向截多单";
     }
   string title = "确定" + s + ds(op_price) + title2 + "?";
   string txt = symbol + " " + s + ds(op_price) + title2
                + " " + ds2(lot) + " 手"
                + ((comm2 != "") ? "\n" + comm2 : "")
                + " "  + "\n止损:" + is(sl_int)
                + "点 风险-" + ds2(tick_value * sl_int) + usd
                + "\n止盈:" + is(tp_int)
                + "点 可能的利润:" + ds2(tick_value * tp_int) + usd;
   if(!box(b06挂单确认, title, txt))
      return;
   int ordersend = OrderSend(symbol, cmd, N2(lot), N(op_price), (int)G_slip, N(sl_price), N(tp_price), comm, magic, expiration);
   error(comm2);
  }
//+------------------------------------------------------------------+
