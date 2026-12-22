//
void menu20()
  {
   int inx = 20;
   string p2 = p + "20_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 19, h = gh, x = X[inx], y = Y[inx], y1 = y,  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "20 颜色设置", "", x + d(h), y, w, h);
   xm(20);
   w = 5;
   for(int i = 0; i < zsc; i++)
     {
      if(fmod(i, 3) == 0)//3列换行
        {
         x = x1;
         y += d(h);
        }
      if(i == 0)
        {
         w = 7;
         Edit(B[inx], p2 + "恢复默认", "恢复默认", "恢复默认颜色", x, y, w, h);
        }
      else
        {
         Edit(B[inx], p2 + "clr" + is(i) + "set", cctxt[i], cctxt[i] + "颜色设置 " + is(i), x, y, w, h);
         x += d(w);
         w = 2;
         Edit(B[inx], p2 + "clr" + is(i) + "view", "", cctxt[i] + "颜色设置 " + is(i), x, y, h, h);
         obg(p2 + "clr" + is(i) + "view", CC[i]);
        }
      x += d(w);
      w = 5;
     }
   y += d(h);
   x = x1;
   w = 21;
   Edit(B[inx], p2 + "状态栏", " ", " ", x, y, w, h);
  }
//+------------------------------------------------------------------+
