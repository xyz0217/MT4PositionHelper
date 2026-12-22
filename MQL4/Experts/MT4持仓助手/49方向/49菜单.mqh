//
void menu49()
  {
   int inx = 49;
   string p2 = p  + "49_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double h = gh, x1 = X[inx], x = x1, y = Y[inx], y1, w = h;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "m", "49方向", "49 方向 标题可拖动\n标题栏",  x, y, w, h);
   xm(49);
   x = x1;
   y += d(h);
   y1 = y;
   w = 3;
   v49多空识别();
   for(int i = 0; i < zs49; i++)
     {
      Edit(B[inx], p2 + its(i) + tf49[i], tf49[i], tf49[i],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + its(i) + "dk", (b49dk[i]) ? "多" : "空", tf49[i] + "多空状态",  x, y, w, h);
      obg(p2 + its(i) + "dk", (b49dk[i]) ? clrDarkOrange : clrYellowGreen);
      x = x1;
      y += d(h);
     }
  }
//+------------------------------------------------------------------+
