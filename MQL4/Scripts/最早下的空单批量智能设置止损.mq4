//+------------------------------------------------------------------+
//|                                               最早下的空单批量智能设置止损.mq4 |
//|                        Copyright 2016, MetaQuotes Software Corp. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2016, MetaQuotes Software Corp."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict
#property show_inputs

extern int a=13;//取最近的多少根K线计算止损最低最高值
extern int b=0;//从第几根k线开始计算，默认当前K线
extern int timeframe=0;//K线的时间周期，默认当前图表时间周期
extern int c=5;//止损间距 以最小的小数点为基础
extern int e=50;//距离现价的最小止损点数
extern int d=20;//在计算结果的基础上上移几个点，可以是负整数
extern double SL=0.0;//或直接输入止损价格
extern int nom=3;//只处理最早下的多少单
int jishu=0;
//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {
   double bid=0,ask=0;
   if(SL==0.0)
     {
      bid=getbuySL(Bid);
      ask=getsellSL(Ask);
     }
   else
     {
      if(SL<Bid)
        {
         bid=SL;
         ask=getsellSL(Ask);
        }
      else
        {
         ask=SL;
         bid=getbuySL(Bid);
        }
     }
// for(int i=OrdersTotal()-1; i>=0;i--)
   for(int i=0;i<OrdersTotal();i++)
     {
      if(jishu>=nom) break;
      if(OrderSelect(i,SELECT_BY_POS,MODE_TRADES)==true)
/*        if(OrderSymbol()==Symbol() && OrderType()==OP_BUY)
           {
            bool a1=OrderModify(OrderTicket(),OrderOpenPrice(),bid,OrderTakeProfit(),0);
            bid-=c*Point;
           }*/
         if(OrderSymbol()==Symbol() && OrderType()==OP_SELL)
           {
            bool a1=OrderModify(OrderTicket(),OrderOpenPrice(),ask,OrderTakeProfit(),0);
            ask+=c*Point;jishu+=1;
           }
     }
   PlaySound("ok.wav");
  }
//+------------------------------------------------------------------+
double getbuySL(double price)
  {
   double ATRSL;
   double LowSL;
   ATRSL=price-(e+d)*Point;
   LowSL=Low[iLowest(NULL,timeframe,MODE_LOW,a,b)];
   if((ATRSL<LowSL) && (ATRSL<=price)) {return(ATRSL);}
   else if((ATRSL>LowSL) &&(LowSL<=price)) {return(LowSL-(Ask-Bid)-d*Point);}
   else if((price<ATRSL) && (price<LowSL)) {return(price-e*10*Point);}
   return(price-300*Point);
  }
//+------------------------------------------------------------------+
double getsellSL(double price)
  {
   double ATRSL;
   double HighSL;
   ATRSL=price+(e+d)*Point;
   HighSL=High[iHighest(NULL,timeframe,MODE_HIGH,a,b)];
   if((ATRSL>HighSL) && (ATRSL>=price)) {return(ATRSL);}
   else if((ATRSL<HighSL) && (HighSL>=price)) {return(HighSL+(Ask-Bid)+d*Point);}
   else if((price>ATRSL) && (price>HighSL)) {return(price+e*10*Point);}
   return(price+300*Point);
  }
//+------------------------------------------------------------------+ 
