//36点数止损
void SetSL36d()
  {
   double SL_int = i36止损点数;
   double TP_int = i36止盈点数;
   double SL_price = 0; //止损价格
   double TP_price = 0;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         string symbol = OrderSymbol();
         double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
         if(OrderType() == OP_BUY)
            SL_price = OrderOpenPrice() - SL_int * point; //止损价格
         if(OrderType() == OP_SELL) //2.开仓位置报错
            SL_price = OrderOpenPrice() + SL_int * point; //止损价格
         if(SL_price == OrderStopLoss())//防止同价修改
            continue;
         OM(OrderTicket(), SL_price,  OrderTakeProfit(), "修改止损");
        }
     }
  }
//36点数止盈
void SetTP36d()
  {
   double SL_int = i36止损点数;
   double TP_int = i36止盈点数;
   double SL_price = 0; //止损价格
   double TP_price = 0;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         string symbol = OrderSymbol();
         double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
         if(OrderType() == OP_BUY)
            TP_price = OrderOpenPrice() + TP_int * point; //止损价格
         if(OrderType() == OP_SELL)
            TP_price = OrderOpenPrice() - TP_int * point; //止损价格
         if(TP_price == OrderTakeProfit())//防止同价修改
            continue;
         OM(OrderTicket(), OrderStopLoss(),  TP_price, "修改止盈");
        }
     }
  }
//止损金额
void SetSL36e()
  {
   double SL_int = 0;
//double TP_int = 0;
   double SL_price = 0; //止损价格
//double TP_price = 0;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         string symbol = OrderSymbol();
         double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
         double tick_value = SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE);
         SL_int = i36止损金额 / tick_value / OrderLots();
         if(OrderType() == OP_BUY)
            SL_price = OrderOpenPrice() - SL_int * point; //止损价格
         if(OrderType() == OP_SELL) //2.开仓位置报错
            SL_price = OrderOpenPrice() + SL_int * point; //止损价格
         if(SL_price == OrderStopLoss())//防止同价修改
            continue;
         OM(OrderTicket(), SL_price,  OrderTakeProfit(), "修改止损");
        }
     }
  }
//止盈金额
void SetTP36e()
  {
//double SL_int = 0;
   double TP_int = 0;
//double SL_price = 0; //止损价格
   double TP_price = 0;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         string symbol = OrderSymbol();
         double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
         double tick_value = SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE);
         TP_int = i36止盈金额 / tick_value / OrderLots();
         if(OrderType() == OP_BUY)
            TP_price = OrderOpenPrice() + TP_int * point; //止损价格
         if(OrderType() == OP_SELL)
            TP_price = OrderOpenPrice() - TP_int * point; //止损价格
         if(TP_price == OrderTakeProfit())//防止同价修改
            continue;
         OM(OrderTicket(), OrderStopLoss(),  TP_price, "修改止盈");
        }
     }
  }
//
void SetSL36p()
  {
   double SL_price = i36止损价格; //止损价格
   if(SL_price == 0)
     {
      tc("止损价格为0,请重新设置");
      return;
     }
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         if(SL_price == OrderStopLoss())//防止同价修改
            continue;
         OM(OrderTicket(), SL_price,  OrderTakeProfit(), "修改止损");
        }
     }
  }
//
void SetTP36p()
  {
   double TP_price = i36止盈价格;
   if(TP_price == 0)
     {
      tc("止盈价格为0,请重新设置");
      return;
     }
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         if(TP_price == OrderTakeProfit())//防止同价修改
            continue;
         OM(OrderTicket(), OrderStopLoss(),  TP_price, "修改止盈");
        }
     }
  }
//
void v36自动设置止损止盈()
  {
   double SL_int = i36止损点数;//止损点数
   double TP_int = i36止盈点数;
   double SL_price = 0; //止损价格
   double TP_price = 0;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderType() > OP_SELL)
            continue;
         double point = SymbolInfoDouble(OrderSymbol(), SYMBOL_POINT);
         if(OrderType() == OP_BUY)
           {
            if(OrderStopLoss() == 0)
              {
               SL_price = OrderOpenPrice() - SL_int * point;
               OM(OrderTicket(), SL_price, OrderTakeProfit(), "自动修改止损止盈 ");
              }
            if(OrderTakeProfit() == 0)
              {
               TP_price = OrderOpenPrice() + TP_int * point;
               OM(OrderTicket(), OrderStopLoss(), TP_price, "自动修改止损止盈 ");
              }
           }
         if(OrderType() == OP_SELL)
           {
            if(OrderStopLoss() == 0)
              {
               SL_price = OrderOpenPrice() + SL_int * point;
               OM(OrderTicket(), SL_price, OrderTakeProfit(), "自动修改止损止盈 ");
              }
            if(OrderTakeProfit() == 0)
              {
               TP_price = OrderOpenPrice() - TP_int * point;
               OM(OrderTicket(), OrderStopLoss(), TP_price, "自动修改止损止盈 ");
              }
           }
        }
     }
  }
//
