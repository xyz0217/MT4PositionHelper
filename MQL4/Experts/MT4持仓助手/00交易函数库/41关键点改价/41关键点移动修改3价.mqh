//41关键点操作
void v41移动修改止损止盈(const string comm = "")
  {
   v40CalcPrice(NULL, TF[tfi], i40key);
   double price = d40KeyPrice;
   double bid = SymbolInfoDouble(NULL, SYMBOL_BID);
   if(fabs(bid - price) < minst())//距离当前价格太近
     {
      if(b41err)
         tc("关键点价格距离当前价格太近,无法修改");
      return;
     }
   if(price <= 0)
     {
      if(b41err)
         tc("价格为0,请检查");
      return;
     }
   double ON_price, TP_price, SL_price;
   string symbol;
   for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(订单排除())
            continue;
         ON_price = OrderOpenPrice();
         SL_price = OrderStopLoss();
         TP_price = OrderTakeProfit();
         switch(i41gsy)
           {
            case  0:
               if(SL_price == price)
                  return;
               else
                  SL_price = price;
               break;
            case  1:
               if(TP_price == price)
                  return;
               else
                  TP_price = price;
            case  2:
               if(ON_price == price)
                  return;
               else
                  ON_price = price;
           }
         OM41(OrderTicket(), ON_price, SL_price, TP_price, comm);
        }
     }
  }
//41关键点修改开仓 止盈止损 位置检查 同价检查 修改
void  OM41(int ticket, double ON_price, double SL_price, double TP_price, string errinfo = "")
  {
   if(!OrderSelect(ticket, SELECT_BY_TICKET, MODE_TRADES))
      return;
   string symbol = OrderSymbol();
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   if(OrderType() == OP_BUY)
     {
      if(i41gsy == 0 && fabs(ask - SL_price) > fabs(ask - OrderStopLoss()))
         return;//间距与当前价逐渐缩小,不能放大
      if(i41gsy == 1 && fabs(ask - TP_price) > fabs(ask - OrderTakeProfit()))
         return;//间距与当前价逐渐缩小,不能放大
      if(i41gsy == 0 && SL_price != 0 && SL_price > ask - minst(symbol))
        {
         if(b41err)
            tc(is(OrderTicket()) + " 多单的止损价高于当前价,无法设置"); //3.距离当前价格太近报错
         return;
        }
      if(i41gsy == 1 && TP_price != 0 && TP_price < ask + minst(symbol))
        {
         if(b41err)
            tc(is(OrderTicket()) + " 多单止盈价低于当前价,无法设置");
         return;
        }
     }
   if(OrderType() == OP_BUYLIMIT || OrderType() == OP_BUYSTOP)
     {
      if(i41gsy == 2 && fabs(ask - ON_price) > fabs(ask - OrderOpenPrice()))
         return;//间距与当前价逐渐缩小,不能放大
      if(i41gsy == 2 && fabs(ON_price - ask) < minst(symbol))
        {
         if(b41err)
            tc(is(OrderTicket()) + " 挂单的开仓价距离当前价格太近,无法设置");
         return;
        }
     }
   if(OrderType() == OP_SELL)
     {
      if(i41gsy == 0 && fabs(bid - SL_price) > fabs(bid - OrderStopLoss()))
         return;//止损间距与当前价逐渐缩小,不能放大
      if(i41gsy == 1 && fabs(bid - TP_price) > fabs(bid - OrderTakeProfit()))
         return;//间距与当前价逐渐缩小,不能放大
      if(i41gsy == 0 && SL_price != 0 && SL_price < bid + minst(symbol))
        {
         if(b41err)
            tc(is(OrderTicket()) + " 空单的止损价低于当前价,无法设置");
         return;
        }
      if(i41gsy == 1 && TP_price != 0 && TP_price > bid - minst(symbol))
        {
         if(b41err)
            tc(is(OrderTicket()) + " 空单的止盈价高于当前价,无法设置");
         return;
        }
     }
   if(OrderType() ==  OP_SELLLIMIT || OrderType() == OP_SELLSTOP)
     {
      if(i41gsy == 2 && fabs(bid - ON_price) > fabs(bid - OrderOpenPrice()))
         return;//间距与当前价逐渐缩小,不能放大
      if(i41gsy == 2 && fabs(ON_price - bid) < minst(symbol))
        {
         if(b41err)
            tc("挂单的开仓价距离当前价格太近,无法设置");
         return;
        }
     }
   if(i41gsy == 0 && SL_price != OrderStopLoss() && SL_price > 0)
     {
      b = OrderModify(OrderTicket(), OrderOpenPrice(), N(SL_price, symbol), OrderTakeProfit(),  0);
      if(b41err)
         error(is(OrderTicket()) + " " + errinfo);
     }
   if(i41gsy == 1 && TP_price != OrderTakeProfit() && TP_price > 0)
     {
      b = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), N(TP_price, symbol),  0);
      if(b41err)
         error(is(OrderTicket()) + " " + errinfo);
     }
   if(i41gsy == 2 && ON_price != OrderOpenPrice() && ON_price > 0)
     {
      b = OrderModify(OrderTicket(), N(ON_price, symbol), OrderStopLoss(), OrderTakeProfit(),  0);
      if(b41err)
         error(is(OrderTicket()) + " " + errinfo);
     }
  }
//
