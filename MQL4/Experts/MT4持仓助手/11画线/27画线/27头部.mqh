//
#define zs27 16
bool B27[zs27];
#include "27OCE.mqh"
#include "27菜单.mqh"
struct_getzz zz27[10];
int a27dep = 27;
double fibo_op = 0.618;
double fibo_sl = 0.81;
double fibo_tp = 0.236;
void fw27(const int fh)
  {
   FileWrite(fh, B11[4]);
   FileWrite(fh, B11[5]);
   FileWrite(fh, a1103Levels);
   FileWrite(fh, a1103整数);
   FileWrite(fh, a1103指数);
   FileWrite(fh, i11h);
   FileWrite(fh, a27dep);
   FileWrite(fh, fibo_op);
   FileWrite(fh, fibo_sl);
   FileWrite(fh, fibo_tp);
  }
//
void fr27(const int fh)
  {
   B11[4] = sb(FileReadString(fh));
   B11[5] = sb(FileReadString(fh));
   a1103Levels = (int)(FileReadString(fh));
   a1103整数 = (int)(FileReadString(fh));
   a1103指数 = (int)(FileReadString(fh));
   i11h = (int)(FileReadString(fh));
   a27dep = (int)(FileReadString(fh));
   fibo_op = (double)(FileReadString(fh));
   fibo_sl = (double)(FileReadString(fh));
   fibo_tp = (double)(FileReadString(fh));
  }
//
void OnInit27()
  {
   if(!B[27])
      return;
   GetZZsut(zz27, 5, NULL, PERIOD_CURRENT, 12);
  }
//+------------------------------------------------------------------+
void  OnTick27()
  {
  }
//画日内feibo
void viewfeibo()
  {
   if(!B27[15])
     {
      del(p + "D1FiboLevels");
      return;
     }
   datetime t1, t2, L_time, H_time;
   double j1, j2, dh, dl, d6;
   dh = iHigh(NULL, PERIOD_D1, 0);
   dl = iLow(NULL, PERIOD_D1, 0);
   d6 = (dh - dl) * 0.618;
   int timeend = iBarShift(NULL, PERIOD_M1, iTime(NULL, PERIOD_D1, 0));
   L_time = iTime(NULL, PERIOD_M1, iLowest(NULL, PERIOD_M1, MODE_LOW, timeend, 0));
   H_time = iTime(NULL, PERIOD_M1, iHighest(NULL, PERIOD_M1, MODE_HIGH, timeend, 0));
   if(H_time > L_time)//多
     {
      t1 = L_time;
      t2 = H_time;
      j1 = dl;
      j2 = dh;
     }
   else
     {
      t1 = H_time;
      t2 = L_time;
      j1 = dh;
      j2 = dl;
     }
   Fibo(B27[15], p + "D1FiboLevels", t1, j1,  t2, j2);
  }
//+------------------------------------------------------------------+
