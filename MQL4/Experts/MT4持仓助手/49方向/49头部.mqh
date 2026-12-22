#define zs49 9 //主菜单数量
string tf49[9] = {"M1", "M5", "M15", "M30", "H1", "H4", "D1", "W1", "MN"};
bool b49dk[zs49];
bool b49fx[zs49];
bool b49tx;
bool b49kc;
double d49lot=0.01;
int i49jg = 5; //提醒时间间隔
datetime t49limit;//时间限制
//
#include "49菜单.mqh"
#include "49OCE.mqh"
//新报价
void OnTick49()
  {
   if(!B[49] && !b49kc)
      return;
   v49多空识别();//显示
  }
//+------------------------------------------------------------------+
void v49多空识别()
  {
   b49dk[0] = (iClose(NULL, PERIOD_M1, 0) < iOpen(NULL, PERIOD_M1, 0)) ? false : true;
   b49dk[1] = (iClose(NULL, PERIOD_M5, 0) < iOpen(NULL, PERIOD_M5, 0)) ? false : true;
   b49dk[2] = (iClose(NULL, PERIOD_M15, 0) < iOpen(NULL, PERIOD_M15, 0)) ? false : true;
   b49dk[3] = (iClose(NULL, PERIOD_M30, 0) < iOpen(NULL, PERIOD_M30, 0)) ? false : true;
   b49dk[4] = (iClose(NULL, PERIOD_H1, 0) < iOpen(NULL, PERIOD_H1, 0)) ? false : true;
   b49dk[5] = (iClose(NULL, PERIOD_H4, 0) < iOpen(NULL, PERIOD_H4, 0)) ? false : true;
   b49dk[6] = (iClose(NULL, PERIOD_D1, 0) < iOpen(NULL, PERIOD_D1, 0)) ? false : true;
   b49dk[7] = (iClose(NULL, PERIOD_W1, 0) < iOpen(NULL, PERIOD_W1, 0)) ? false : true;
   b49dk[8] = (iClose(NULL, PERIOD_MN1, 0) < iOpen(NULL, PERIOD_MN1, 0)) ? false : true;
   for(int i = 0; i < zs49; i++)
     {
      otxt(p + "49_" + its(i) + "dk", (b49dk[i]) ? "多" : "空");
      obg(p + "49_" + its(i) + "dk", (b49dk[i]) ? clrDarkOrange : clrYellowGreen);
     }
  }
//+------------------------------------------------------------------+

