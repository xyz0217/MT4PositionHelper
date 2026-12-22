//+------------------------------------------------------------------+
//|                                                 震荡突破指标.mq4 |
//|                                                          xyz0217 |
//|                                                   xyz0217@qq.com |
//+------------------------------------------------------------------+
#property copyright "xyz0217"
#property link      "xyz0217@qq.com"
#property version   "1.00"
#property description "Q群中有最新的版本请及时更新 221696452"
#property strict
#property indicator_separate_window
#property indicator_buffers 5
//#property indicator_color1 MediumSeaGreen
//#property indicator_color1 clrLime
//#property indicator_color2 clrRed


extern int MAfast = 4;//快均线
extern int MAslow = 49;//慢均线
extern double trigger = 0.07;//震荡 突破 水平位 分割线
extern int maxbars = 500;//计算最近多少根K线
extern color UPcolor =clrLime;//上升颜色
extern color DNcolor =clrRed;//下降颜色
extern color colorF =MediumVioletRed;//水平位颜色

double bufUP[];
double bufDN[];
double buf1[];
double buf2[];
double buf0[];//获取指标值
int candlewidth=1;
//+------------------------------------------------------------------+
//| Custom indicator initialization function                         |
//+------------------------------------------------------------------+
int OnInit()
  {
   int scale = int(ChartGetInteger(0,CHART_SCALE));
   switch(scale)
     {
      case 0:
         candlewidth =  1;
         break;
      case 1:
         candlewidth =  1;
         break;
      case 2:
         candlewidth =  2;
         break;
      case 3:
         candlewidth =  3;
         break;
      case 4:
         candlewidth =  6;
         break;
      case 5:
         candlewidth = 14;
         break;
     }
/////////////
   SetIndexStyle(0,DRAW_HISTOGRAM,EMPTY,candlewidth,UPcolor);
   SetIndexBuffer(0, bufUP);
   SetIndexStyle(1,DRAW_HISTOGRAM,EMPTY,candlewidth,DNcolor);
   SetIndexBuffer(1, bufDN);
   SetIndexStyle(2, DRAW_LINE,STYLE_DOT,EMPTY,colorF);
   SetIndexBuffer(2, buf1);
   SetIndexStyle(3, DRAW_LINE,STYLE_DOT,EMPTY,colorF);
   SetIndexBuffer(3, buf2);
   SetIndexStyle(4, DRAW_NONE);
   SetIndexBuffer(4, buf0);

   if(maxbars>Bars)
      maxbars=Bars;
   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//| Custom indicator iteration function                              |
//+------------------------------------------------------------------+
int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime &time[],
                const double &open[],
                const double &high[],
                const double &low[],
                const double &close[],
                const long &tick_volume[],
                const long &volume[],
                const int &spread[])
  {
   if(ChartGetInteger(0,CHART_SCALE) != candlewidth)
      OnInit();
////////////////

   double a = 0;
   double b = 0;
   for(int i = 0; i <= maxbars; i++)
     {
      a = 100.0 * (iMA(NULL, 0, MAfast, 0, MODE_LWMA, PRICE_TYPICAL, i) - iMA(NULL, 0, MAslow, 0, MODE_LWMA, PRICE_TYPICAL, i)) * iATR(NULL, 0, MAfast, i) / iMA(NULL, 0, MAslow, 0, MODE_LWMA, PRICE_TYPICAL, i) / iATR(NULL, 0, MAslow, i);
      b = (MathExp(2.0 * a) - 1.0) / (MathExp(2.0 * a) + 1.0);
      if(b>0)
        {
         bufUP[i] = b;
         bufDN[i] = EMPTY_VALUE;
        }
      else
        {
         bufDN[i] = b;
         bufUP[i] = EMPTY_VALUE;
        }
      buf0[i] = b;
      buf1[i] = -trigger;
      buf2[i] = trigger;
     }
   if(buf0[1]==0)
      OnInit();

   return(rates_total);
  }
//+------------------------------------------------------------------+
