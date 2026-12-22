//
void menu46()
  {
   int inx = 46;
   string p2 = p + "46_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 2;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  w, h);  //Wingdings
   x += d(w);
   w = 4;
   Edit(B[inx],  p2 + "edit", is(edit46),  "", x, y,  w, h, false); //Wingdings
   x += d(w);
   w = 24;
   Edit(B[inx], p2 + "m", "46 关键点预警", "关键点预警", x, y, w, h);
   xm(46);
   x = x1;
   y += d(h);
   w = 7;
   Edit(B[inx], p2 +  "货币名", "货币名","", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 +  "周期", "周期","", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 +  "00", "关键点", "名称", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 +  "01", "间隔",  "提醒间隔", x, y, w, h);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "02", "倒计时", "倒计时", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "03", "提醒", "开关", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "04", "开多", "开多", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "05", "开空", "开空", x, y, w, h);
   x = x1;
   y += d(h);
   for(int i = 0; i < zs46; i++)
     {
      w = 7;
      Edit(B[inx], p2 + its(i) + "sym", sym46[i], "货币名", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + its(i) + "tf", "周期", "周期", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + its(i) + "name", s46t[i], "名称", x, y, w, h);
      x += d(w);
      w = 4;
      Edit(B[inx], p2 +  its(i) + "00", is(arr46[i][0]), "提醒间隔", x, y, w, h, false);
      x += d(w);
      w = 7;
      Edit(B[inx], p2 +  its(i) + "time", TimeToStr(t46[i] - TimeLocal(), TIME_MINUTES), "倒计时", x, y, w, h);
      x += d(w);
      w = 4;
      Edit(B[inx], p2 +  its(i) + "01", "提醒" + bx(arr46[i][1]), "提醒开关", x, y, w, h);
      obb(p2 +  its(i) + "01", arr46[i][1]);
      x += d(w);
      w = 4;
      Edit(B[inx], p2 +  its(i) + "02", "开多" + bx(arr46[i][2]), "开多", x, y, w, h);
      obb(p2 +  its(i) + "02", arr46[i][2]);
      x += d(w);
      w = 4;
      Edit(B[inx], p2 +  its(i) + "03", "开空" + bx(arr46[i][3]), "开空", x, y, w, h);
      obb(p2 +  its(i) + "03", arr46[i][3]);
      x += d(w);
      w = 4;
      x = x1;
      y += d(h);
     }
  }
//
