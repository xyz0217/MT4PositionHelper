#define zs08 9 //主菜单数量
string tf08[9] = {"M1", "M5", "M15", "M30", "H1", "H4", "D1", "W1", "MN"};
bool b08dk[zs08];
bool b08fx[zs08];
bool b08tx;
bool b08kc;
double d08lot=0.01;
int i08jg = 5; //提醒时间间隔
datetime t08limit;//时间限制
//
#include "08菜单.mqh"
#include "08OCE.mqh"
//新报价
void OnTick08()
  {
   if(!B[8] && !b08kc)
      return;
   v08多空识别();//显示
   if(a08fxzs() > 0)
     {
      if(b08tx)
         otxt(p + "08_djs", TimeToString(t08limit - TimeLocal(), TIME_SECONDS));
      if(v08buy() || v08sell())
        {
         if(b08tx && TimeLocal() > t08limit)
           {
            SendInfo(a08txt()+"周期共振条件成立!");
            t08limit = TimeLocal() + i08jg * 60;
           }
         if(b08kc)
           {
            b08kc = false;
            obg(p + "08_开仓", (b08kc) ? c1 : c0);
            otxt(p + "08_开仓", (b08kc) ? "开仓√" : "开仓×");
            if(v08buy())
               kaichang(true, a08txt() + "共振开多",d08lot);
            if(v08sell())
               kaichang(false, a08txt() + "共振开空",d08lot);
           }
        }
     }
  }
//+------------------------------------------------------------------+
void v08多空识别()
  {
   b08dk[0] = (iClose(NULL, PERIOD_M1, 0) < iOpen(NULL, PERIOD_M1, 0)) ? false : true;
   b08dk[1] = (iClose(NULL, PERIOD_M5, 0) < iOpen(NULL, PERIOD_M5, 0)) ? false : true;
   b08dk[2] = (iClose(NULL, PERIOD_M15, 0) < iOpen(NULL, PERIOD_M15, 0)) ? false : true;
   b08dk[3] = (iClose(NULL, PERIOD_M30, 0) < iOpen(NULL, PERIOD_M30, 0)) ? false : true;
   b08dk[4] = (iClose(NULL, PERIOD_H1, 0) < iOpen(NULL, PERIOD_H1, 0)) ? false : true;
   b08dk[5] = (iClose(NULL, PERIOD_H4, 0) < iOpen(NULL, PERIOD_H4, 0)) ? false : true;
   b08dk[6] = (iClose(NULL, PERIOD_D1, 0) < iOpen(NULL, PERIOD_D1, 0)) ? false : true;
   b08dk[7] = (iClose(NULL, PERIOD_W1, 0) < iOpen(NULL, PERIOD_W1, 0)) ? false : true;
   b08dk[8] = (iClose(NULL, PERIOD_MN1, 0) < iOpen(NULL, PERIOD_MN1, 0)) ? false : true;
   for(int i = 0; i < zs08; i++)
     {
      otxt(p + "08_" + its(i) + "dk", (b08dk[i]) ? "多" : "空");
      obg(p + "08_" + its(i) + "dk", (b08dk[i]) ? clrDarkOrange : clrYellowGreen);
     }
  }
//+------------------------------------------------------------------+
int a08fxzs()
  {
   int zs = 0;
   for(int i = 0; i < zs08; i++)
     {
      if(b08fx[i])
         zs++;
     }
   return(zs);
  }
//+------------------------------------------------------------------+
string a08txt()
  {
   string txt = "";
   for(int i = 0; i < zs08; i++)
     {
      if(b08fx[i])
         txt += tf08[i] + " ";
     }
   return(txt);
  }

//多单成立
bool v08buy()
  {
   bool temp = true;
   int zs = 0;
   for(int i = 0; i < zs08; i++)
     {
      if(b08fx[i] && !b08dk[i])
         temp = false;
     }
   return(temp);
  }
//空单成立
bool v08sell()
  {
   bool temp = true;
   int zs = 0;
   for(int i = 0; i < zs08; i++)
     {
      if(b08fx[i] && b08dk[i])
         temp = false;
     }
   return(temp);
  }
//
