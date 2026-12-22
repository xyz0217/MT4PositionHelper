//03快捷操作 开仓
void onekeyOpen(const bool dk = false, string com2 = "")
  {
   double OP_Price = 0;
   double ClosePrice = 0;
   double SL_int = G_SL; //止损点数
   double TP_int = G_TP;
   double SL_Price = 0; //止损价格
   double TP_Price = 0;
   double lot = G_lot;
   if(lot < 0.01)
      lot = 0.01;
   int magic = G_magic;
   string comm = com2 + G_comment;
   string symbol = Symbol();
   int cmd;//订单类型
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   int  spread = (int)SymbolInfoInteger(symbol, SYMBOL_SPREAD); //点差
   b = false;//修改止损止盈价
   if(dk)
     {
      cmd = OP_BUY;
      OP_Price = ask;
      if(SL_int != 0)//基于止损点数的最小止损距离
        {
         if(SL_int < spread * 2)
           {
            SL_int = spread * 2;
            b = true;
           }
         SL_Price = OP_Price - SL_int * point; //止损价格
        }
      if(TP_int != 0)
        {
         if(TP_int < spread * 2)
           {
            TP_int = spread * 2;
            b = true;
           }
         TP_Price = OP_Price + TP_int * point; //止损价格
        }
      if(SL_Price > 0 && SL_Price > ask - minst(OrderSymbol()))//基于价格的最小止损距离
        {
         SL_Price = ask - minst(OrderSymbol());
         b = true;
        }
      if(SL_Price > 0 && TP_Price < ask + minst(OrderSymbol()))
        {
         TP_Price = ask + minst(OrderSymbol());
         b = true;
        }
     }
   else
     {
      cmd = OP_SELL;
      OP_Price = bid;
      if(SL_int != 0)//基于止损点数的最小止损距离
        {
         if(SL_int < spread * 2)
           {
            SL_int = spread * 2;
            b = true;
           }
         SL_Price = OP_Price + SL_int * point; //止损价格
        }
      if(TP_int != 0)
        {
         if(TP_int < spread * 2)
           {
            TP_int = spread * 2;
            b = true;
           }
         TP_Price = OP_Price - TP_int * point; //止损价格
        }
      if(SL_Price > 0 && SL_Price < bid + minst(OrderSymbol()))//基于价格的最小止损距离
        {
         b = true;
         SL_Price = bid + minst(OrderSymbol());
        }
      if(SL_Price > 0 && TP_Price > bid - minst(OrderSymbol()))
        {
         TP_Price = bid - minst(OrderSymbol());
         b = true;
        }
     }
   int sldian = (int)(fabs(OP_Price - SL_Price) / Point);
   int tpdian = (int)(fabs(OP_Price - TP_Price) / Point);
   double tick_value = SymbolInfoDouble(NULL,  SYMBOL_TRADE_TICK_VALUE); //点值
   double  kuisun = tick_value * (sldian + spread);
   double  yingli = tick_value * (tpdian - spread); //附加点差亏损
   string title = "确定要开仓吗?";
   string txt = symbol + " " + ds2(G_lot) + "手"
                + "\n盈亏预算首先扣除点差"
                + "\n止损 " + is(sldian) + "点 可能的亏损 -" + ds2(kuisun) + usd
                + "\n止盈 " + is(tpdian) + "点 可能的盈利 " + ds2(yingli) + usd
                + ((b) ? "\n止损或止盈已修改为所允许的最小值" : "");
   if(box(b06开仓确认, title, txt))
     {
      int ticket = OrderSend(Symbol(), cmd, N2(lot), N(OP_Price), G_slip, N(SL_Price), N(TP_Price), comm, magic);
      error("快捷开仓");
      //if(ticket > 0)
      //  {
      //   b = OrderModify(ticket, OrderOpenPrice(), N(SL_Price), N(TP_Price), 0);
      //   error("快捷开仓修改止损止盈价");
      //  }
     }
  }
//22趋势开仓 39短线操作 无需确认
void kaichang(const bool dk = false,const string com2 = "",double lot=0.01)
  {
   double OP_Price = 0;
   double ClosePrice = 0;
   double SL_int = G_SL; //止损点数
   double TP_int = G_TP;
   double SL_Price = 0; //止损价格
   double TP_Price = 0;
   if(lot < 0.01)
      lot = 0.01;
   int magic = G_magic;
   string comm = com2 + G_comment;
   string symbol = Symbol();
   int cmd;//订单类型
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   int  spread = (int)SymbolInfoInteger(symbol, SYMBOL_SPREAD); //点差
   if(dk)
     {
      cmd = OP_BUY;
      OP_Price = ask;
      if(SL_int != 0)//基于止损点数的最小止损距离
        {
         if(SL_int < spread * 2)
           {
            SL_int = spread * 2;
           }
         SL_Price = OP_Price - SL_int * point; //止损价格
        }
      if(TP_int != 0)
        {
         if(TP_int < spread * 2)
           {
            TP_int = spread * 2;
           }
         TP_Price = OP_Price + TP_int * point; //止损价格
        }
      if(SL_Price > 0 && SL_Price > ask - minst(OrderSymbol()))//基于价格的最小止损距离
        {
         SL_Price = ask - minst(OrderSymbol());
        }
      if(SL_Price > 0 && TP_Price < ask + minst(OrderSymbol()))
        {
         TP_Price = ask + minst(OrderSymbol());
        }
     }
   else
     {
      cmd = OP_SELL;
      OP_Price = bid;
      if(SL_int != 0)//基于止损点数的最小止损距离
        {
         if(SL_int < spread * 2)
           {
            SL_int = spread * 2;
           }
         SL_Price = OP_Price + SL_int * point; //止损价格
        }
      if(TP_int != 0)
        {
         if(TP_int < spread * 2)
           {
            TP_int = spread * 2;
           }
         TP_Price = OP_Price - TP_int * point; //止损价格
        }
      if(SL_Price > 0 && SL_Price < bid + minst(OrderSymbol()))//基于价格的最小止损距离
        {
         SL_Price = bid + minst(OrderSymbol());
        }
      if(SL_Price > 0 && TP_Price > bid - minst(OrderSymbol()))
        {
         TP_Price = bid - minst(OrderSymbol());
        }
     }
   int sldian = (int)(fabs(OP_Price - SL_Price) / Point);
   int tpdian = (int)(fabs(OP_Price - TP_Price) / Point);
   int ticket = OrderSend(Symbol(), cmd, N2(lot), N(OP_Price), G_slip, N(SL_Price), N(TP_Price), comm, magic);
   error(com2 + G_comment);
  }
//
