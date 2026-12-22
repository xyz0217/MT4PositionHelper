//41关键点操作
void v41单击修改止损止盈(const bool sltp = true, const string comm = "") //盈损
  {
   v40CalcPrice(NULL, TF[tfi], i40key);
   double price = d40KeyPrice;
   double bid = SymbolInfoDouble(NULL, SYMBOL_BID);
   if(price <= 0)
     {
      tc("价格为0,请检查");
      return;
     }
   if(fabs(bid - price) < minst())//距离当前价格太近
     {
      tc("关键价格距离当前价格太近!无法修改");
      return;
     }
   double TP_price=0, SL_price=0;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         SL_price = OrderStopLoss();
         TP_price = OrderTakeProfit();
         //挂单修改也可以,但是上面已经有挂单操作,再修改显得多余.
         if(sltp)
            SL_price = price;
         else
            TP_price = price;
         OM(OrderTicket(), SL_price, TP_price, comm);
        }
     }
  }
//+------------------------------------------------------------------+
