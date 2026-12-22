/*------------------------------------------------------------------+
 |                                                       Para_B.mq4 |
 |                                                 Copyright ?2010 |
 |                                             basisforex@gmail.com |
 +------------------------------------------------------------------*/
#property copyright "Copyright ?2010, basisforex@gmail.com"
#property link      "basisforex@gmail.com"
// 修改不同周期 箭头 是否显示 xyz0217 2024.07.04
//----
#property indicator_chart_window
#property indicator_buffers 7
#property indicator_color1 White
#property indicator_color2 Yellow
#property indicator_color3 Orange
#property indicator_color4 Red
#property indicator_color5 Brown
#property indicator_color6 Green
#property indicator_color7 Blue
//----
extern double    Step = 0.02;
extern double    Maximum = 0.2;
//----
extern int       MaShift   = 0;
//----
extern bool M1=true;
extern bool M5=true;
extern bool M15=false;//显示M15
extern bool M30=false;
extern bool H1=false;
extern bool H4=false;
extern bool D1=false;
extern int Nbars=2000;
//////
double M1Buffer[];
double M5Buffer[];
double M15Buffer[];
double M30Buffer[];
double H1Buffer[];
double H4Buffer[];
double D1Buffer[];
//+------------------------------------------------------------------+
int init()
  {
   SetIndexShift(0, MaShift);
   SetIndexShift(1, MaShift);
   SetIndexShift(2, MaShift);
   SetIndexShift(3, MaShift);
   SetIndexShift(4, MaShift);
   SetIndexShift(5, MaShift);
   SetIndexShift(6, MaShift);

//----
   SetIndexBuffer(0, M1Buffer);
   SetIndexBuffer(1, M5Buffer);
   SetIndexBuffer(2, M15Buffer);
   SetIndexBuffer(3, M30Buffer);
   SetIndexBuffer(4, H1Buffer);
   SetIndexBuffer(5, H4Buffer);
   SetIndexBuffer(6, D1Buffer);

//----
   SetIndexStyle(0, M1? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(0, 159);
   SetIndexStyle(1, M5? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(1, 159);
   SetIndexStyle(2, M15? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(2, 159);
   SetIndexStyle(3, M30? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(3, 159);
   SetIndexStyle(4, H1? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(4, 159);
   SetIndexStyle(5, H4? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(5, 159);
   SetIndexStyle(6, D1? DRAW_ARROW :DRAW_NONE);
   SetIndexArrow(6, 159);

//----
   SetIndexLabel(0, "M1");
   SetIndexLabel(1, "M5");
   SetIndexLabel(2, "M15");
   SetIndexLabel(3, "M30");
   SetIndexLabel(4, "H1");
   SetIndexLabel(5, "H4");
   SetIndexLabel(6, "D1");

//----
   return(0);
  }
//+------------------------------------------------------------------+
int start()
  {
   if(Period() != 1)
     {
      Comment("Not a right Period!!! It should be M1");
      Print("Not a right Period!!! It should be M1");
      ChartSetSymbolPeriod(0,NULL,1);
      return(0);
     }
   int limit;
   int counted_bars = IndicatorCounted();
   if(counted_bars < 0)
      return(-1);
   if(counted_bars > 0)
      counted_bars--;
   limit = Bars - counted_bars;
   limit= MathMin(limit,Nbars);
   for(int i = 0; i < limit; i++)
     {
      if(M1)
         M1Buffer[i]  = iSAR(NULL, PERIOD_M1, Step, Maximum, i);
      if(M5)
         M5Buffer[i]  = iSAR(NULL, PERIOD_M5, Step, Maximum, i / PERIOD_M5);
      if(M15)
         M15Buffer[i] = iSAR(NULL, PERIOD_M15, Step, Maximum, i / PERIOD_M15);
      if(M30)
         M30Buffer[i] = iSAR(NULL, PERIOD_M30, Step, Maximum, i / PERIOD_M30);
      if(H1)
         H1Buffer[i]  = iSAR(NULL, PERIOD_H1, Step, Maximum, i / PERIOD_H1);
      if(H4)
         H4Buffer[i]  = iSAR(NULL, PERIOD_H4, Step, Maximum, i / PERIOD_H4);
      if(D1)
         D1Buffer[i]  = iSAR(NULL, PERIOD_D1, Step, Maximum, i / PERIOD_D1);

     }
//-----
   return(0);
  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
