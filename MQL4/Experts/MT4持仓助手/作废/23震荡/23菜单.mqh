//
void menu23()
  {
   int inx = 23;
   string p2 = p  + "23_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x += d(h);
   w = 10;
   Edit(B[inx], p2 + "m", "23无脑开仓", "标题可移动", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   y += d(h);
   x = x1;
   w = 3.5;
   Edit(B[inx], p2 + "01", "今日", "今日K线\n现价立刻开仓", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "02", "昨日", "昨日K线\n现价立刻开仓", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "03", "破位", "破前高开多,破前低开空\n现价立刻开仓", x, y, w, h);
   //x = x1;
   //y += d(h);
   //w = 3;
   //Edit(B[inx], p2 + "11", "高", "前高", x, y, w, h);
   //x += d(w);
   //Edit(B[inx], p2 + "12", "上6", "上6", x, y, w, h);
   //x += d(w);
   //Edit(B[inx], p2 + "13", "下6", "下6", x, y, w, h);
   //x += d(w);
   //Edit(B[inx], p2 + "14", "低", "前低", x, y, w, h);
   // x = x1;
   //x += d(w);
   //y += d(h);
   //Edit(B[inx], p2 + "22", "上6", "前低", x, y, w, h);
   //y += d(h);
  }
//+------------------------------------------------------------------+
