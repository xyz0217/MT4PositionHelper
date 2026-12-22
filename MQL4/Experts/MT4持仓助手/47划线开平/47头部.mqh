//
bool off47[4];
bool dk47 = true;
bool b47off;//开关
bool b47dxy[4];//大小于
double jia47[4];
double lot47 = 0.01;
#include "47OCE.mqh"
#include "47菜单.mqh"
void OnInit47()
  {
   if(lot47 == 0 || lot47 > 20)
      lot47 = 0.01;
   if(off47[0])
      HLine(off47[0], jia47[0], p + "line15", "平仓线1", "价格穿越当前货币全平仓", lc[15], ls[15], lw[15], false, true);
   if(off47[1])
      HLine(off47[1], jia47[1], p + "line15b", "平仓线2", "价格穿越当前货币全平仓", lc[15], ls[15], lw[15], false, true);
   if(off47[2])
      HLine(off47[2], jia47[2], p + "line16", "开仓线1", "价格穿越开仓", lc[16], ls[16], lw[16], false, true);
   if(off47[3])
      HLine(off47[3], jia47[3], p + "line16b", "开仓线2", "价格穿越开仓", lc[16], ls[16], lw[16], false, true);
  }
//
void fw47(const int fh)
  {
   FileWrite(fh, dk47);
   FileWrite(fh, lot47);
   for(int i = 0; i < 4; i++)
     {
      FileWrite(fh, off47[i]);
      FileWrite(fh, jia47[i]);
     }
  }
//
void fr47(const int fh)
  {
   dk47 = sb(FileReadString(fh));
   lot47 = (double)(FileReadString(fh));
   for(int i = 0; i < 4; i++)
     {
      off47[i] = sb(FileReadString(fh));
      jia47[i] = (int)FileReadString(fh);
     }
  }
//
void OnTick47()
  {
   if(!b47off)//总关
      return;
   int i = 0;
   if(off47[i])
      if((Bid > jia47[i] && b47dxy[i]) || (Bid < jia47[i] && !b47dxy[i]))
        {
         key_Close(true);
         off47[i] = !off47[i];//复位
         obb(p +  "47_00", off47[i]);
        }
   i = 1;
   if(off47[i])
      if((Bid > jia47[i] && b47dxy[i]) || (Bid < jia47[i] && !b47dxy[i]))
        {
         key_Close(true);
         off47[i] = !off47[i];//复位
         obb(p +  "47_01", off47[i]);
        }
   i = 2;
   if(off47[i])
     {
      if((Bid > jia47[i] && b47dxy[i]) || (Bid < jia47[i] && !b47dxy[i]))
        {
         kaichang(dk47, "划线开仓1", lot47);
         off47[i] = !off47[i];//复位
         obb(p +  "47_02", off47[i]);
        }
     }
   i = 3;
   if(off47[i])
     {
      if((Bid > jia47[i] && b47dxy[i]) || (Bid < jia47[i] && !b47dxy[i]))
        {
         kaichang(dk47, "划线开仓2", lot47);
         off47[i] = !off47[i];//复位
         obb(p +  "47_03", off47[i]);
        }
     }
  }
//+------------------------------------------------------------------+
