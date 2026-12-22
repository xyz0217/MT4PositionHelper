//03快捷操作  保本止损
void protectSL(const bool dq = true)
  {
   int break_add = G_protect_int;
   double SL_price = 0; //止损价格
   double TP_price = 0;
   string title = "确定要设置保本止损?";
   string  txt = "对于盈利的" + ((dq) ? "全部 " + Symbol() : "全部") + "订单" + "\n设置止损 附加盈利点数 " + is(break_add) + "点.";
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderSymbol() != Symbol())
               if(dq)
                  continue;//只处理当前货币对
            if(OrderProfit() < 0)
               continue;//只处理盈利单
            double point = SymbolInfoDouble(OrderSymbol(), SYMBOL_TRADE_TICK_SIZE);
            if(OrderType() == OP_SELL)
              {
               if(G_protect_int > 0)
                  SL_price = OrderOpenPrice() - break_add * point;
               else
                  SL_price = OrderOpenPrice();
               if(SL_price == OrderStopLoss())//同价修改
                  continue;
               OM(OrderTicket(), SL_price,  OrderTakeProfit(), "空单设置保本止损");
              }
            if(OrderType() == OP_BUY)
              {
               if(break_add > 0)
                  SL_price = OrderOpenPrice() + break_add * point;
               else
                  SL_price = OrderOpenPrice();
               if(SL_price == OrderStopLoss())
                  continue;
               OM(OrderTicket(), SL_price,  OrderTakeProfit(), "多单设置保本止损");
              }
           }
        }
  }
//03快捷操作 7保本止赢
void protectTP(const bool dq = true)
  {
   int break_add = G_protect_int;//
   double SL_price = 0; //止损价格
   double TP_price = 0;
   string title = "确定要设置保本止盈?";
   string  txt = "对于亏损的" + ((dq) ? "全部 " + Symbol() : "全部") + "订单" + "\n设置止盈 附加盈利点数 " + is(break_add) + "点.";
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(dq && OrderSymbol() != Symbol())
               continue;//只处理当前货币对
            if(OrderProfit() >= 0)
               continue;//只处理亏损单
            double point = SymbolInfoDouble(OrderSymbol(), SYMBOL_TRADE_TICK_SIZE);
            if(OrderType() == OP_SELL)
              {
               if(G_protect_int > 0)
                  TP_price = OrderOpenPrice() - break_add * point;
               else
                  TP_price = OrderOpenPrice();
               if(TP_price == OrderTakeProfit())//同价修改
                  continue;
               OM(OrderTicket(), OrderStopLoss(), TP_price, "空单设置保本止盈");
              }
            if(OrderType() == OP_BUY)
              {
               if(break_add > 0)
                  TP_price = OrderOpenPrice() + break_add * point;
               else
                  TP_price = OrderOpenPrice();
               if(TP_price == OrderTakeProfit())
                  continue;
               OM(OrderTicket(), OrderStopLoss(), TP_price, "多单设置保本止盈");
              }
           }
        }
  }
