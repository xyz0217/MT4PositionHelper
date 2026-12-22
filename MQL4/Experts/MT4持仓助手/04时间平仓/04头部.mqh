//
bool b04阴阳;
bool b04启用收线平仓;
ENUM_TIMEFRAMES i04收线周期;
string s04收线周期;
datetime d04收线时间;
string s04状态1;
datetime a04平仓时间;
bool b04启用时间平仓;
#include "04OCE.mqh"
#include "04菜单.mqh"
//+------------------------------------------------------------------+
void OnTimer04()
  {
   if(b04启用时间平仓 && TimeLocal() > a04平仓时间)
      qingchang();
   if(!B[4])
      return;
   string p2 = p  + "04_";//
   otxt(p2 + "平仓倒计时", TimeToString(a04平仓时间 -TimeLocal(), TIME_SECONDS));
   otxt(p2 + "收线倒计时", TimeToString(d04收线时间 -TimeCurrent(), TIME_SECONDS));
   s04状态1 = s04收线周期;
   if(b04阴阳)
      s04状态1 += ">>收阴线平仓";
   else
      s04状态1 += ">>收阳线平仓";
   otxt(p2 + "状态栏1", s04状态1);
  }
//+------------------------------------------------------------------+
void OnInit04()
  {
   if(a04平仓时间 == 0)
      a04平仓时间 = TimeLocal() + PERIOD_D1;
   if(d04收线时间 == 0)
      d04收线时间 = iTime(NULL, 0, 0) + (int)Period() * 60;//??
  }
//+------------------------------------------------------------------+
void  OnTick04()
  {
   if(b04启用收线平仓)
      if(TimeCurrent() > d04收线时间)
        {
         if(!b04阴阳 && iClose(NULL, i04收线周期, 1) > iOpen(NULL, i04收线周期, 1))
            key_Close();
         if(b04阴阳 && iClose(NULL, i04收线周期, 1) < iOpen(NULL, i04收线周期, 1))
            key_Close();
        }
  }
//+------------------------------------------------------------------+
