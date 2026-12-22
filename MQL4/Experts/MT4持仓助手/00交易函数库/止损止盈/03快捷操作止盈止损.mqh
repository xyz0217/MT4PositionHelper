//03快捷操作 鼠标设置挂单止盈止损11 12  //批量操作确认必须在循环之前
//鼠标选价 
void SetSLTPgd(const double price = 0, const bool gd = true, const bool stop = true)
  {
   b03FollowMouse = false;//关闭鼠标
   double TP_price = N(price), SL_price = N(price);
   string title = "确定要在 " + ds(price) + " 设置" + ((stop) ? "止损?" : "止盈?");
   string  txt = Symbol() + " " + ds(price) + "\n设置" + ((gd) ? "全部挂单的" : "不含挂单的") + ((stop) ? "止损?" : "止盈?");
   if(box(b06盈损确认, title, txt))
      for(int cnt = OrdersTotal() - 1; cnt >= 0; cnt--)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderSymbol() != Symbol())//只处理当前货币对
               continue;
            if(gd && OrderType() <= OP_SELL) //只处理挂单
               continue;
            if(!gd && OrderType() > OP_SELL)//只处理开仓单
               continue;
            if(stop)//设置止盈
               TP_price = OrderTakeProfit();//不设置止盈
            if(!stop)//设置止盈
               SL_price = OrderStopLoss();//不设置止损
            OM(OrderTicket(), SL_price,  TP_price, "快捷操作,鼠标设置止盈或止损");
           }
        }
  }
//03快捷操作 设置止盈点数 参数挂单
void SetTP2(const bool gd = true)
  {
   b03FollowMouse = false;
   double SL_int = G_SL;//止损点数
   double TP_int = G_TP;
   double SL_price = 0; //止损价格
   double TP_price = 0;
//批量操作确认必须在循环之前
   string title = "确定要在设置" + ((gd) ? "挂单的" : "持仓单") + "止盈?";
   string  txt = Symbol() + ((gd) ? " 全部挂单的" : " 不含挂单的") + " 止盈.\n止盈 " + is(G_TP) + " 点.";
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
//03快捷操作 设置止损点数 参数挂单
void SetSL2(const bool gd = true)//挂单
  {
   b03FollowMouse = false;
   double SL_int = G_SL;//止损点数
   double TP_int = G_TP;
   double SL_price = 0; //止损价格
   double TP_price = 0;
//批量操作确认必须在循环之前
   string title = "确定要在设置" + ((gd) ? "挂单的" : "持仓单") + "止损?";
   string txt = Symbol() + ((gd) ? " 全部挂单的" : " 不含挂单的") + " 止损.\n止损 " + is(G_SL) + " 点.";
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
//
