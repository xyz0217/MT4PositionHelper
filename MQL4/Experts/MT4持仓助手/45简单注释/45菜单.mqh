//
void menu45()
  {
   int inx = 45;
   string p2 = p + "45_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 2;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  w, h);  //Wingdings
   x += d(w);
   w = 3.5;
   Edit(B[inx],  p2 + "del", "全删",  "全删注释", x, y,  w, h);  //Wingdings
   x += d(w);
   Edit(B[inx],  p2 + "review", "刷新",  "刷新显示,清理掉多余显示", x, y,  w, h);  //Wingdings
   x += d(w);
   w = 9 + zs45w;
   Edit(B[inx], p2 + "m", "45 简单注释", "给订单加注释\n之前写的太复杂,重写一个简单的", x, y, w, h);
   xm(45);
   x = x1;
   y += d(h);
   w = 4;
   Edit(B[inx], p2 +  "00", "尾号", "订单尾号", x, y, w, h);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 +  "01", "货币名",  "", x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "02", "类型", "", x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "03", "手数", "", x, y, w, h);
   x += d(w);
   w = zs45w - 2;
   Edit(B[inx], p2 + "04", "注释", "", x, y, w, h);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "05", is(zs45w), "注释宽度", x, y, w, h, false);
   for(int i = 0; i < zs45; i++)
     {
      x = x1;
      y += d(h);
      w = 4;
      Edit(B[inx], p2 +  its(i) + "00", sub(s45arr[i][0], 4, 5), "", x, y, w, h);
      x += d(w);
      w = 7;
      Edit(B[inx], p2 +  its(i) + "01", s45arr[i][1],  "", x, y, w, h);
      x += d(w);
      w = 3.5;
      Edit(B[inx], p2 + its(i) + "02", s45arr[i][2], "", x, y, w, h);
      x += d(w);
      w = 3.5;
      Edit(B[inx], p2 + its(i) + "03", s45arr[i][3], "", x, y, w, h);
      x += d(w);
      w = zs45w;
      Edit(B[inx], p2 + its(i) + "04", s45arr[i][4], "", x, y, w, h, false);
     }
   x = x1;
   y += d(h);
   w = 18 + zs45w;
   Edit(B[inx], p2 + "06", "", "注释状态栏", x, y, w, h);
  }
//
