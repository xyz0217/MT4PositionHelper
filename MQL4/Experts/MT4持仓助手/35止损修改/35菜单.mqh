//
bool B35[10];
//
#include "35OCE.mqh"
#include "35读写函数.mqh"
//+------------------------------------------------------------------+
void OnInit35()
  {
   if(!B[35])
      return;
  }
//+------------------------------------------------------------------+
void  OnTick35()
  {
  }
//
void menu35(const string ticket = "0")
  {
   int inx = 35;
   string p2 = p + "35_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 24, h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", X[inx], Y[inx],  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "35止损条件修改", "止损条件修改", X[inx] + d(h), Y[inx], w - h, h);
   y += d(h);
   xm(35);
   w = 8;
   Edit(B[inx], p2 + "00", a35txt[0], "0 订单号", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "01", a35txt[1], "1 货币名", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "02", a35txt[2], "2 类型", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "03", a35txt[3], "3 手数", x, y, w, h);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "选择条件", "选择条件", "请点击右边", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "周期", a35txt[4], "4 周期", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "止损依据", a35txt[5], "5 止损依据", x, y, w, h);
   x += d(w);
   w = 2.5;
   Edit(B[inx], p2 + "序号", a35txt[6], "6 止损依据序号 ", x, y, w, h);
   x += d(w);
   w = 4.5;
   Edit(B[inx], p2 + "参数1", a35txt[7], "7 参数1", x, y, w, h);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "止损注释2", "止损注释", "8 止损注释", x, y, w, h);
   x += d(w);
   w = 18;
   Edit(B[inx], p2 + "止损注释", a35txt[8], "8 止损注释", x, y, w, h, false);
//y += d(h);
//x = x1;
//w = 24;
//w = 4;
//Edit(B[inx], p2 + "收线周期", " ", "收线周期", x, y, w, h);
//x += d(w);
//Edit(B[inx], p2 + "收阴阳", " ", "收阴线或收阳线", x, y, w, h);
//x += d(w);
//Edit(B[inx], p2 + "收线启用", " ", "已启用/已停止", x, y, w, h);
//x += d(w);
//w = 12;
//Edit(B[inx], p2 + "平仓时间", " ", "平仓时间", x, y, w, h);
  }
//+------------------------------------------------------------------+
