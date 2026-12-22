//
bool b23but[3];
datetime t23time;
#include "日K追踪.mqh"
#include "回调进场.mqh"
//
void  OnTick23()
  {
   if(!b23but[0])
      return;
   GetZZ数组(d23zz数组, i23zz数量);
   if(TimeLocal() > t23time)
      移动止损();
  }
//趋势方向17
void OCE23(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[23])
      return;
   string p2 = p + "23_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "00")//商品
        {
         b23but[0] = !b23but[0];
         obg(p2 + "00", (b23but[0]) ? clr1 : clr0);
        }
      if(sparam == p2 + "01")//商品
        {
         b23but[1] = !b23but[1];
         obg(p2 + "01", (b23but[1]) ? clr1 : clr0);
        }
     }
  }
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
   double w = 6;
   double h = gh;
   int x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   w = 10;
   Edit(B[inx], p2 + "m", " 量化执行", "量化条件执行.", x, y, w, h); //标题不可编辑,可移动
   xzm(inx);
   y += d(h);
   x = x1;
   w = 12;
   Edit(B[inx], p2 + "00", "日K追踪", "基于日K线趋势开仓0.01手,移动止损", x, y, w, h);
   obg(p2 + "00", (b23but[0]) ? clr1 : clr0);
   y += d(h);
   Edit(B[inx], p2 + "01", " ", " 未定义", x, y, w, h);
   obg(p2 + "00", (b23but[1]) ? clr1 : clr0);
   y += d(h);
  }
//+------------------------------------------------------------------+
