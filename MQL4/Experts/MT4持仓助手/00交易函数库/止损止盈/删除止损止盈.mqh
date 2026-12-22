//03快捷操作 设置删止损 参数挂单
void DelSL2(const bool gd = true)
  {
   b03FollowMouse = false;
   string title = "确定要删除" + ((gd) ? "挂单的" : "持仓单") + "止损?";
   string  txt = Symbol() + ((gd) ? " 全部挂单的" : " 不含挂单的") + " 止损.\n止损修改为 0 ";
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal()  - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(!gd && OrderType() > OP_SELL) //只处理持仓单
               continue;
            if(gd && OrderType() <= OP_SELL) //只处理挂单
               continue;
            if(OrderSymbol() != Symbol())
               continue;//只处理当前货币对
            if(OrderStopLoss() == 0)//不处理已经为0的
               continue;
            b = OrderModify(OrderTicket(), OrderOpenPrice(), 0, OrderTakeProfit(), 0); //将止赢价设置为开仓价.
            error(is(OrderTicket()) + " 删除止损改为0");
           }
        }
  }
//03快捷操作 设置删止盈 参数挂单
void DelTP2(const bool gd = true)//挂单
  {
   b03FollowMouse = false;
   string title = "确定要删除" + ((gd) ? "挂单的" : "持仓单") + "的止盈?";
   string  txt = Symbol() + ((gd) ? " 全部挂单的" : " 不含挂单的") + " 止盈.\n止盈修改为 0 ";
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(!gd && OrderType() > OP_SELL) //只处理持仓单
               continue;
            if(gd && OrderType() <= OP_SELL) //只处理挂单
               continue;
            if(OrderSymbol() != Symbol())
               continue;//只处理当前货币对
            if(OrderTakeProfit() == 0)//不处理已经为0的
               continue;
            b = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), 0,  0); //将止赢价设置为开仓价.
            error(is(OrderTicket()) + " 删除止盈为0");
           }
        }
  }
//05一键平仓 删止损  参数 当前/全部
void DelSL(const bool dq = true)//当前
  {
   string title = "确定要删除" + ((dq) ? "全部" + Symbol() : "全部订单") + "的止损?";
   string  txt = "删除" + ((dq) ? "全部 " + Symbol() : "全部") + "订单的止损?";
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderType() > OP_SELL) //只处理持仓单
               continue;
            if(dq && OrderSymbol() != Symbol())
               continue;//只处理当前货币对
            if(OrderStopLoss() == 0)//不处理已经为0的
               continue;
            b = OrderModify(OrderTicket(), OrderOpenPrice(), 0, OrderTakeProfit(), 0); //将止赢价设置为开仓价.
            error(is(OrderTicket()) + " 删除止盈改为0");
           }
        }
  }
//05选项平仓 删止盈  参数 当前/全部
void DelTP(const bool dq = true)//当前
  {
   string title = "确定要删除" + ((dq) ? "全部" + Symbol() : "全部订单") + "的止盈?";
   string  txt = "删除" + ((dq) ? "全部 " + Symbol() : "全部") + "订单的止盈?";
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderType() > OP_SELL) //只处理持仓单
               continue;
            if(dq && OrderSymbol() != Symbol())
               continue;//只处理当前货币对
            if(OrderTakeProfit() == 0)//不处理已经为0的
               continue;
            b = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), 0,  0); //将止赢价设置为开仓价.
            error(is(OrderTicket()) + " 删除止盈改为0");
           }
        }
  }
//+------------------------------------------------------------------+
