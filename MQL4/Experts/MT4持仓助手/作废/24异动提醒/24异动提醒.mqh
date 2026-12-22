//
#define zs24 9
bool B24[zs24];
#include "24异动提醒函数.mqh"
void  OnTick24()
  {
   if(B24[3])
      点差警报();
   if(B24[4])
     {
      放量警报("GBPUSDm");
      放量警报("XAUUSDm");
     }
   if(B24[5])
     {
      关键点报警(1, "DXYm");
      关键点报警(1, "GBPUSDm");
      关键点报警(1, "XAUUSDm");
     }
   if(B24[6])
     {
      穿越比特币("BTCUSDm");
     }
  }
//
void OCE24(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[24])
      return;
   string p2 = p + "24_";
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      for(int i = 0; i < 15; i++)
        {
         if(sparam == p + "24_" + its(i)) //如果是菜单项
           {
            view_bool(i, B24, sparam);
           }
        }
 
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2 + "05")
        {
        }
     }
  }
//列表拖动时刷新数据需要优化
void menu24()
  {
   int inx = 24;
   string p2 = p  + "24_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   w = 8;
   Edit(B[inx], p2 + "m", "  ", " ", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   x = x1;
   y += d(h);
   w = 3;
   Edit(B[inx], p2 + "00", "弹窗", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "01", "推送", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "02", "邮件", "", x, y, w, h);
   x += d(w);
   y += d(h);
   x = x1;
   w = 10;
   Edit(B[inx], p2 + "03", "点差警报", "", x, y, w, h);
   
   y += d(h);
   Edit(B[inx], p2 + "04", "放量警报", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "05", "关键点报警", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "06", "穿越比特币", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "07", "", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "08", "8", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "09", "9", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "10", "10", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "11", "11", "", x, y, w, h);
   y += d(h);
   view_clr(24, B24, zs24);
  }

//+------------------------------------------------------------------+
