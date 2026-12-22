//
#define zs39 10 //数量
string S39[zs39];//商品名
double D39[zs39][6];//0大于值,1提醒,2平仓,3小于值,4提醒,5平仓,
//临时
int i39选中;
int i39间隔 = 1;
datetime a39time;//下次发送时间
#include "39OnTick执行.mqh"
#include "39OCE.mqh"
#include "39菜单.mqh"
#include "39函数.mqh"
//+------------------------------------------------------------------+
void  OnInit39()
  {
   for(int i = 0; i < zs39; i++)
     {
      if(l(S39[i]) < 3)
         S39[i] = Symbol();
     }
  }
//+------------------------------------------------------------------+
void  OnTimer39()
  {
   if(!B[39])
      return;
   if(a39time - TimeLocal() > 0)
      otxt(p + "39_倒计时", TimeToString(a39time - TimeLocal(), TIME_SECONDS));
  }
//+------------------------------------------------------------------+
