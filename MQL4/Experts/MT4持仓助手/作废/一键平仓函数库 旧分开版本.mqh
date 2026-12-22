//1一键全平仓
void key_Close(bool bool_f = true)
  {
   int iOrders = OrdersTotal() ;
   if(iOrders <= 0)
      return;
   for(int pos = iOrders - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            if(bool_f)
               continue;//只处理当前图表对应货币
         double ask = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
         double bid = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
         if(OrderType() == OP_SELL)
           {
            if(!OrderClose(OrderTicket(), OrderLots(), ask, G_Slippage))
               error("全平空单时");
           }
         if(OrderType() == OP_BUY)
           {
            if(!OrderClose(OrderTicket(), OrderLots(), bid, G_Slippage))
               error("平多单时");
           }
        }
      else
         error();
     }
  }
//2平多单
void CloseBuy(bool bool_f = true)
  {
   double close_Price = 0;
   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
   for(i = iOrders - 1; i >= 0; i--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            if(bool_f)
               continue;
         if(OrderType() == OP_BUY)
           {
            if(OrderType() == OP_BUY)
               close_Price = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
            if(OrderType() == OP_SELL)
               close_Price = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
            if(!OrderClose(OrderTicket(), OrderLots(), close_Price, G_Slippage)) //平仓 OrderType()0=买 1 =卖
               Print(OrderTicket(), error());
           }
        }
      else
         error();
     }
  }
//3平空单
void CloseSell(bool bool_f = true)
  {
   double close_Price = 0;
   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
   for(i = iOrders - 1; i >= 0; i--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            if(bool_f)
               continue;
         if(OrderType() == OP_SELL)
           {
            if(OrderType() == OP_BUY)
               close_Price = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
            if(OrderType() == OP_SELL)
               close_Price = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
            if(!OrderClose(OrderTicket(), OrderLots(), close_Price, G_Slippage)) //平仓 OrderType()0=买 1 =卖
               Print(OrderTicket(), error());
           }
        }
      else
         error();
     }
  }
//4平盈利
void CloseProfit(bool bool_f = true)
  {
   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
   for(i = iOrders - 1; i >= 0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            if(bool_f)
               continue;
         if(OrderProfit() >= 0)
           {
            double ask = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
            double bid = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
            if(OrderType() == OP_SELL)
              {
               if(!OrderClose(OrderTicket(), OrderLots(), ask, G_Slippage)) //平仓 OrderType()0=买 1 =卖
                  Print(OrderTicket(), error());
              }
            if(OrderType() == OP_BUY)
              {
               if(!OrderClose(OrderTicket(), OrderLots(), bid, G_Slippage)) //平仓 OrderType()0=买 1 =卖
                  Print(OrderTicket(), error());
              }
           }
         else
            error();
        }
     }
  }
//5平亏损
void CloseLoss(bool bool_f = true)
  {
   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
   for(i = iOrders - 1; i >= 0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            if(bool_f)
               continue;
         if(OrderProfit() < 0)
           {
            double ask = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
            double bid = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
            if(OrderType() == OP_SELL)
              {
               if(!OrderClose(OrderTicket(), OrderLots(), ask, G_Slippage)) //平仓 OrderType()0=买 1 =卖
                  Print(OrderTicket(), error());
              }
            if(OrderType() == OP_BUY)
              {
               if(!OrderClose(OrderTicket(), OrderLots(), bid, G_Slippage)) //平仓 OrderType()0=买 1 =卖
                  Print(OrderTicket(), error());
              }
           }
         else
            error();
        }
     }
  }
//当前 多空 盈亏
void Closedkyk(const bool dq = true, const bool dk = true, const bool yk = true)
  {
//int G_Slippage=0;//外部变量滑点
   int iOrders = OrdersTotal();//订单序号是从0开始，订单总数是1开始。所以要减1
   if(iOrders <= 0)
      return;
   for(int i = iOrders - 1; i >= 0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(dq && OrderSymbol() != Symbol())
            continue;
         if(dk && OrderType() != OP_BUY)
            continue;
         if(!dk && OrderType() != OP_SELL)
            continue;
         if(yk && OrderProfit() < 0)
            continue;
         if(!OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_Slippage))
            error("平仓失败");
        }
      else
         error("订单选择错误");
     }
  }


