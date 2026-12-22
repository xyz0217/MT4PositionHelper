//
void menu39()
  {
   int inx = 39;
   string p2 = p + "39_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 2, h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "jiange2", "提醒间隔", "提醒间隔(分钟)不重复提醒", x, y, w, h);
   x += d(w);
   w = 2.5;
   Edit(B[inx], p2 + "间隔", is(i39间隔), "提醒间隔(分钟)不重复提醒", x, y, w, h, false);
   x += d(w);
   w = 6.5;
   Edit(B[inx], p2 + "倒计时", TimeToString(a39time - TimeLocal(), TIME_SECONDS), "下次提醒时间倒计时\n点击重置倒计时,立即提醒", x, y, w, h);
   x += d(w);
   w = 20;
   Edit(B[inx], p2 + "m", "39 指定商品名合计盈亏平仓", "指定商品名合计盈亏平仓\n为防止版本更新导致的参数错乱\n平仓状态不保存", x, y, w, h);
   xm(39);
   w = 3;
   x = x1;
   y += d(h);
   for(int i = 0; i < zs39; i++)
     {
      w = 7;
      Edit(B[inx], p2 + its(i) + "sym", S39[i], "请点击选择相应商品名", x, y, w, h);
      x += d(w);
      w = 3.5;//0大于值,1提醒,2平仓,3小于值,4提醒,5平仓,
      Edit(B[inx], p2 + its(i) + "dy2", "大于", "单商品名总获利大于等于", x, y, w, h);
      x += d(w);
      w = 4.5;
      Edit(B[inx], p2 + its(i) + "00", ds0(D39[i][0]), "大于值", x, y, w, h, false);
      x += d(w);
      w = 3.5;
      Edit(B[inx], p2 + its(i) + "01", "提醒", "平仓操作", x, y, w, h);
      obb(p2 + its(i) + "01", D39[i][1]);
      x += d(w);
      Edit(B[inx], p2 + its(i) + "02", "平仓", "平仓操作", x, y, w, h);
      obb(p2 + its(i) + "02", D39[i][2]);
      x += d(w);
      w = 3.5;
      Edit(B[inx], p2 + its(i) + "xy2", "小于", "单商品名总获利小于或等于", x, y, w, h);
      x += d(w);
      w = 4.5;
      Edit(B[inx], p2 + its(i) + "03", ds0(D39[i][3]), "单商品名总获利小于或等于金额", x, y, w, h, false);
      x += d(w);
      w = 3.5;
      Edit(B[inx], p2 + its(i) + "04", "提醒", "提醒", x, y, w, h);
      obb(p2 + its(i) + "04", D39[i][4]);
      x += d(w);
      Edit(B[inx], p2 + its(i) + "05", "平仓", "平仓操作", x, y, w, h);
      obb(p2 + its(i) + "05", D39[i][5]);
      y += d(h);
      x = x1;
     }
  }
//+------------------------------------------------------------------+
