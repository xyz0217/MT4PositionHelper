//+------------------------------------------------------------------+
void menu28()
  {
   int inx = 28;
   string p2 = p  + "28_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], x1 = x, y = Y[inx];
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h);
   x += d(h);
   w = 17;
   Edit(B[inx], p2 + "m", "28 复选订单号", "", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 3;
   Edit(B[inx],  p2 + "s", "刷新", "刷新列表,删除多余订单", x, y,  w, h);
   x += d(w);
   xm(28);
   x = x1;
   y += d(h);
   //w = h;
   //Edit(B[inx], p2 + "复选", " ", "复选框", x, y, w, h);
   //x += d(w);
   w = 4.5;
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
   w = 2;
   //Edit(B[inx], p2 + "鼠", "鼠", "用鼠标选择止盈止损", x, y, w, h);
   //x += d(w);
   Edit(B[inx], p2 + "复选框", "选", "复选订单号", x, y, w, h);
   for(int pos =  0 ; pos <= OrdersTotal(); pos++)
     {
      if(!OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
         continue;//订单选择失败
      string ticket = is(OrderTicket());
      x = X[inx];
      y += d(h);
      //w = h;
      //Edit(B[inx], p2 + ticket + "_序号", its(pos), "序号", x, y, w, h);
      //x += d(w);
      w = 4.5;
      Edit(B[inx], p2 + ticket + "_订单号", sub(ticket,4,0), "订单号", x, y, w, h);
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
      //w = 2;
      //Edit(B[inx], p2 + "ms" + ticket, "8", "用鼠标设置止盈或者止损\n鼠标点哪里,哪里就设置止盈或者止损", x, y, w, h);
      //oft(p2 + "ms" + ticket, "Wingdings");
      //x += d(w);
      w = 2;
      Edit(B[inx], p2 + "fx" + ticket, a28存在号((int)ticket) ? "√" : "×", "复选框", x, y, w, h);
      obg(p2 + "fx" + ticket, a28存在号((int)ticket) ? c1 : c0);
      x += d(w);
     }
  }