//
void menu40()
  {
   int inx = 40;
   string p2 = p + "40_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double x = X[inx], x1 = x, y = Y[inx], y1 = y, h = gh, w = 2;
   Edit(B[inx], p2 + "x", "r", "关闭", x, y, h, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "tf", TF_view[tfi], "关键点的周期", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "m", "40关键点", "标题可拖动", x, y, w, h);
   xm(40);
   y += d(h);
   x = x1;
   w = 3.1;
   Edit(B[inx], p2 + "挂多", "挂多", "根据关键点挂多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "挂空", "挂空", "根据关键点挂空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "追单", "追单", "突破后按当前趋势方向下单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "截单", "截单", "到阻力位后逆向下单", x, y, w, h);
   x = x1;
   y += d(h);
   w = 3;
   Edit(B[inx], p2 + "view", (b40view) ? "显示" : "隐藏", "关键点价格线\n显示or隐藏切换", x, y, w, h);
   obg(p2 + "view", (b40view) ? c1 : c0);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "qb", (b40bg) ? "背" : "前", "关键点价格线\n前景or背景切换", x, y, w, h);
   obg(p2 + "qb", (b40bg) ? c1 : c0);
   x += d(w);
   w = 4.2;
   Edit(B[inx], p2 + "py2", "偏移量", "关键点上下偏移量\n向下偏移用负数", x, y, w, h);
   x += d(w);
   w = 3.3;
   Edit(B[inx], p2 + "bias", is(i40bias), "关键点上下偏移量\n可用负数", x, y, w, h, false);
   x = x1;
   w = 6;
   for(int i = 0; i < zs40; i++)
     {
      if(fmod(i, 2) == 0)//3列换行
        {
         x = x1;
         y += d(h);
        }
      if(i == 5)
         w = 5;
      if(i == 9)//奇数
         w = 4.5;
      if(i == 11)//后一个宽度
         w = 4.5;
      if(i == 23)
         w = 4;
      Edit(B[inx], p2 + its(i), T40[i][0], T40[i][1], x, y, w, h);
      if(i == 0)
        {
         w = 3.5;
         ow(p2 + its(i), d(w));
         x += d(w);
         w = 2.5;
         Edit(B[inx], p2 + "MA", is(i40MA), "均线值", x, y, w, h, false);
         w = 6;
         x -= d(3.5);
        }
      if(i == 04)
        {
         w = 5;
         ow(p2 + its(i), d(w));
         x += d(w);
         w = 2;
         Edit(B[inx], p2 + "KN", is(i40KN), "N根K线", x, y, w, h, false);
        }
      if(i == 8)
        {
         w = 4.5;
         ow(p2 + its(i), d(w));//修改前宽
         x += d(w);
         w = 1.5;
         Edit(B[inx], p2 + "整数", is(a1103整数), "1或5,整数1或5", x, y, w, h, false);
         x += d(w);
         Edit(B[inx], p2 + "指数", is(a1103指数), "几个0?", x, y, w, h, false);
        }
      if(i == 10)
        {
         w = 4.5;
         ow(p2 + its(i), d(w));//修改前宽
         x += d(w);
         w = 3;
         Edit(B[inx], p2 + "ZZdep", is(i40ZZdep), "ZZ深度,默认12", x, y, w, h, false);
        }
      if(i == 22)
        {
         w = 4;
         ow(p2 + its(i), d(w));//修改前宽
         x += d(w);
         w = 4;
         Edit(B[inx], p2 + "HT", ds3(d40HT), "前边ZZ与FF回调\n回调幅度,常用0.618", x, y, w, h, false);
        }
      if(i == 5 ||  i == 9 || i == 11 || i == 23) //奇数
         w = 6;//下一个恢复宽度
      x += d(w);
     }
   clr40();
  }
//+------------------------------------------------------------------+
