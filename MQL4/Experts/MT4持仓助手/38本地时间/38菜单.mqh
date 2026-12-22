//系统显示38
void menu38()
  {
   int inx = 38;
   string p2 = p + "38_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 12, h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "38本地时间", "启用显示移标后\n多次按鼠标滚轮中键\n显示移动的本地时间标签", x + d(h), y, w - h, h);
   y += d(h);
   xm(38);
   w = 6;
   Edit(B[inx], p2 + "00", "显示移标", "启用显示移标后\n多次按鼠标滚轮中键\n显示移动的本地时间标签", x, y, w, h);
   obg(p2 + "00", (b38启用) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "01", "显示间隔", "在底部显示本地时间时间间隔标签", x, y, w, h);
   obg(p2 + "01", (b38底标开关) ? c1 : c0);
   x = x1;
   y += d(h);
   w = 3.5;
   Edit(B[inx], p2 + "10", "时差", "", x, y, w, h);
   x += d(w);
   w = 2.5;
   Edit(B[inx], p2 + "11", is(i38时差), "", x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "12", "偏移", "+-小时数", x, y, w, h);
   x += d(w);
   w = 2.5;
   Edit(B[inx], p2 + "13", is(i38偏移H), "+-小时数", x, y, w, h, false);
   x = x1;
   y += d(h);
   w = 2;
   Edit(B[inx], p2 + "21", is(i38自定间隔H), "自定义底标间隔", x, y, w, h, false);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "22", "H 自定底标间隔", "启用自定义底标间隔", x, y, w, h);
   obg(p2 + "22", (b38自定间隔) ? c1 : c0);
   y += d(h);
   x = x1;
   w = 12;
   Edit(B[inx], p2 + "30", "隐藏原时间标尺", "隐藏原时间标尺,慎用\n如果显示异常\n多切换几次图表周期即可恢复", x, y, w, h);
   obg(p2 + "30", (b隐藏原标尺) ? cr : c0);
  }
//+------------------------------------------------------------------+
