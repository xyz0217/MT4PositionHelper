//
void menu08()
  {
   int inx = 8;
   string p2 = p  + "08_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double h = gh, x1 = X[inx], x = x1, y = Y[inx], y1, w = h;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "jg", is(i08jg),  "重复提醒时间间隔", x, y, w, h, false);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "djs", TimeToString(t08limit - TimeLocal(), TIME_SECONDS),  "重复提醒限制\n下次提醒时间倒计时", x, y, w, h);
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 + "lot", ds2(d08lot), "手数",  x, y, w, h,false);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "手", "手", "",  x, y, w, h);
   x += d(w);
   w = 11.7;
   Edit(B[inx], p2 + "m", "8 周期共振", "标题可拖动\n标题栏",  x, y, w, h);
   xm(8);
   x = x1;
   y += d(h);
   y1 = y;
   w = 3;
   v08多空识别();
   for(int i = 0; i < zs08; i++)
     {
      y = y1;
      Edit(B[inx], p2 + its(i) + tf08[i], tf08[i], tf08[i],  x, y, w, h);
      y += d(h);
      Edit(B[inx], p2 + its(i) + "dk", (b08dk[i]) ? "多" : "空", tf08[i] + "多空状态",  x, y, w, h);
      obg(p2 + its(i) + "dk", (b08dk[i]) ? clrDarkOrange : clrYellowGreen);
      y += d(h);
      Edit(B[inx], p2 + its(i) + "fx", (b08fx[i]) ? "√" : "×", tf08[i] + "复选,选择",  x, y, w, h);
      obg(p2 + its(i) + "fx", (b08fx[i]) ? c1 : c0);
      x += d(w);
     }
   x = x1;
   y += d(h);
   w = 3.5;
   Edit(B[inx], p2 + "如果", "如果", "",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "N", is(a08fxzs()), "复选的总数",  x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "N2", "个条件相同就", "",  x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "提醒", (b08tx) ? "提醒√" : "提醒×", "参数设置里发送提醒功能要打开.\nAPP Email 弹窗",  x, y, w, h);
   obg(p2 + "提醒", (b08tx) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "开仓", (b08kc) ? "开仓√" : "开仓×", "根据所选方向\n全部相同则开仓一次",  x, y, w, h);
   obg(p2 + "开仓", (b08kc) ? c1 : c0);
  }
//+------------------------------------------------------------------+
