//14订单列表里取消的单独止盈和止损
//void ticketSLTP(const int ticket2, const bool stop = true, const double price = 0)
//  {
//   double TP_price = price, SL_price = price;
//   for(int cnt =  OrdersTotal() - 1; cnt >= 0; cnt--)
//     {
//      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
//        {
//         if(OrderTicket() == ticket2)
//           {
//            if(stop)//设置止盈
//               TP_price = OrderTakeProfit();//不设置止盈
//            if(!stop)//设置止盈
//               SL_price = OrderStopLoss();//不设置止损
//            string title = "确定要在 " + ds(price) + " 设置" + ((stop) ? "止损?" : "止盈?");
//            string  txt = "在关键点 " + ds(price) + " 设置" + ((stop) ? "止损?" : "止盈?");
//            if(box(b06盈损确认, title, txt))
//               OM(OrderTicket(), SL_price,  TP_price, "设置止盈或止损");
//           }
//        }
//     }
//  }
//14定单列表 鼠标选定订单号鼠标设置止损或止盈
//立刻设置,无需确认
void v14myst(double Open_Price_Level = 0)
  {
   b03FollowMouse = false;
   if(Open_Price_Level <= 0)
     {
      tc("鼠标选定价格为0,无法执行");
      return;
     }
   double  SL_price = Open_Price_Level,
           TP_price = Open_Price_Level;
   int total = OrdersTotal();
   if(total < 1)
     {
      tc("订单数为0");
      return;
     }
   for(int cnt = total - 1; cnt >= 0; cnt--)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderTicket() != v14ticket)
            continue;
         if(Symbol() != OrderSymbol())
           {
            tc("选中订单不是当前图表\n无法用鼠标选取价格");
            return;
           }
         double bid = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
         if(OrderType() > OP_SELL)
            bid = OrderOpenPrice();//挂单
         if(OrderType() == OP_BUY || OrderType() == OP_BUYLIMIT || OrderType() == OP_BUYSTOP)
            if(Open_Price_Level > bid) //判断止盈还是止损
              {
               OM(OrderTicket(), OrderStopLoss(), TP_price, "多单 鼠标设置止盈");
               return;
              }
            else//多单设置止损
              {
               OM(OrderTicket(), SL_price, OrderTakeProfit(), "多单 鼠标设置止损");
               return;
              }
         if(OrderType() == OP_SELL || OrderType() ==  OP_SELLLIMIT || OrderType() == OP_SELLSTOP)
            if(Open_Price_Level < bid)//判断止盈还是止损
              {
               OM(OrderTicket(), OrderStopLoss(), TP_price, "空单 鼠标设置止盈");
               return;
              }
            else//多单设置止损
              {
               OM(OrderTicket(), SL_price, OrderTakeProfit(), "空单 鼠标设置止损");
               return;
              }
        }
     }
   tc("用鼠标设置止损或止盈价时,没有找到合适订单号!");
  }

//+------------------------------------------------------------------+
