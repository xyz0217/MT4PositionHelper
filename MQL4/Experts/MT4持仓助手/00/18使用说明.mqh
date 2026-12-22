//使用说明
void menu18()
  {
   int inx = 18;
   string  p2 = p  + "18_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 30, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   Edit(true, p2  + "m", "18 使用说明", "标题可移动",  x, y, w, h);
   xm(18);
   x = x1;
   w += h;
   y += d(h);
   Edit(B[inx],  p2 + "00", "一切后果自负.存在若干bug,请先用模拟测试.", "",  x, y, w, h);
   y += d(h);
   Edit(B[inx],  p2 + "01", "鼠标悬停在按钮上面,可显示具体说明", "",  x, y, w, h);
   y += d(h);
   Edit(B[inx],  p2 + "02", "免费公开出来给同行参考创意", "",  x, y, w, h);
   y += d(h);
   Edit(B[inx],  p2 + "03", "发现bug或改进建议请及时反馈", "",  x, y, w, h);
   y += d(h);
   Edit(B[inx],  p2 + "04", "微信XAUSD6 QQ:364191868 Q群:3210497", "",  x, y, w, h);
   y += d(h);
   //Edit(B[inx],  p2 + "05", "部分内容借鉴了别人的源码", "",  x, y, w, h);
  }
//+------------------------------------------------------------------+
