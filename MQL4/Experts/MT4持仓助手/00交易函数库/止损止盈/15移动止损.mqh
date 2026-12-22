//15结构列表策略列表移动止损
void movestop15(double movestop = 0, const int ticket = 0)
  {
   if(movestop <= 0)
     {
      Print("移动止损价格为0,不能执行");
      return;
     }
   if(ticket == 0)
     {
      tc("订单号为0,执行失败");
      return;
     }
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--) //总数
     {
      if(!OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
         continue;
      if(OrderType() > OP_SELL) // 检查货币符号
         continue;
      if(ticket != OrderTicket()) //订单号检查
         continue;
      if(movestop == OrderStopLoss()) //避免同价修改
         continue;
      if(OrderType() == OP_SELL)
        {
         if(OrderStopLoss() != 0 && movestop > OrderStopLoss())
            continue;//空单的移动止损价必须低于当前止损价");
         double bid = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
         if(bid - minst(OrderSymbol()) > movestop)
            continue; //空单bid价必须小于移动止损价//否者会被止损
        }
      if(OrderType() == OP_BUY)
        {
         if(OrderStopLoss() != 0 && movestop < OrderStopLoss())
            continue;//多单的移动止损价必须高于当前止损价");
         double ask = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
         if(ask + minst(OrderSymbol()) < movestop) //多单ask价必须大于移动止损价//否者会被止损
            continue;//不能进行最小距离修正,否者止损会自动漂移
        }
      b = OrderModify(ticket, OrderOpenPrice(), N(movestop, OrderSymbol()), OrderTakeProfit(), 0);
      error("移动止损 ");
      return;
     }
  }

//+------------------------------------------------------------------+
