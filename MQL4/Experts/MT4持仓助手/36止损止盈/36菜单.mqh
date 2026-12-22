//
void menu36()
  {
   int inx = 36;
   string p2 = p + "36_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 16, h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "36止损止盈", "止损止盈设置专区", x + d(h), y, w - h, h);
   y += d(h);
   xm(36);
   w = 6;
   Edit(B[inx], p2 + "00", "订单范围", "操作的订单范围", x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "01", v42t(), "操作的订单范围", x, y, w, h);
   x = x1;
   y += d(h);
   w = 5.3;
   Edit(B[inx], p2 + "10", "点数", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "11", "价格", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "12", "金额", "", x, y, w, h);
   obg(p2 + "10", (i36type == 0) ? c1 : c0);
   obg(p2 + "11", (i36type == 1) ? c1 : c0);
   obg(p2 + "12", (i36type == 2) ? c1 : c0);
   x = x1;
   y += d(h);
   if(i36type == 0)
     {
      w = 6;
      Edit(B[inx], p2 + "d40", "止损点数", "止损点数", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + "d41", is(i36止损点数), " ", x, y, w, h, false);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "d42", "ATR", "选择ATR振幅", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "d43", "设置", " ", x, y, w, h);
      x = x1;
      y += d(h);
      w = 6;
      Edit(B[inx], p2 + "d50", "止盈点数", "", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + "d51", is(i36止盈点数), " ", x, y, w, h, false);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "d52", "ATR", "选择ATR振幅", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "d53", "设置", " ", x, y, w, h);
     }
//
   if(i36type == 1)
     {
      w = 6;
      Edit(B[inx], p2 + "p40", "止损价格", "止盈价格", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + "p41", ds(i36止损价格), "止损价格", x, y, w, h, false);
      x += d(w);
      w = 2;
      Edit(B[inx], p2 + "p42", "鼠", "用鼠标选择图表中的价格", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "p43", "键", "取当前关键点的价格", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "p44", "设置", " ", x, y, w, h);
      x = x1;
      y += d(h);
      w = 6;
      Edit(B[inx], p2 + "p50", "止盈价格", "止盈价格", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + "p51", ds(i36止盈价格), "止盈价格", x, y, w, h, false);
      x += d(w);
      w = 2;
      Edit(B[inx], p2 + "p52", "鼠", "用鼠标选择图表中的价格", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "p53", "键", "取当前关键点的价格", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "p54", "设置", " ", x, y, w, h);
     }
//
   if(i36type == 2)
     {
      w = 6;
      Edit(B[inx], p2 + "e40", "止损金额", "止损点数", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + "e41", ds2(i36止损金额), " ", x, y, w, h, false);
      x += d(w);
      w = 1;
      Edit(B[inx], p2 + "e42", usd, "止损金额", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "e43", "设置", " ", x, y, w, h);
      x = x1;
      y += d(h);
      w = 6;
      Edit(B[inx], p2 + "e50", "止盈金额", "", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 + "e51", ds2(i36止盈金额), " ", x, y, w, h, false);
      x += d(w);
      w = 1;
      Edit(B[inx], p2 + "e52", usd, "止损金额", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + "e53", "设置", " ", x, y, w, h);
     }
   x = x1;
   y += d(h);
   w = 11;
   Edit(B[inx], p2 + "自动止损止盈", "自动设止损止盈" + bx(b36自动止损止盈), "自动设置止损和止盈\n自动将没有止盈止损的订单加上止盈止损", x, y, w, h);
   obg(p2 + "自动止损止盈", (b36自动止损止盈) ? cr : c0);
  }
//+------------------------------------------------------------------+
