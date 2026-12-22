//趋势方向17
#define zs22 14 //数量
bool B22a[zs22];//开关
bool B22b[zs22];//开关
double d22lot = 0.01;
string a22txt[zs22] = {"连续K线上涨", "连续K线降低", "创新高", "创新低", "连续均线上", "连续均线下",
                       "连续上分型降低", "连续下分型抬高", "连续上zz降低", "连续下zz抬高", "连续阴线", "连续阳线", "放量拉伸", "点差异常"
                      };
string a22tip[zs22] = {"连续N根K线低点抬高", "连续N根K线高点降低", "创N根K线新高", "创N根K线新低",
                       "连续N根K线在均线上", "连续N根K线在均线下", "连续N个上分型降低", "连续N个下分型抬高", "连续N个上zz降低", "连续N个下zz抬高",
                       "连续阴线", "连续阳线", "K线长度是前边的N倍\n以相应周期K线阴阳判断多空", "点差异常超过限额\n以相应周期K线阴阳判断多空"
                      };
ENUM_TIMEFRAMES  a22tf[zs22]; //周期
datetime a22time[zs22];
int i22间隔[zs22];//提醒间隔分钟
int i22can[zs22];//参数
int i22max[zs22];//当前最大值
int a22maup = 15; //均线值
int a22madn = 15; //均线值
double a22flb = 2; //放量比
double a22flbmax = 0; //最大
#include "22OnTick执行.mqh"
#include "22OCE.mqh"
#include "22菜单.mqh"
#include "22函数.mqh"
#include "22参数保存.mqh"
////fw42(fh);
void fw22(const int fh)//文件写
  {
   for(int i = 0; i < zs22; i++)
     {
      FileWrite(fh, a22tf[i]);
      FileWrite(fh, i22can[i]);
      FileWrite(fh, B22a[i]);
      FileWrite(fh, i22间隔[i]);
     }
   FileWrite(fh, a22maup);
   FileWrite(fh, a22madn);
   FileWrite(fh,  a22flb);//放量
  }
//fr42(fh);
void fr22(const int fh)//文件读
  {
   for(int i = 0; i < zs22; i++)
     {
      if(FileIsEnding(fh))
         return;
      a22tf[i] = (ENUM_TIMEFRAMES)FileReadString(fh);
      i22can[i] = (int)FileReadString(fh);
      B22a[i] = sb(FileReadString(fh));
      i22间隔[i] = (int)FileReadString(fh);
     }
   a22maup = (int)FileReadString(fh); //均线值
   a22madn = (int)FileReadString(fh);
   a22flb = (double)FileReadString(fh); //放量
   for(int i = 0; i < zs22; i++)
     {
      if(a22tf[i] < 1)
         a22tf[i] = (ENUM_TIMEFRAMES)Period();//
      if(i22can[i] < 2)
         i22can[i] = 2;
      if(i22间隔[i] < 1)
         i22间隔[i] = 1;
     }
   if(a22maup < 3)
      a22maup = 3;
   if(a22madn < 3)
      a22madn = 3;
  }

//+------------------------------------------------------------------+
