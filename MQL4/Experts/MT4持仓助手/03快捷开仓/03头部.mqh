bool keyAll;//一键平仓 当前还是所有
bool b03History[2];
int i03atrN = 12;
bool b03上下 = true;
int i03挂单数量 = 5;
int i03挂单间隔 = 500;
double d03挂单增量 = 0.01;
double d03倍数;
double d03Price;
double d03盈损价 = 0;
string s03viewtxt = "03 快捷开仓";
bool b03多空;
bool b03挂单;
int i03订单类型 = 1; ////1全部挂单 2已开仓单 3普通挂单 0批量挂单
#include "03菜单.mqh"
#include "03OCE.mqh"
//时间函数
void OnTimer3()
  {
   if(!B[3])
      return;
   string SPREADtostr = its((int)SymbolInfoInteger(Symbol(), SYMBOL_SPREAD));//点差
   s03viewtxt = "点差:" + SPREADtostr + "  " + timeRemaining();
   otxt(p + "03_m", s03viewtxt);//收线倒计时
  }
double askxx;
double bidxx;
double ask1;
double bid1;
//新报价
void OnTick03()
  {
   if(!B[3])
      return;
   if(Ask != ask1)
     {
      if(ask1 == 0)//初始值纠错
         ask1 = Ask;
      otxt(p + "03_bidP", DoubleToStr(Bid, Digits()));
      askxx = Ask - ask1;//增量
      ask1 = Ask;
      string  txt =  DoubleToStr(askxx / Point(), 0);
      if(askxx > 0)
        {
         txt = "+" + txt;
         oclr(p + "03_ask", clrGreen);
        }
      if(askxx < 0)
         oclr(p + "03_ask", clrRed);
      otxt(p + "03_ask",  txt);
      ObjectSetInteger(0, p  + "03_ask", OBJPROP_XSIZE, (int)d(StringLen(txt) / 1.8 + 1));
     }
   if(Bid != bid1)
     {
      if(bid1 == 0)
         bid1 = Bid;
      bidxx = Bid - bid1;
      bid1 = Bid;
      string  txt = DoubleToStr(bidxx / Point(), 0);
      if(bidxx > 0)
        {
         txt = "+" + txt;
         oclr(p + "03_bid", clrGreen);
        }
      if(bidxx < 0)
         oclr(p + "03_bid", clrRed);
      otxt(p + "03_bid", txt);
      ObjectSetInteger(0, p  + "03_bid", OBJPROP_XSIZE, (int)d(StringLen(txt) / 1.8 + 1));
     }
  }
//