//8平挂单
void Closegua(bool bool_f = true)
  {
   double close_Price = 0;
   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
   for(i = iOrders - 1; i >= 0; i--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            if(bool_f)
               continue;//只处理当前货币对
         if(OrderType() > OP_SELL)
           {
            if(!OrderDelete(OrderTicket()))//平仓
               Print(OrderTicket(), error());
           }
        }
      else
         error();
     }
  }


//最小止损间距
double minstoplevel(string sym)
  {
   double stoplevel;
   double minstoplevel = MarketInfo(sym, MODE_STOPLEVEL);
   if(minstoplevel == 0)
      stoplevel = MarketInfo(sym, MODE_SPREAD) * 2 + 1;
   else
      stoplevel = minstoplevel + 1;
   return(stoplevel * SymbolInfoDouble(sym, SYMBOL_POINT));
  }

//+------------------------------------------------------------------+
////11破位开仓
//void po_open()
//  {
//   G_po_open = GlobalVariableGet("G_po_open");
//   if(!G_po_open)
//      return;
//   double ask = SymbolInfoDouble(Symbol(), SYMBOL_ASK);
//   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
//   if(bid > iHigh(Symbol(), PERIOD_M1, 1))
//     {
//      //准备开多单
//      int ticket = OrderSend(Symbol(), OP_BUY, lots, ask,G_Slippage, 0, 0);
//      if(ticket < 0)
//         Print("破位开多失败! ", error());
//      else
//        {
//         G_po_open = false;
//         GlobalVariableSet("G_po_open", G_po_open);
//         SetRed(G_po_open, "破位开仓");
//        }
//     }
//   if(bid < iLow(Symbol(), PERIOD_M1, 1))
//     {
//      //准备开空单
//      int ticket = OrderSend(Symbol(), OP_SELL, lots, bid,G_Slippage, 0, 0);
//      if(ticket < 0)
//         Print("破位开空失败! ", error());
//      else
//        {
//         G_po_open = false;
//         GlobalVariableSet("G_po_open", G_po_open);
//         SetRed(G_po_open, "破位开仓");
//        }
//     }
//  }
////11破位平仓
//void po_close()
//  {
//   G_po_close = GlobalVariableGet("G_po_close");
//   if(!G_po_close)
//      return;
//   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
//   for(i = iOrders - 1; i >= 0; i--)
//     {
//      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
//        {
//         if(OrderSymbol() != Symbol())
//            continue;
//         double ask = SymbolInfoDouble(OrderSymbol(), SYMBOL_ASK);
//         double bid = SymbolInfoDouble(OrderSymbol(), SYMBOL_BID);
//         if(OrderType() == OP_SELL)
//           {
//            if(bid > iHigh(OrderSymbol(), PERIOD_M1, 1))
//              {
//               if(!OrderClose(OrderTicket(), OrderLots(), ask,G_Slippage))//平仓 OrderType()0=买 1 =卖
//                  Print(OrderTicket(), error());
//               else
//                 {
//                  G_po_close = false;
//                  GlobalVariableSet("G_po_close", G_po_close);
//                  SetRed(G_po_close, "破位平仓");
//                 }
//              }
//           }
//         if(OrderType() == OP_BUY)
//           {
//            if(bid < iLow(OrderSymbol(), PERIOD_M1, 1))
//              {
//               if(!OrderClose(OrderTicket(), OrderLots(), bid,G_Slippage))//平仓 OrderType()0=买 1 =卖
//                  Print(OrderTicket(), error());
//               else
//                 {
//                  G_po_close = false;
//                  GlobalVariableSet("G_po_close", G_po_close);
//                  SetRed(G_po_close, "破位平仓");
//                 }
//              }
//           }
//         else
//            error();
//        }
//     }
//  }

//+------------------------------------------------------------------+
