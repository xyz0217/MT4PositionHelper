//
int v14ticket;//选中的订单号用于鼠标设置止盈止损
//图表事件
void OCE14(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[14])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      string p2 = p  + "14_";
      if(sparam == p2 + "s")//刷新
        {

         del(p2);
         menu14();
         return;
        }
      if(f(sparam, p2 + "ms")) //选取订单号
        {
         v14ticket = (int)StringSubstr(sparam, l(p2 + "ms"));//从前置长度开始取订单号
         b03FollowMouse = true;
         i03inx = 7;
         // Print("111111");
        }

      if(f(sparam, p2 + "close"))//选取订单号
        {
         v14ticket = (int)StringSubstr(sparam, l(p2 + "close"));//从前置长度开始取订单号
         bool a= OrderClose(v14ticket,OrderLots(),OrderClosePrice(),20);
         if(a)
           {
            PlaySound1();
            del(p2);
            menu14();
            return;
           }
         else
           {
            bool bb=OrderDelete(v14ticket);
            if(bb)
              {
               PlaySound1();
               del(p2);
               menu14();
              }
           }
        }
     }
  }
//+------------------------------------------------------------------+
void menu14()
  {
   int inx = 14;
   string p2 = p  + "14_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], x1 = x, y = Y[inx];
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h);
   x += d(h);
   w = 28.5;
   Edit(B[inx], p2 + "m", "14订单列表鼠标设盈损", "用鼠标点选设置相应的止盈止损位置", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 5;
   Edit(B[inx],  p2 + "s", "手动刷新", "手动刷新列表,更新订单详情 默认5秒自动刷新一次", x, y,  w, h);
   x += d(w);
   xm(14);
   x = x1;
   y = y + d(h);
   w = h;
   Edit(B[inx], p2 + "复选", " ", "复选框", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "订单号", "订单号", "订单号", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "货币名", "货币名", "货币名", x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "订单类型", "类型", "订单类型", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "手数", "手数", "手数", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "风险", "风险", "当天可能造成的最大风险\n止损的亏损金额", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "获利", "获利", "每个订单获利或亏损的情况", x, y, w, h);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "关闭", "关闭", "点击 关闭这个订单", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "管理", "鼠", "选中订单号进行管理", x, y, w, h);
//---------------
   int iOrders = OrdersTotal() ;
   if(iOrders <= 0)//没有订单
      return;
   for(int pos =  0 ; pos <= iOrders; pos++)
     {
      if(!OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
         continue;//订单选择失败
      string ticket = is(OrderTicket());
      x = X[inx];
      y = y + d(h);
      w = h;
      Edit(B[inx], p2 + ticket + "_序号", its(pos), "序号", x, y, w, h);
      x += d(w);
      w = 8;
      Edit(B[inx], p2 + ticket + "_订单号", ticket, "订单号", x, y, w, h, false);
      x += d(w);
      w = 8;
      Edit(B[inx], p2 + ticket + "_货币名", OrderSymbol(), "货币名", x, y, w, h);
      x += d(w);
      w = 3.5;
      Edit(B[inx], p2 + ticket + "_订单类型", outOrderType(OrderType()), "订单类型", x, y, w, h);
      x += d(w);
      w = 4;
      Edit(B[inx], p2 + ticket + "_手数", ds2(OrderLots()), "手数", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + ticket + "_风险", "-" + ds2(RiskCalc14(OrderTicket())), "当天可能造成的最大风险\n止损的亏损金额", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + ticket + "_获利", ds2(Profit14(OrderTicket())), "每个订单获利或亏损的情况", x, y, w, h);
      x += d(w);
      w = 2;
      Edit(B[inx], p2 +"close" + ticket, "x", "点击 关闭这个订单", x, y, w, h);
      oft(p2 +"close" + ticket, "Wingdings");
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "ms" + ticket, "8", "用鼠标设置止盈或者止损\n鼠标点哪里,哪里就设置止盈或者止损", x, y, w, h);
      oft(p2 + "ms" + ticket, "Wingdings");
      //x += d(h);
      //Edit(B[inx], p2 + "SL" + ticket, "L", "以关键点价格设置止损\n仅单次修改,不移动", x, y, h, h);
      //oft(p2 + "SL" + ticket, "Wingdings");
      //x += d(h);
      //Edit(B[inx], p2 + "TP" + ticket, "J", "以关键点价格设置止盈\n仅单次修改,不移动", x, y, h, h);
      //oft(p2 + "TP" + ticket, "Wingdings");
     }
  }

//获利计算
double Profit14(const int tick)
  {
   for(int  i = 0; i < OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS))
        {
         if(OrderTicket() == tick)
           {
            return(NormalizeDouble(OrderProfit(), 2));
           }
        }
     }
   return(0);
  }

// 风险计算
double RiskCalc14(const int tick)
  {
   for(int  i = 0; i < OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS))
        {
         if(OrderTicket() == tick)
           {
            double  dians;
            double  point = SymbolInfoDouble(OrderSymbol(), SYMBOL_POINT);
            if(OrderStopLoss() != 0)
               dians = fabs(OrderOpenPrice() - OrderStopLoss()) / point ; //止损点数
            else
               dians = iATR(OrderSymbol(), PERIOD_D1, 60, 1) / point; //平均波幅
            //double  dians = fabs(OrderOpenPrice() - OrderStopLoss()) / point;//止损点数
            double  dianz = SymbolInfoDouble(NULL, SYMBOL_TRADE_TICK_VALUE) * OrderLots();
            return(NormalizeDouble(dians * dianz, 2));
           }
        }
     }
   return(0);
  }
//+------------------------------------------------------------------+
