//
void menu44()
  {
   int inx = 44;
   string p2 = p + "44_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 2, w1 = 10;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  w, h);  //Wingdings
   x += d(w);
   Edit(B[inx], p2 + "dep", is(i44dep), "数量", x, y, w, h, false);
   x += d(w);
   w = w1 - 4;
   Edit(B[inx], p2 + "m", "临时脚本", "Print计算输出", x, y, w, h);
   xm(44);
   x = x1;
   y += d(h);
   w = w1 - 2;
   Edit(B[inx], p2 +  "00", "0 全局变量",  "显示全部全局变量", x, y, w, h);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 +  "00b", "删",  "删除全局变量", x, y, w, h);
   y += d(h);
   x = x1;
   w = w1;
   Edit(B[inx], p2 +  "01", "1 回调统计", "回调", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "02", "2 FF统计", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "03", "3 ZZ统计", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "04", "4 ", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "05", "5 ", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "06", "6 ", "", x, y, w, h);
   x = x1;
   y += d(h);
  }
//
