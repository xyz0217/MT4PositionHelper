//一键平仓功能函数
void OCE_keyclose2(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam == G + "5_0") //当前/全部
        {
         keyAll = !keyAll;
         if(keyAll)
            ObjectSetString(0, G + "5_0", OBJPROP_TEXT, Symbol());
         else
            ObjectSetString(0, G + "5_0", OBJPROP_TEXT, "全部货币");
        }
      if(sparam == G + "5_sym+")
        {
         isym++;
         if(isym >= SymbolsTotal(true))
            isym = 0;
         ChartSetSymbolPeriod(0, SymbolName(isym, true), 0); //改变当前图表货币
        }
      if(sparam == G + "5_sym-")
        {
         isym--;
         if(isym < 0)
            isym = SymbolsTotal(true) - 1;
         ChartSetSymbolPeriod(0, SymbolName(isym, true), 0); //改变当前图表货币
        }
      if(sparam == G + "5_sym")
        {
         B[2] = !B[2];
         menu2();
        }
      if(sparam == G + "5_+1")
        {
         G_lots += 1;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_+0.1")
        {
         G_lots += 0.1;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_+0.01")
        {
         G_lots += 0.01;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_-1")
        {
         G_lots -= 1;
         if(G_lots < 0)
            G_lots = 0.00;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_-0.1")
        {
         G_lots -= 0.1;
         if(G_lots < 0)
            G_lots = 0.00;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_-0.01")
        {
         G_lots -= 0.01;
         if(G_lots < 0)
            G_lots = 0.01;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_×")
        {
         G_lots *= StringToDouble(otxt(G + "5_倍"));
         if(G_lots < 0)
            G_lots = 0.01;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
      if(sparam == G + "5_÷")
        {
         G_lots /= StringToDouble(otxt(G + "5_倍"));
         if(G_lots < 0)
            G_lots = 0.01;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      int 点差 = (int)SymbolInfoInteger(Symbol(), SYMBOL_SPREAD);
      if(sparam == G + "5_手")
        {
         G_lots = StringToDouble(ObjectGetString(0,  G + "5_手", OBJPROP_TEXT));
         if(G_lots < 0.01)
            G_lots = 0.01;
         ObjectSetString(0, G + "5_手", OBJPROP_TEXT, DoubleToStr(G_lots, 2));
         G_lots = NormalizeDouble(G_lots, 2);
        }
      if(sparam == G + "5_倍")
        {
         倍数 = StringToDouble(ObjectGetString(0,  G + "5_倍", OBJPROP_TEXT));
         if(倍数 <= 0)
            倍数 = 2;
         otxt(G + "5_倍", DoubleToStr(倍数, 1));
        }
      if(sparam == G + "5_止损点")
        {
         止损点 = StrToInteger(otxt(G + "5_止损点"));
         if(止损点 != 0 && 止损点 < 点差 * 2)
            止损点 = 点差 * 2;
         otxt(G + "5_止损点", IntegerToString(止损点, 0));
        }
      if(sparam == G + "5_止盈点")
        {
         止盈点 = StrToInteger(otxt(G + "5_止盈点"));
         if(止盈点 != 0 && 止盈点 < 点差 * 2)
            止盈点 = 点差 * 2;
         otxt(G + "5_止盈点", IntegerToString(止盈点, 0));
        }
     }
   if(id == CHARTEVENT_MOUSE_MOVE)//移动事件
     {
      if(B[4])
         for(int i = 1; i < 10; i++)
           {
            按钮变色(G + "5_" + IntegerToString(i), lparam, dparam, sparam);
           }
     }
  }
//一键平仓
void menu5()//绘制菜单
  {
   int inx = 5;
   string G2 = G + "5_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, G2);
      return;
     }
   double w = 9;
   double h = gh;
   double h2 = h / 2;
   int x = X[inx];
   int y = Y[inx];
   int x0 = X[inx];
   int y0 = Y[inx];
//string keyclosetxt[] = {"当前/全部", "全平仓", "平多单", "平空单", "平盈利", "平亏损", "保本止损", "保本止盈", "删挂单", "删止损止盈"};
   w = 15;
   Edit(B[inx], G2 + "m", "一键平仓", "可拖动", x0, y0, w, h);  //标题不可编辑,可移动
   x = x + d(w);
   Edit(B[inx],  G2 + "x", "r", "关闭", x, y,  h, h);  //关闭按钮
   oft(G2 + "x", "Webdings");
   x = x0;
   y = y + d(h);
   w = 6;
   Edit(B[inx], G2 + "平多1/2", "平多1/2", "当前图表货币\n平仓多单总手数的1/2", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平多1/3", "平多1/3", "当前图表货币\n平仓多单总手数的1/3",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平多1/4", "平多1/4", "当前图表货币\n平仓多单总手数的1/4", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平多2/3", "平多2/3", "当前图表货币\n平仓多单总手数的2/3", x, y, w, h);
   y = y + d(h);
   x = x0;
   Edit(B[inx], G2 + "平空1/2", "平空1/2", "当前图表货币\n平仓空单总手数的1/2", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平空1/3", "平空1/3", "当前图表货币\n平仓空单总手数的1/3",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平空1/4", "平空1/4", "当前图表货币\n平仓空单总手数的1/4", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平空2/3", "平空2/3", "当前图表货币\n平仓空单总手数的2/3", x, y, w, h);
   y = y + d(h);
   x = x0;
   w = 12;
   Edit(B[inx], G2 + "仅当前", "下面仅" + Symbol(), "下面操作仅针对当前图表的货币", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "全部", "对全部持仓对象", "下面操作针对所有持仓的交易对象", x, y, w, h);
   x = x0;
   y = y + d(h);
   w = 6;
   Edit(B[inx], G2 + "全平仓", "全平仓", "持仓单全部平仓\n不包含没有成交的挂单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "清空挂单", "清空挂单", "删除全部挂单\n不包含已开仓的持仓单",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "清空止盈", "清空止盈", "删除全部止盈\n修改止盈为0", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "清空止损", "清空止损", "删除全部止损\n修改止损为0", x, y, w, h);
   y = y + d(h);
   x = x0;
   Edit(B[inx], G2 + "平多单", "平多单", "平仓多单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平空单", "平空单", "平仓空单",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平盈利", "平盈利", "平仓盈利单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平亏损", "平亏损", "平仓亏损单", x, y, w, h);
   y = y + d(h);
   x = x0;
   w = 6;
   Edit(B[inx], G2 + "平多盈利", "平多盈利", "平多单的盈利单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平空盈利", "平空盈利", "平空单的盈利单",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平多亏损", "平多亏损", "平多单的亏损单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "平空亏损", "平空亏损", "平空单的亏损单", x, y, w, h);
   y = y + d(h);
   x = x0;
   Edit(B[inx], G2 + "最早建仓", "最早建仓", "平一单\n最早建仓的一个订单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "最晚建仓", "最晚建仓", "平一单\n最晚建仓的一个订单",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "最高价格", "价格最高", "平一单\n价格最高的一个订单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "最低价格", "价格最低", "平一单\n价格最低的一个订单", x, y, w, h);
   y = y + d(h);
   x = x0;
   Edit(B[inx], G2 + "最大盈利", "最大盈利", "平一单\n最大盈利的一个订单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "最小盈利", "最小盈利", "平一单\n最小盈利的一个订单",  x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "最大亏损", "最大亏损", "平一单\n最大亏损的一个订单", x, y, w, h);
   x = x + d(w);
   Edit(B[inx], G2 + "最小亏损", "最小亏损", "平一单\n最小亏损的一个订单", x, y, w, h);
  }

//
//void keysym()
//  {
//   string G2 = G + "sym";
//   if(!keysymview)
//     {
//      ObjectsDeleteAll(0, G2);
//      return;
//     }
//   double w = 6;
//   double h = gh;
//   int iSymbolTotal = SymbolsTotal(true);
//   Edit(keysymview,  G2 + "m", "商品列表", "可移动\n请选择商品名", symx, symy,  w, h);
//   for(int i = 0, j = 0, hff = 0; i < iSymbolTotal ; i++, hff++)
//     {
//      if(fmod(i, 25) == 0)
//        {
//         j++;
//         hff = 0;
//        }
//      string name = G2 + IntegerToString(i);
//      Edit(keysymview,  name, SymbolName(i, true), SymbolName(i, true), symx + d(w) * (j - 1), symy + d(h) * (hff + 1),  w, h);
//     }
//  }
//1一键全平仓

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
