//
void menu24()
  {
   int inx = 24;
   string p2 = p + "24_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 25, h = gh, x = X[inx], y = Y[inx], y1 = y,  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "24 线型列表", "", x + d(h), y, w, h);
   xm(24);
   w = 7;
   for(int i = 0; i < zsl; i++)
     {
      if(fmod(i, 3) == 0)//3列换行
        {
         x = x1;
         y += d(h);
        }
      Edit(B[inx], p2 + "line" + is(i) + "set", ltxt[i], ltxt[i] + " " + is(i) + "\n颜色与线型设置", x, y, w, h);
      x += d(w);
      w = 2;
      Edit(B[inx], p2 + "line" + is(i) + "view", "", ltxt[i] + " " + is(i) + "\n颜色与线型设置", x, y, h, h);
      obg(p2 + "line" + is(i) + "view", (i == 0) ? c0 : lc[i]);
      x += d(w);
      w = 7;
     }
   y += d(h);
   x = x1;
   w = 27;
   Edit(B[inx], p2 + "状态栏", "选择"+ltxt[lli]+"线型", "线形选择状态栏", x, y, w, h);
  }
//+------------------------------------------------------------------+
