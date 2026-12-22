//趋势方向17
#define zs23 14 //数量
double d23lot[zs23];
int I23[zs23][7];//I23[i][7]0周期,1参数,2关键点序号,3提醒,4间隔,5操作,6范围
int i23选中;//id选中关键点
int i23选范围;
string s23sym[zs23];
datetime a23time[zs23];//临时重复提醒时间限制
//写文件
void fw23(const int fh)
  {
   for(int i = 0; i < zs23; i++)
     {
      FileWrite(fh, s23sym[i]);
      for(int i2 = 0; i2 < 6; i2++)//最后启用不保存
         FileWrite(fh, I23[i][i2]);
      FileWrite(fh, d23lot[i]);
     }
  }
//文件读
void fr23(const int fh)
  {
   for(int i = 0; i < zs23; i++)
     {
      s23sym[i] = (FileReadString(fh));
      for(int i2 = 0; i2 < 6; i2++)
         I23[i][i2] = (int)(FileReadString(fh));
      d23lot[i] = (double)(FileReadString(fh));
     }
  }
#include "23OnTick执行.mqh"
#include "23OCE.mqh"
#include "23菜单.mqh"
#include "23函数.mqh"
//
void OnInit23()
  {
   for(int i = 0; i < zs23; i++)
     {
      if(l(s23sym[i]) < 3)
         s23sym[i] = Symbol();
     }
  }
//
void  OnTimer23()
  {
//if(B[23] && a23time > TimeLocal())
//   otxt(p + "23_时间", TimeToString(a23time - TimeLocal(), TIME_SECONDS));
  }
//+------------------------------------------------------------------+
