//+--------------------------------------------------------------------------+
//|                                                AllMACD Adaptive_v2.1.mq4 |
//|                                        Copyright © 2013, TrendLaboratory |
//|                    http://finance.groups.yahoo.com/group/TrendLaboratory |
//|                                           E-mail: igorad2003@yahoo.co.uk |
//+--------------------------------------------------------------------------+
//**************************************************************************//
//**************************************************************************//
// List of MAs:
enum calcMA {
/* MA_Method= 0*/   SMA,      //SMA     - Simple Moving Average
/* MA_Method= 1*/   EMA,      //EMA     - Exponential Moving Average
/* MA_Method= 2*/   Wilder,   //WEMA - Wilder Exponential Moving Average
/* MA_Method= 3*/   LWMA,     //LWMA  - Linear Weighted Moving Average 
/* MA_Method= 4*/   SineW,    //SWMA - Sine Weighted Moving Average
/* MA_Method= 5*/   TriMA,    //TMA     - Triangular Moving Average
/* MA_Method= 6*/   LSMA,     //LSMA   - Least Square Moving Average [or EPMA, Linear Regression Line]
/* MA_Method= 7*/   SMMA,     //SMMA  - Smoothed Moving Average
/* MA_Method= 8*/   HMA,      //HMA     - Hull Moving Average by Alan Hull
/* MA_Method= 9*/   ZeroLE,   //ZLEMA - Zero-Lag Exponential Moving Average
/* MA_Method=10*/   DEMA,     //DEMA   - Double Exponential Moving Average by Patrick Mulloy
/* MA_Method=11*/   T3bs,     //T3org    - T3 by T.Tillson [original version]
/* MA_Method=12*/   ITrend,   //ITrnd     - Instantaneous Trendline by J.Ehlers
/* MA_Method=13*/   Median,   //MDMA   - Median Moving Average
/* MA_Method=14*/   GeoMean,  //GMean  - Geometric Mean
/* MA_Method=15*/   REMA,     //REMA   - Regularized EMA by Chris Satchwell
/* MA_Method=16*/   ILRS,     //ILRS     - Integral of Linear Regression Slope 
/* MA_Method=17*/   IEd2,     //IE/2      - Combination of LSMA and ILRS 
/* MA_Method=18*/   TriGen,   //TMAgn  - Triangular Moving Average generalized by J.Ehlers
/* MA_Method=19*/   VWMA,     //VWMA  - Volume Weighted Moving Average 
/* MA_Method=20*/   JSmooth,  //JSmoo   - Smoothing by Mark Jurik
/* MA_Method=21*/   SMAeq,    //SMAeq   - Simplified SMA
/* MA_Method=22*/   ALMA,     //ALMA    - Arnaud Legoux Moving Average
/* MA_Method=23*/   TEMA,     //TEMA    - Triple Exponential Moving Average by Patrick Mulloy
/* MA_Method=24*/   T3cr,     //T3cor     - T3 by T.Tillson [correct version]
/* MA_Method=25*/   Laguer    //Lagrr      - Laguerre filter by J.Ehlers
};
//**************************************************************************//
//**************************************************************************//
// List of Prices:
// Price    = 0 - Close  
// Price    = 1 - Open  
// Price    = 2 - High  
// Price    = 3 - Low  
// Price    = 4 - Median Price   = (High+Low)/2  
// Price    = 5 - Typical Price  = (High+Low+Close)/3  
// Price    = 6 - Weighted Close = (High+Low+Close*2)/4
//**************************************************************************//
//**************************************************************************//
#property copyright ""
#property link      ""
//---
#property indicator_chart_window  //separate_window       
#property indicator_buffers 9
//---
#property indicator_color1  clrRed
#property indicator_color2  clrFireBrick  //Maroon
#property indicator_color3  clrLimeGreen
#property indicator_color4  clrGreen
#property indicator_color5  clrIndigo
//---
#property indicator_color6  clrDarkOliveGreen  //DimGray
#property indicator_color7  clrYellow
#property indicator_color8  clrWhite
#property indicator_color9  clrDarkOliveGreen  //DimGray
//---
#property indicator_width1  5
#property indicator_width2  3
#property indicator_width3  5
#property indicator_width4  3
#property indicator_width5  0
#property indicator_width6  0
#property indicator_width7  0
#property indicator_width8  0
#property indicator_width9  0
//---
#property indicator_style5  STYLE_DOT 
#property indicator_style7  STYLE_DOT 
#property indicator_style8  STYLE_DASH  
//---
//#property indicator_level1 0
//#property indicator_level2 -100
//#property indicator_level3 100
//#property indicator_levelcolor clrDarkSlateBlue  //DarkSlateGray  //DimGray
//#property indicator_levelstyle STYLE_DOT
//**************************************************************************//
//***                 Custom indicator input parameters                    *** 
//**************************************************************************//

extern int                  History  =  2000;  //1234;   
extern ENUM_TIMEFRAMES    TimeFrame  =  PERIOD_CURRENT;   //TimeFrame in min

extern int               ZeroPeriod  =  15;   //ZeroMA Period  
extern calcMA              ZeroMode  =  SineW;   //ZeroMA Mode
extern ENUM_APPLIED_PRICE ZeroPrice  =  PRICE_CLOSE;   //ZeroMA Price (0...6)
//extern double           PlaceZERO  =  7.5;              // Положение Центрального Уровня = чем меньше, тем MACD ближе к "середине графика"...  положение обновляется автоматически! под ТФ и масштаб графика...
extern double          MACDCompress  =  1.0;             // Сжать гисто и линии MACD [для корректного изображения на графике... что б меньше места занимал]
extern bool         ChartAboveIndik  =  true;

extern int               FastPeriod  =  15;   //Fast Period  
extern calcMA              FastMode  =  T3cr;  //HMA;   //Fast MA Mode
extern ENUM_APPLIED_PRICE FastPrice  =  PRICE_CLOSE;   //Fast Price (0...6)

extern int               SlowPeriod  =  45;   //Fast Period  
extern calcMA              SlowMode  =  T3cr;  //HMA;   //Slow MA Mode
extern ENUM_APPLIED_PRICE SlowPrice  =  PRICE_CLOSE;   //Slow Price (0...6)

extern int               SigPeriod1  =  9;   //Signal Period (<2 - off)  
extern calcMA              SigMode1  =  VWMA;   //Signal MA Mode

extern int               SigPeriod2  =  21;   //Signal Period (<2 - off)  
extern calcMA              SigMode2  =  LWMA;   //Signal MA Mode

extern bool                OsMAmode  =  false;   //0-off, 1-on   
extern bool                 PPOmode  =  false;   //0-off, 1-on  

extern bool             UseAdaptive  =  false;   //0-off, 1-on  
extern double           FastCPRatio  =  0.5;   //Fast Cycle Period Ratio (eg. 0.5)
extern double           SlowCPRatio  =  1.0;   //Slow Cycle Period Ratio (eg. 0.5)
extern ENUM_APPLIED_PRICE   CPPrice  =  PRICE_MEDIAN;   //Cycle Period Price 
extern double                 Alpha  =  0.07;   //Cycle Smoothing Factor (eg. 0.07)
extern int             MedianPeriod  =  5;   //Period of Moving Median
extern int                 DCsmooth  =  5;   //Period of Dominant Cycle Smoothing

//**************************************************************************//
//***                     Custom indicator buffers                         ***
//**************************************************************************//
#define CallMTF(BUFF,idx)  iCustom(NULL,TimeFrame,IndikName,History,PERIOD_CURRENT, ZeroPeriod,ZeroMode,ZeroPrice,MACDCompress,ChartAboveIndik, FastPeriod,FastMode,FastPrice, SlowPeriod,SlowMode,SlowPrice, SigPeriod1,SigMode1, SigPeriod2,SigMode2, OsMAmode,PPOmode, UseAdaptive,FastCPRatio,SlowCPRatio,CPPrice,Alpha,MedianPeriod,DCsmooth, BUFF, idx)
//------
double DnBuffer1[], DnBuffer2[];
double UpBuffer1[], UpBuffer2[], ZERO[];
//---
double Diff[], SIGMA1[], SIGMA2[];                     
double Osc[], trend[];
//---
double   tmp[][5][4], ma[5][5];
int      drawBegin, fastSize, slowSize, zeroSize, signalSize1, signalSize2;
datetime prevTime[5];
string   IndikName, fastName, slowName, zeroName, signName1, signName2, Adapt;
//**************************************************************************//
//***               Custom indicator initialization function               ***
//**************************************************************************//
int init()
{
   TimeFrame = fmax(TimeFrame,_Period);   //TFK = TimeFrame/_Period;
   //---
   ZeroPeriod = fmax(ZeroPeriod,1);
   FastPeriod = fmax(FastPeriod,1);
   SlowPeriod = fmax(SlowPeriod,1);
   if (FastPeriod==SlowPeriod) SlowPeriod += 1; 
   MACDCompress = fmax(MACDCompress,0.1);
//------    
//------    
   IndicatorBuffers(10);   IndicatorDigits(Digits);   if (Digits==3 || Digits==5) IndicatorDigits(Digits-1);
   //---
   SetIndexBuffer(0,DnBuffer1);   SetIndexStyle(0,DRAW_HISTOGRAM);
   SetIndexBuffer(1,DnBuffer2);   SetIndexStyle(1,DRAW_HISTOGRAM);
   SetIndexBuffer(2,UpBuffer1);   SetIndexStyle(2,DRAW_HISTOGRAM);
   SetIndexBuffer(3,UpBuffer2);   SetIndexStyle(3,DRAW_HISTOGRAM);
   SetIndexBuffer(4,ZERO);        SetIndexStyle(4,DRAW_LINE);
   //---
   SetIndexBuffer(5,Diff);     SetIndexStyle(5,DRAW_LINE);
   SetIndexBuffer(6,SIGMA1);   SetIndexStyle(6,DRAW_LINE); 
   SetIndexBuffer(7,SIGMA2);   SetIndexStyle(7,DRAW_LINE); 
   SetIndexBuffer(8,Osc);      SetIndexStyle(8,DRAW_LINE);
   //---
   SetIndexBuffer(9,trend);    SetIndexStyle(9,DRAW_NONE);

//------    
   fastName  = averageName(FastMode,fastSize);
   slowName  = averageName(SlowMode,slowSize);
   zeroName  = averageName(ZeroMode,zeroSize);
   signName1 = averageName(SigMode1,signalSize1);
   signName2 = averageName(SigMode2,signalSize2);
   //---
   Adapt = " ["+(string)ZeroPeriod+">"+(string)FastPeriod+"-"+(string)SlowPeriod+">"+(string)SigPeriod1+">"+(string)SigPeriod2+"]";
   if (UseAdaptive) Adapt = " Adaptive ["+DoubleToStr(FastCPRatio,1)+"*"+DoubleToStr(SlowCPRatio,1)+"*"+DoubleToStr(Alpha,1)+">"+(string)MedianPeriod+">"+(string)DCsmooth+"]";
   
   IndikName = WindowExpertName();
   
   IndicatorShortName(stringMTF(TimeFrame)+": MACD " +zeroName+">"+fastName+"-"+slowName +Adapt); 
   ///+FastPrice+","+DoubleToStr(FastCPRatio,2)+","+FastMode+","+SlowPrice+","+DoubleToStr(SlowCPRatio,2)+","+SlowMode+","+SigPeriod1+","+SigMode1+")");
   
   SetIndexLabel(0,"DnTrend Increasing");
   SetIndexLabel(1,"DnTrend Decreasing");
   SetIndexLabel(2,"UpTrend Increasing");
   SetIndexLabel(3,"UpTrend Decreasing");
   SetIndexLabel(4,"ZERO "+zeroName+" ["+(string)ZeroPeriod+"]");
   SetIndexLabel(5,fastName+"*"+(string)FastPeriod+" - "+slowName+"*"+(string)SlowPeriod);   
   SetIndexLabel(6,"1 Signal "+signName1+" ["+(string)SigPeriod1+"]");
   SetIndexLabel(7,"2 Signal "+signName2+" ["+(string)SigPeriod2+"]");
   SetIndexLabel(8,Adapt);  //"All MACD Oscillator"

//------    
   drawBegin = Bars - iBars(NULL,TimeFrame)*TimeFrame/_Period + ZeroPeriod + FastPeriod + SlowPeriod + MedianPeriod + DCsmooth + SigPeriod1 + SigPeriod2;
   
   //SetIndexDrawBegin(0,drawBegin);
   //SetIndexDrawBegin(1,drawBegin);
   //SetIndexDrawBegin(2,drawBegin);
   //SetIndexDrawBegin(3,drawBegin);
   //SetIndexDrawBegin(4,drawBegin);
   //SetIndexDrawBegin(5,drawBegin);
   //SetIndexDrawBegin(6,drawBegin);

//------    
   ArrayResize(tmp,MathMax(MathMax(fastSize,slowSize),MathMax(zeroSize,fmax(signalSize1,signalSize2))));
   
//------    
   if (ChartAboveIndik) ChartSetInteger(0,CHART_FOREGROUND,0,true);  else ChartSetInteger(0,CHART_FOREGROUND,0,false);  Sleep(255);  ChartRedraw();      
//------
//------
return(0);
}
//**************************************************************************//
//***              Custom indicator deinitialization function              ***
//**************************************************************************//
///void OnDeinit(const int reason)  { ObjectsDeleteAll(0,PREF,-1,-1); }     
int deinit()  { Comment("");  return(0); }
//**************************************************************************//
//***                 Custom indicator iteration function                  ***
//**************************************************************************//
int start()
{
   int i, CountedBars=IndicatorCounted();   
   if (CountedBars<0) return(-1);       //Стандарт+Tankk-Вариант!!!
   if (CountedBars>0) CountedBars--;
   int limit=fmin(Bars-CountedBars,Bars-2);  //+MAX*10*TFK
   if (History>drawBegin) limit=fmin(History,Bars-2);   //limit+=MAX;   Comment(limit);
   //---
   for (i=0; i<10; i++) { 
        //SetIndexEmptyValue(i,0.0);                       //--- значение 0 отображаться не будет 
        if (History>drawBegin)  SetIndexDrawBegin(i,Bars-History); //--- пропуск отрисовки первых баров
        if (History<=drawBegin) SetIndexDrawBegin(i,drawBegin*1); }  //--- пропуск отрисовки первых баров           
   
   
      for (int x=limit; x>=0; x--) 
      {
      UpBuffer1[x] = EMPTY_VALUE;
      UpBuffer2[x] = EMPTY_VALUE;
      DnBuffer1[x] = EMPTY_VALUE;
      DnBuffer2[x] = EMPTY_VALUE;
      ZERO     [x] = EMPTY_VALUE;
      SIGMA1   [x] = EMPTY_VALUE;
      SIGMA2   [x] = EMPTY_VALUE;
      Diff     [x] = EMPTY_VALUE;
      Osc      [x] = EMPTY_VALUE;
      }
//------
//------

   if (TimeFrame != _Period)
   {
    limit = (int)fmax(limit,fmin(Bars-2,CallMTF(10,0)*TimeFrame/_Period));   ///limit = MathMax(limit,TimeFrame/_Period);   
	  //---
   for (i=limit; i>=0; i--) 
   {	
    int y = iBarShift(NULL,TimeFrame,Time[i]);
	   //---
	   DnBuffer1[i] = CallMTF(0,y);
    DnBuffer2[i] = CallMTF(1,y);
	   UpBuffer1[i] = CallMTF(2,y);
    UpBuffer2[i] = CallMTF(3,y);
    ZERO[i]      = CallMTF(4,y);   //SetIndexLabel(4,"ZERO  =  "+DoubleToStr(ZERO[i],Digits));
    Diff[i]      = CallMTF(5,y);
	   SIGMA1[i]    = CallMTF(6,y);
	   SIGMA2[i]    = CallMTF(7,y);
	   Osc[i]       = CallMTF(8,y);
   }	
	  //---
	  return(0);
   }
//------
//------

   else _AdaptMACD(limit);
//------
//------
return(0);
}
//**************************************************************************//
//**************************************************************************//
//**************************************************************************//
void _AdaptMACD(int limit)
{      
   for (int i=limit+drawBegin; i>=0; i--) 
   {
   double CyclePeriod = cyclePeriod(CPPrice,Alpha,MedianPeriod,DCsmooth,i); 
   int   fastLength   = (UseAdaptive) ? MathFloor(CyclePeriod*FastCPRatio) : FastPeriod;
   int   slowLength   = (UseAdaptive) ? MathFloor(CyclePeriod*SlowCPRatio) : SlowPeriod;
   
   double fastMA = allAverages(0,FastPrice,fastLength,FastMode,fastSize,i); 
   double slowMA = allAverages(1,SlowPrice,slowLength,SlowMode,slowSize,i); 
   
   ZERO[i] = allAverages(2,ZeroPrice,ZeroPeriod,ZeroMode,zeroSize,i);    //WindowPriceMin()+(WindowPriceMax()-WindowPriceMin()) /PlaceZERO;   ///WindowPriceMin()+PlaceZERO : 0;    //iMA(NULL,0,EMA_Period,0,EMA_Method,EMA_Price,i); 
   //SetIndexLabel(4,"ZERO  =  "+DoubleToStr(ZERO[i],Digits));

   if (!PPOmode) Diff[i] = ZERO[i] + (fastMA - slowMA) /MACDCompress;   else if (slowMA>0) Diff[i] = ZERO[i] + (100*(fastMA - slowMA)/slowMA) /MACDCompress; 
   
      if (SigPeriod1 > 0) 
      {
      if (SigPeriod1 >  1) SIGMA1[i] = allAveragesOnArray(3,Diff,SigPeriod1,SigMode1,signalSize1,i);
      if (SigPeriod1 == 1) SIGMA1[i] = Diff[i+1];
      }
   
      if (SigPeriod2 > 0) 
      {
      if (SigPeriod2 >  1) SIGMA2[i] = allAveragesOnArray(4,Diff,SigPeriod2,SigMode2,signalSize2,i);
      if (SigPeriod2 == 1) SIGMA2[i] = Diff[i+1];
      }
   
   if (OsMAmode) Osc[i] = ZERO[i] + (Diff[i] - SIGMA1[i]) *2;   else Osc[i] = EMPTY_VALUE;
   
   UpBuffer1[i] = EMPTY_VALUE;
   UpBuffer2[i] = EMPTY_VALUE;
   DnBuffer1[i] = EMPTY_VALUE;
   DnBuffer2[i] = EMPTY_VALUE;
   
   trend[i] = trend[i+1];
   
   double curSlot = (OsMAmode) ? Osc[i] : Diff[i];
   double preSlot = (OsMAmode) ? Osc[i+1] : Diff[i+1];
   
      //if (!OsMAmode)
      //{    
      if (curSlot > preSlot) trend[i] =  1;
      if (curSlot < preSlot) trend[i] = -1;
   
         if (curSlot > ZERO[i]) {
            if (trend[i] > 0) { UpBuffer1[i] = curSlot;  UpBuffer2[i] = ZERO[i]; }
            if (trend[i] < 0) { UpBuffer2[i] = curSlot;  UpBuffer1[i] = ZERO[i]; } }
         if (curSlot < ZERO[i]) {
            if (trend[i] > 0) { DnBuffer1[i] = curSlot;  DnBuffer2[i] = ZERO[i]; }
            if (trend[i] < 0) { DnBuffer2[i] = curSlot;  DnBuffer1[i] = ZERO[i]; } }
      //}
////      if (OsMAmode)
////      {
////      if (Osc[i] > Osc[i+1]) trend[i] =  1;
////      if (Osc[i] < Osc[i+1]) trend[i] = -1;
////   
////         if (Osc[i] > 0)
////            if (trend[i] > 0) UpBuffer1[i] = Osc[i];
////            else  UpBuffer2[i] = Osc[i];
////         else               
////            if (trend[i] > 0) DnBuffer2[i] = Osc[i];
////            else  DnBuffer1[i] = Osc[i];
////      }     
   }
}
//**************************************************************************//
//**************************************************************************//
//**************************************************************************//
double   DeltaPhase[], aPrice[4], smooth[3], cycle[7], Q1[2], I1[2], iPeriod[2], cPeriod[4];
datetime prevcptime;
//------
double cyclePeriod(int price, double alpha, int median, int dcsmooth, int bar)
{      
   if (ArraySize(DeltaPhase) != Bars) 
   {
   ArraySetAsSeries(DeltaPhase,false); 
   ArrayResize(DeltaPhase,Bars); 
   ArraySetAsSeries(DeltaPhase,true); 
   }   
      if (prevcptime != Time[bar])
      {
         for (int i=6;i>=1;i--) 
         {
         cycle[i] = cycle[i-1];
            if (i < 4)
            {
            aPrice[i]  = aPrice[i-1];
            cPeriod[i] = cPeriod[i-1]; 
            }
         if (i < 3) smooth[i] = smooth[i-1];
         }
      I1[1] = I1[0];
      Q1[1] = Q1[0];
      iPeriod[1] = iPeriod[0];
      
      prevcptime = Time[bar];
      }   

   aPrice[0] = iMA(NULL,0,1,0,0,price,bar);   
         
   if (bar < Bars - 3) smooth[0] = (aPrice[0] + 2*aPrice[1] + 2*aPrice[2] + aPrice[3])/6; 
	cycle[0] = (1 - 0.5*alpha)*(1 - 0.5*alpha)*(smooth[0] - 2*smooth[1] + smooth[2]) + 2*(1-alpha)*cycle[1] - (1-alpha)*(1-alpha)*cycle[2];
	if (bar > Bars - 7) cycle[0] = (aPrice[0] - 2*aPrice[1] + aPrice[2])/4;  
	  
	   
   Q1[0] = (0.0962*cycle[0] + 0.5769*cycle[2] - 0.5769*cycle[4] - 0.0962*cycle[6])*(0.5+0.08*iPeriod[1]);
   I1[0] = cycle[3];  
	
   if (Q1[0] != 0 && Q1[1] != 0) DeltaPhase[bar] = (I1[0]/Q1[0] - I1[1]/Q1[1])/(1 + I1[0]*I1[1]/(Q1[0]*Q1[1]));		
   if (DeltaPhase[bar] < 0.1) DeltaPhase[bar] = 0.1;  
   if (DeltaPhase[bar] > 1.1) DeltaPhase[bar] = 1.1;
   double MedianDelta = MedianOnArray(DeltaPhase,median,bar);

   if (MedianDelta == 0) double DC = 15; else DC = 6.28318/MedianDelta + 0.5;
	
   iPeriod[0] = 0.33*DC + (1 - 2.0/(dcsmooth + 1))*iPeriod[1];
   cPeriod[0] = 0.15*iPeriod[0] + 0.85*cPeriod[1];
   
   if (cPeriod[3] == 0) return(0);   
     
   return(cPeriod[0]);
}   
//**************************************************************************//
//**************************************************************************//
//**************************************************************************//
string averageName(int mode, int& arraysize)
{   
   string ma_name = "";
   
   switch(mode)
   {
   case 1 : ma_name="EMA"     ; break;
   case 2 : ma_name="WEMA"    ; break;
   case 3 : ma_name="LWMA"    ; break;
   case 4 : ma_name="SWMA"    ; break;
   case 5 : ma_name="TMA"     ; break;
   case 6 : ma_name="LSMA"    ; break;
   case 7 : ma_name="SMMA"    ; break;
   case 8 : ma_name="HMA"     ; break;
   case 9 : ma_name="ZLEMA"   ; break;
   case 10: ma_name="DEMA"    ; arraysize = 2; break;
   case 11: ma_name="T3org"   ; arraysize = 6; break;
   case 12: ma_name="ITrnd"   ; break;
   case 13: ma_name="MDMA"    ; break;
   case 14: ma_name="GMean"   ; break;
   case 15: ma_name="REMA"    ; break;
   case 16: ma_name="ILRS"    ; break;
   case 17: ma_name="IE/2"    ; break;
   case 18: ma_name="TMAgn"   ; break;
   case 19: ma_name="VWMA"    ; break;
   case 20: ma_name="JSmoo"   ; arraysize = 5; break;
   case 21: ma_name="SMAeq"   ; break;
   case 22: ma_name="ALMA"    ; break;
   case 23: ma_name="TEMA"    ; arraysize = 4; break;
   case 24: ma_name="T3cor"   ; arraysize = 6; break;
   case 25: ma_name="Lagrr"   ; arraysize = 4; break;
   default: ma_name="SMA";
   }
   
   return(ma_name);
   
}
//**************************************************************************//
//**************************************************************************//
//**************************************************************************//
double allAverages(int index, int price, int period, int mode, int arraysize, int bar)
{
   double MA[5];  
        
    if (prevTime[index] != Time[bar])
     {
      ma[index][4] = ma[index][3]; 
      ma[index][3] = ma[index][2]; 
      ma[index][2] = ma[index][1]; 
      ma[index][1] = ma[index][0]; 
      
      for (int i=0; i<arraysize; i++) tmp[i][index][1] = tmp[i][index][0];
      
      prevTime[index] = Time[bar]; 
     }
   
   for (i=0; i<5; i++) MA[i] = ma[index][i];   
   
   switch(mode)
   {
   case 1 : ma[index][0] = EMA(price,ma[index][1],period,bar); break;
   case 2 : ma[index][0] = Wilder(price,ma[index][1],period,bar); break;  
   case 3 : ma[index][0] = LWMA(price,period,bar); break;
   case 4 : ma[index][0] = SineWMA(price,period,bar); break;
   case 5 : ma[index][0] = TriMA(price,period,bar); break;
   case 6 : ma[index][0] = LSMA(price,period,bar); break;
   case 7 : ma[index][0] = SMMA(price,ma[index][1],period,bar); break;
   case 8 : ma[index][0] = HMA(price,period,bar); break;
   case 9 : ma[index][0] = ZeroLagEMA(price,ma[index][1],period,bar); break;
   case 10: ma[index][0] = DEMA(index,0,price,period,1,bar); break;
   case 11: ma[index][0] = T3_basic(index,0,price,period,0.7,bar); break;
   case 12: ma[index][0] = ITrend(price,MA,period,bar); break;
   case 13: ma[index][0] = Median(price,period,bar); break;
   case 14: ma[index][0] = GeoMean(price,period,bar); break;
   case 15: ma[index][0] = REMA(price,MA,period,0.5,bar); break;
   case 16: ma[index][0] = ILRS(price,period,bar); break;
   case 17: ma[index][0] = IE2(price,period,bar); break;
   case 18: ma[index][0] = TriMA_gen(price,period,bar); break;
   case 19: ma[index][0] = VWMA(price,period,bar); break;
   case 20: ma[index][0] = JSmooth(index,0,price,period,1,bar); break;
   case 21: ma[index][0] = SMA_eq(price,MA,period,bar); break;
   case 22: ma[index][0] = ALMA(price,period,0.85,8,bar); break;
   case 23: ma[index][0] = TEMA(index,price,period,1,bar); break;
   case 24: ma[index][0] = T3(index,0,price,period,0.7,bar); break;
   case 25: ma[index][0] = Laguerre(index,price,period,4,bar); break;
   default: ma[index][0] = SMA(price,period,bar); break;
   }
   
   return(ma[index][0]);
}
//**************************************************************************//
//**************************************************************************//
//**************************************************************************//
double allAveragesOnArray(int index, double& price[], int period, int mode, int arraysize, int bar)
{
   double MA[5];  
        
    if (prevTime[index] != Time[bar])
     {
      ma[index][4] = ma[index][3]; 
      ma[index][3] = ma[index][2]; 
      ma[index][2] = ma[index][1]; 
      ma[index][1] = ma[index][0]; 

      for (int i=0; i<arraysize; i++) tmp[i][index][1] = tmp[i][index][0];
      
      prevTime[index] = Time[bar]; 
     }
   
   for (i=0; i<5; i++) MA[i] = ma[index][i];   
   
   switch(mode)
   {
   case 1 : ma[index][0] = EMAOnArray(price[bar],ma[index][1],period,bar); break;
   case 2 : ma[index][0] = WilderOnArray(price[bar],ma[index][1],period,bar); break;  
   case 3 : ma[index][0] = LWMAOnArray(price,period,bar); break;
   case 4 : ma[index][0] = SineWMAOnArray(price,period,bar); break;
   case 5 : ma[index][0] = TriMAOnArray(price,period,bar); break;
   case 6 : ma[index][0] = LSMAOnArray(price,period,bar); break;
   case 7 : ma[index][0] = SMMAOnArray(price,ma[index][1],period,bar); break;
   case 8 : ma[index][0] = HMAOnArray(price,period,bar); break;
   case 9 : ma[index][0] = ZeroLagEMAOnArray(price,ma[index][1],period,bar); break;
   case 10: ma[index][0] = DEMAOnArray(index,0,price[bar],period,1,bar); break;
   case 11: ma[index][0] = T3_basicOnArray(index,0,price[bar],period,0.7,bar); break;
   case 12: ma[index][0] = ITrendOnArray(price,MA,period,bar); break;
   case 13: ma[index][0] = MedianOnArray(price,period,bar); break;
   case 14: ma[index][0] = GeoMeanOnArray(price,period,bar); break;
   case 15: ma[index][0] = REMAOnArray(price[bar],MA,period,0.5,bar); break;
   case 16: ma[index][0] = ILRSOnArray(price,period,bar); break;
   case 17: ma[index][0] = IE2OnArray(price,period,bar); break;
   case 18: ma[index][0] = TriMA_genOnArray(price,period,bar); break;
   case 19: ma[index][0] = VWMAOnArray(price,period,bar); break;
   case 20: ma[index][0] = JSmoothOnArray(index,0,price[bar],period,1,bar); break;
   case 21: ma[index][0] = SMA_eqOnArray(price,MA,period,bar); break;
   case 22: ma[index][0] = ALMAOnArray(price,period,0.85,8,bar); break;
   case 23: ma[index][0] = TEMAOnArray(index,price[bar],period,1,bar); break;
   case 24: ma[index][0] = T3OnArray(index,0,price[bar],period,0.7,bar); break;
   case 25: ma[index][0] = LaguerreOnArray(index,price[bar],period,4,bar); break;
   default: ma[index][0] = SMAOnArray(price,period,bar); break;
   }
   
   return(ma[index][0]);
}
//**************************************************************************//
//**************************************************************************//
//**************************************************************************//
// MA_Method=0: SMA - Simple Moving Average
double SMA(int price, int per, int bar)
{
   double Sum = 0;
   for (int i=0; i<per; i++) Sum += iMA(NULL,0,1,0,0,price,bar+i);
   
   return(Sum/per);
}
//**************************************************************************//
//**************************************************************************//
double SMAOnArray(double& array[], int per, int bar)
{
   double Sum = 0;
   for (int i=0; i<per; i++) Sum += array[bar+i];
   
   return(Sum/per);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=1: EMA - Exponential Moving Average
double EMA(int price, double prev, int per, int bar)
{
   if (bar >= Bars-2) double ema = iMA(NULL,0,1,0,0,price,bar);
   else 
   ema = prev + 2.0/(1+per)*(iMA(NULL,0,1,0,0,price,bar) - prev); 
   
   return(ema);
}
//**************************************************************************//
//**************************************************************************//
double EMAOnArray(double price, double prev, int per, int bar)
{
   if (bar >= Bars-2) double ema = price;
   else 
   ema = prev + 2.0/(1+per)*(price - prev); 
   
   return(ema);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=2: Wilder - Wilder Exponential Moving Average
double Wilder(int price, double prev, int per, int bar)
{
   if (bar >= Bars-2) double wilder = iMA(NULL,0,1,0,0,price,bar); //SMA(array1,per,bar);
   else 
   wilder = prev + (iMA(NULL,0,1,0,0,price,bar) - prev)/per; 
   
   return(wilder);
}
//**************************************************************************//
//**************************************************************************//
double WilderOnArray(double price, double prev, int per, int bar)
{
   if (bar >= Bars-2) double wilder = price; //SMA(array1,per,bar);
   else 
   wilder = prev + (price - prev)/per; 
   
   return(wilder);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=3: LWMA - Linear Weighted Moving Average 
double LWMA(int price, int per, int bar)
{
   double Sum = 0;
   double Weight = 0;
   
      for (int i=0; i<per; i++)
      { 
      Weight+= (per - i);
      Sum += iMA(NULL,0,1,0,0,price,bar+i)*(per - i);
      }
   if (Weight>0) double lwma = Sum/Weight;
   else lwma = 0; 
   return(lwma);
} 
//**************************************************************************//
//**************************************************************************//
double LWMAOnArray(double& array[], int per, int bar)
{
   double Sum = 0;
   double Weight = 0;
   
      for (int i=0; i<per; i++)
      { 
      Weight+= (per - i);
      Sum += array[bar+i]*(per - i);
      }
   if (Weight>0) double lwma = Sum/Weight;
   else lwma = 0; 
   return(lwma);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=4: SineWMA - Sine Weighted Moving Average
double SineWMA(int price, int per, int bar)
{
   double pi = 3.1415926535;
   double Sum = 0;
   double Weight = 0;
  
      for (int i=0; i<per; i++)
      { 
      Weight+= MathSin(pi*(i+1)/(per+1));
      Sum += iMA(NULL,0,1,0,0,price,bar+i)*MathSin(pi*(i+1)/(per+1)); 
      }
   if (Weight>0) double swma = Sum/Weight;
   else swma = 0; 
   return(swma);
}
//**************************************************************************//
//**************************************************************************//
double SineWMAOnArray(double& array[], int per, int bar)
{
   double pi = 3.1415926535;
   double Sum = 0;
   double Weight = 0;
  
      for (int i=0; i<per; i++)
      { 
      Weight+= MathSin(pi*(i+1)/(per+1));
      Sum += array[bar+i]*MathSin(pi*(i+1)/(per+1)); 
      }
   if (Weight>0) double swma = Sum/Weight;
   else swma = 0; 
   return(swma);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=5: TriMA - Triangular Moving Average
double TriMA(int price, int per, int bar)
{
   double sma;
   int len = MathCeil((per+1)*0.5);
   
   double sum=0;
   for (int i=0; i < len;i++) 
   {
   sma = SMA(price,len,bar+i);
   sum += sma;
   } 
   double trima = sum/len;
   
   return(trima);
}
//**************************************************************************//
//**************************************************************************//
double TriMAOnArray(double& array[], int per, int bar)
{
   double sma;
   int len = MathCeil((per+1)*0.5);
   
   double sum=0;
   for (int i=0; i < len;i++) 
   {
   sma = SMAOnArray(array,len,bar+i);
   sum += sma;
   } 
   double trima = sum/len;
   
   return(trima);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=6: LSMA - Least Square Moving Average (or EPMA, Linear Regression Line)
double LSMA(int price, int per, int bar)
{   
   double Sum=0;
   for (int i=per; i>=1; i--) Sum += (i-(per+1)/3.0)*iMA(NULL,0,1,0,0,price,bar+per-i);
   double lsma = Sum*6/(per*(per+1));
   return(lsma);
}
//**************************************************************************//
//**************************************************************************//
double LSMAOnArray(double& array[], int per, int bar)
{   
   double Sum=0;
   for (int i=per; i>=1; i--) Sum += (i-(per+1)/3.0)*array[bar+per-i];
   double lsma = Sum*6/(per*(per+1));
   return(lsma);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=7: SMMA - Smoothed Moving Average
double SMMA(int price, double prev, int per, int bar)
{
   if (bar == Bars - per) double smma = SMA(price,per,bar);
   else 
   if (bar < Bars - per)
   {
   double Sum = 0;
   for (int i=0; i<per; i++) Sum += iMA(NULL,0,1,0,0,price,bar+i+1);
   smma = (Sum - prev + iMA(NULL,0,1,0,0,price,bar))/per;
   }
   
   return(smma);
}
//**************************************************************************//
//**************************************************************************//
double SMMAOnArray(double& array[], double prev, int per, int bar)
{
   if (bar == Bars - per) double smma = SMAOnArray(array,per,bar);
   else 
   if (bar < Bars - per)
   {
   double Sum = 0;
   for (int i=0; i<per; i++) Sum += array[bar+i+1];
   smma = (Sum - prev + array[bar])/per;
   }
   
   return(smma);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=8: HMA - Hull Moving Average by Alan Hull
double HMA(int price, int per, int bar)
{
   double TMP[];
   int len = MathSqrt(per);
   
   ArrayResize(TMP,len);
   
   if (bar == Bars - per) double hma = iMA(NULL,0,1,0,0,price,bar); 
   else
   if (bar < Bars - per)
   {
   for (int i=0;i<len;i++) TMP[i] = 2*LWMA(price,per/2,bar+i) - LWMA(price,per,bar+i);  
   hma = LWMAOnArray(TMP,len,0); 
   }  

   return(hma);
}
//**************************************************************************//
//**************************************************************************//
double HMAOnArray(double& array[], int per, int bar)
{
   double TMP[];
   int len = MathSqrt(per);
   
   ArrayResize(TMP,len);
   
   if (bar == Bars - per) double hma = array[bar]; 
   else
   if (bar < Bars - per)
   {
   for (int i=0;i<len;i++) TMP[i] = 2*LWMAOnArray(array,per/2,bar+i) - LWMAOnArray(array,per,bar+i);  
   hma = LWMAOnArray(TMP,len,0); 
   }  

   return(hma);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=9: ZeroLagEMA - Zero-Lag Exponential Moving Average
double ZeroLagEMA(int price, double prev, int per, int bar)
{
   double alfa = 2.0/(1+per); 
   int lag = 0.5*(per - 1); 
   
   if (bar >= Bars - lag) double zema = iMA(NULL,0,1,0,0,price,bar);
   else 
   zema = alfa*(2*iMA(NULL,0,1,0,0,price,bar) - iMA(NULL,0,1,0,0,price,bar+lag)) + (1-alfa)*prev;
   
   return(zema);
}
//**************************************************************************//
//**************************************************************************//
double ZeroLagEMAOnArray(double& price[], double prev, int per, int bar)
{
   double alfa = 2.0/(1+per); 
   int lag = 0.5*(per - 1); 
   
   if (bar >= Bars - lag) double zema = price[bar];
   else 
   zema = alfa*(2*price[bar] - price[bar+lag]) + (1-alfa)*prev;
   
   return(zema);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=10: DEMA - Double Exponential Moving Average by Patrick Mulloy
double DEMA(int index, int num, int price, double per, double v, int bar)
{
   double alpha = 2.0/(1+per);
   if (bar == Bars-2) {double dema = iMA(NULL,0,1,0,0,price,bar); tmp[num][index][0] = dema; tmp[num+1][index][0] = dema;}
   else 
   if (bar <  Bars-2) 
   {
   tmp[num  ][index][0] = tmp[num  ][index][1] + alpha*(iMA(NULL,0,1,0,0,price,bar) - tmp[num  ][index][1]); 
   tmp[num+1][index][0] = tmp[num+1][index][1] + alpha*(tmp[num][index][0]          - tmp[num+1][index][1]); 
   dema                 = tmp[num  ][index][0]*(1+v) - tmp[num+1][index][0]*v;
   }
   
   return(dema);
}
//**************************************************************************//
//**************************************************************************//
double DEMAOnArray(int index, int num, double price, double per, double v, int bar)
{
   double alpha = 2.0/(1+per);
   if (bar == Bars-2) {double dema = price; tmp[num][index][0] = dema; tmp[num+1][index][0] = dema;}
   else 
   if (bar <  Bars-2) 
   {
   tmp[num  ][index][0] = tmp[num  ][index][1] + alpha*(price              - tmp[num  ][index][1]); 
   tmp[num+1][index][0] = tmp[num+1][index][1] + alpha*(tmp[num][index][0] - tmp[num+1][index][1]); 
   dema                 = tmp[num  ][index][0]*(1+v) - tmp[num+1][index][0]*v;
   }
   
   return(dema);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=11: T3 by T.Tillson
double T3_basic(int index, int num, int price, int per, double v, int bar)
{
   double dema1, dema2;
   
   if (bar == Bars-2) 
   {
   double T3 = iMA(NULL,0,1,0,0,price,bar); 
   for (int k=0;k<6;k++) tmp[num+k][index][0] = T3;
   }
   else 
   if (bar < Bars-2) 
   {
   T3    = iMA(NULL,0,1,0,0,price,bar); 
   dema1 = DEMAOnArray(index,num  ,T3   ,per,v,bar); 
   dema2 = DEMAOnArray(index,num+2,dema1,per,v,bar); 
   T3    = DEMAOnArray(index,num+4,dema2,per,v,bar);
   }
   
   return(T3);
}
//**************************************************************************//
//**************************************************************************//
double T3_basicOnArray(int index, int num, double price, int per, double v, int bar)
{
   double dema1, dema2;
   
   if (bar == Bars-2) 
   {
   double T3 = price; 
   for (int k=0;k<6;k++) tmp[num+k][index][0] = price;
   }
   else 
   if (bar < Bars-2) 
   {
   dema1 = DEMAOnArray(index,num  ,price,per,v,bar); 
   dema2 = DEMAOnArray(index,num+2,dema1,per,v,bar); 
   T3    = DEMAOnArray(index,num+4,dema2,per,v,bar);
   }
   
   return(T3);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=12: ITrend - Instantaneous Trendline by J.Ehlers
double ITrend(int price, double& array[], int per, int bar)
{
   double alfa = 2.0/(per + 1);
   if (bar < Bars - 7)
   double it = (alfa - 0.25*alfa*alfa)*iMA(NULL,0,1,0,0,price,bar) + 0.5*alfa*alfa*iMA(NULL,0,1,0,0,price,bar+1) 
             - (alfa - 0.75*alfa*alfa)*iMA(NULL,0,1,0,0,price,bar+2) + 2*(1-alfa)*array[1] - (1-alfa)*(1-alfa)*array[2];
   else
   it = (iMA(NULL,0,1,0,0,price,bar) + 2*iMA(NULL,0,1,0,0,price,bar+1) + iMA(NULL,0,1,0,0,price,bar)+2)/4;
   
   return(it);
}
//**************************************************************************//
//**************************************************************************//
double ITrendOnArray(double& price[], double& array[], int per, int bar)
{
   double alfa = 2.0/(per+1);
   if (bar < Bars - 7)
   double it = (alfa - 0.25*alfa*alfa)*price[bar] + 0.5*alfa*alfa*price[bar+1] - (alfa - 0.75*alfa*alfa)*price[bar+2] +
   2*(1-alfa)*array[1] - (1-alfa)*(1-alfa)*array[2];
   else
   it = (price[bar] + 2*price[bar+1] + price[bar+2])/4;
   
   return(it);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=13: Median - Moving Median
double Median(int price, int per, int bar)
{
   double array[];
   ArrayResize(array,per);
   
   for (int i=0;  i<per; i++) array[i] = iMA(NULL,0,1,0,0,price,bar+i);
   ArraySort(array);
   
   int num = MathRound((per-1)/2); 
   if (MathMod(per,2) > 0) double median = array[num]; else median = 0.5*(array[num]+array[num+1]);
    
   return(median); 
}
//**************************************************************************//
//**************************************************************************//
double MedianOnArray(double& price[], int per, int bar)
{
   double array[];
   ArrayResize(array,per);
   
   for (int i=0;  i<per; i++) array[i] = price[bar+i];
   ArraySort(array);
   
   int num = MathRound((per-1)/2); 
   if (MathMod(per,2) > 0) double median = array[num]; else median = 0.5*(array[num]+array[num+1]);
    
   return(median); 
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=14: GeoMean - Geometric Mean
double GeoMean(int price, int per, int bar)
{
   if (bar < Bars - per)
   { 
   double gmean = MathPow(iMA(NULL,0,1,0,0,price,bar),1.0/per); 
   for (int i = 1; i<per; i++) gmean *= MathPow(iMA(NULL,0,1,0,0,price,bar+i),1.0/per); 
   }
   
   return(gmean);
}
//**************************************************************************//
//**************************************************************************//
double GeoMeanOnArray(double& price[], int per, int bar)
{
   if (bar < Bars - per)
   { 
   double gmean = MathPow(price[bar],1.0/per); 
   for (int i = 1; i<per; i++) gmean *= MathPow(price[bar+i],1.0/per); 
   }
   
   return(gmean);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=15: REMA - Regularized EMA by Chris Satchwell 
double REMA(int price, double& array[], int per, double lambda, int bar)
{
   double alpha =  2.0/(per + 1);
   if (bar >= Bars - 3) double rema = iMA(NULL,0,1,0,0,price,bar);
   else 
   rema = (array[1]*(1+2*lambda) + alpha*(iMA(NULL,0,1,0,0,price,bar) - array[1]) - lambda*array[2])/(1+lambda); 
   
   return(rema);
}
//**************************************************************************//
//**************************************************************************//
double REMAOnArray(double price, double& array[], int per, double lambda, int bar)
{
   double alpha =  2.0/(per + 1);
   if (bar >= Bars - 3) double rema = price;
   else 
   rema = (array[1]*(1+2*lambda) + alpha*(price - array[1]) - lambda*array[2])/(1+lambda); 
   
   return(rema);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=16: ILRS - Integral of Linear Regression Slope 
double ILRS(int price, int per, int bar)
{
   double sum = per*(per-1)*0.5;
   double sum2 = (per-1)*per*(2*per-1)/6.0;
     
   double sum1 = 0;
   double sumy = 0;
      for (int i=0;i<per;i++)
      { 
       sum1 += i*iMA(NULL,0,1,0,0,price,bar+i);
       sumy += iMA(NULL,0,1,0,0,price,bar+i);
      }
   double num1 = per*sum1 - sum*sumy;
   double num2 = sum*sum - per*sum2;
   
   if (num2 != 0) double slope = num1/num2; else slope = 0; 
   double ilrs = slope + SMA(price,per,bar);
   
   return(ilrs);
}
//**************************************************************************//
//**************************************************************************//
double ILRSOnArray(double& price[], int per, int bar)
{
   double sum = per*(per-1)*0.5;
   double sum2 = (per-1)*per*(2*per-1)/6.0;
     
   double sum1 = 0;
   double sumy = 0;
      for (int i=0;i<per;i++)
      { 
       sum1 += i*price[bar+i];
       sumy += price[bar+i];
      }
   double num1 = per*sum1 - sum*sumy;
   double num2 = sum*sum - per*sum2;
   
   if (num2 != 0) double slope = num1/num2; else slope = 0; 
   double ilrs = slope + SMAOnArray(price,per,bar);
   
   return(ilrs);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=17: IE/2 - Combination of LSMA and ILRS 
double IE2(int price, int per, int bar)
{
   double ie = 0.5*(ILRS(price,per,bar) + LSMA(price,per,bar));
      
   return(ie); 
}
//**************************************************************************//
//**************************************************************************//
double IE2OnArray(double& price[], int per, int bar)
{
   double ie = 0.5*(ILRSOnArray(price,per,bar) + LSMAOnArray(price,per,bar));
      
   return(ie); 
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=18: TriMAgen - Triangular Moving Average Generalized by J.Ehlers
double TriMA_gen(int price, int per, int bar)
{
   int len1 = MathFloor((per+1)*0.5);
   int len2 = MathCeil((per+1)*0.5);
   double sum=0;
   for (int i=0; i<len2; i++) sum += SMA(price,len1,bar+i);
   double trimagen = sum/len2;
   
   return(trimagen);
}
//**************************************************************************//
//**************************************************************************//
double TriMA_genOnArray(double& array[], int per, int bar)
{
   int len1 = MathFloor((per+1)*0.5);
   int len2 = MathCeil((per+1)*0.5);
   double sum=0;
   for (int i=0; i<len2; i++) sum += SMAOnArray(array,len1,bar+i);
   double trimagen = sum/len2;
   
   return(trimagen);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=19: VWMA - Volume Weighted Moving Average 
double VWMA(int price, int per, int bar)
{
   double Sum = 0;
   double Weight = 0;
      for (int i=0; i<per; i++)
      { 
       Weight+= Volume[bar+i];
       Sum += iMA(NULL,0,1,0,0,price,bar+i)*Volume[bar+i];
      }
   if (Weight>0) double vwma = Sum/Weight;
   else vwma = 0; 
   return(vwma);
} 
//**************************************************************************//
//**************************************************************************//
double VWMAOnArray(double& array[], int per, int bar)
{
   double Sum = 0;
   double Weight = 0;
   
      for (int i=0; i<per; i++)
      { 
      Weight+= Volume[bar+i];
      Sum += array[bar+i]*Volume[bar+i];
      }
   if (Weight>0) double vwma = Sum/Weight;
   else vwma = 0; 
   return(vwma);
} 
//**************************************************************************//
//**************************************************************************//
// MA_Method=20: JSmooth - Smoothing by Mark Jurik
double JSmooth(int index, int num, int price, int per, double pow, int bar)
{
   double beta  = 0.45*(per-1)/(0.45*(per-1)+2);
  	double alpha = MathPow(beta,pow);
  	double MAP    = iMA(NULL,0,1,0,0,price,bar); 
	
	if (bar == Bars-2) 
	{
	tmp[num+4][index][0] = MAP; 
	tmp[num+0][index][0] = MAP; 
	tmp[num+2][index][0] = MAP;
	}
	else 
   if (bar <  Bars-2) 
   {
   	tmp[num+0][index][0] = (1-alpha)*MAP + alpha*tmp[num+0][index][1];
   	tmp[num+1][index][0] = (MAP - tmp[num+0][index][0])*(1-beta) + beta*tmp[num+1][index][1];
   	tmp[num+2][index][0] = tmp[num+0][index][0] + tmp[num+1][index][0];
   	tmp[num+3][index][0] = (tmp[num+2][index][0] - tmp[num+4][index][1])*MathPow((1-alpha),2) + MathPow(alpha,2)*tmp[num+3][index][1];
   	tmp[num+4][index][0] = tmp[num+4][index][1] + tmp[num+3][index][0]; 
   }
   
   return(tmp[num+4][index][0]);
}
//**************************************************************************//
//**************************************************************************//
double JSmoothOnArray(int index, int num, double price, int per, double pow, int bar)
{
   double beta = 0.45*(per-1)/(0.45*(per-1)+2);
  	double alpha = MathPow(beta,pow);
	
	if (bar == Bars-2) {tmp[num+4][index][0] = price; tmp[num+0][index][0] = price; tmp[num+2][index][0] = price;}
	else 
   if (bar <  Bars-2) 
   {
   	tmp[num+0][index][0] = (1-alpha)*price + alpha*tmp[num+0][index][1];
   	tmp[num+1][index][0] = (price - tmp[num+0][index][0])*(1-beta) + beta*tmp[num+1][index][1];
   	tmp[num+2][index][0] = tmp[num+0][index][0] + tmp[num+1][index][0];
   	tmp[num+3][index][0] = (tmp[num+2][index][0] - tmp[num+4][index][1])*MathPow((1-alpha),2) + MathPow(alpha,2)*tmp[num+3][index][1];
   	tmp[num+4][index][0] = tmp[num+4][index][1] + tmp[num+3][index][0]; 
   }
   return(tmp[num+4][index][0]);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=21: SMA_eq     - Simplified SMA
double SMA_eq(int price, double& array[], int per, int bar)
{
   if (bar == Bars - per) double sma = SMA(price,per,bar);
   else 
   if (bar <  Bars - per) sma = (iMA(NULL,0,1,0,0,price,bar) - iMA(NULL,0,1,0,0,price,bar+per))/per + array[1]; 
   
   return(sma);
}                        		
//**************************************************************************//
//**************************************************************************//
double SMA_eqOnArray(double& price[], double& array[], int per, int bar)
{
   if (bar == Bars - per) double sma = SMAOnArray(price,per,bar);
   else 
   if (bar <  Bars - per) sma = (price[bar] - price[bar+per])/per + array[1]; 
   
   return(sma);
}       
//**************************************************************************//
//**************************************************************************//
// MA_Method=22: ALMA by Arnaud Legoux / Dimitris Kouzis-Loukas / Anthony Cascino
double ALMA(int price, int per, double offset, double sigma, int bar)
{
   double m = MathFloor(offset * (per - 1));
  	double s = per/sigma;
		
  	double w, sum =0, wsum = 0;		
  	for (int i=0;i<per; i++) 
  	{
  	 w = MathExp(-((i - m)*(i - m))/(2*s*s));
    wsum += w;
    sum += iMA(NULL,0,1,0,0,price,bar+(per-1-i))*w; 
   }
   
   if (wsum != 0) double alma = sum/wsum; 
   
   return(alma);
}   
//**************************************************************************//
//**************************************************************************//
double ALMAOnArray(double& price[], int per, double offset, double sigma, int bar)
{
   double m = MathFloor(offset * (per - 1));
  	double s = per/sigma;
		
  	double w, sum =0, wsum = 0;		
  	for (int i=0;i<per; i++) 
  	{
  	 w = MathExp(-((i - m)*(i - m))/(2*s*s));
    wsum += w;
    sum += price[bar+(per-1-i)]*w; 
   }
   
   if (wsum != 0) double alma = sum/wsum; 
   
   return(alma);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=23: TEMA - Triple Exponential Moving Average by Patrick Mulloy
double TEMA(int index, int price, int per, double v, int bar)
{
   double alpha = 2.0/(per+1);
  	double MAP    = iMA(NULL,0,1,0,0,price,bar);
	
	if (bar == Bars-2) {tmp[0][index][0] = MAP;  tmp[1][index][0] = MAP;  tmp[2][index][0] = MAP;}
	else 
   if (bar <  Bars-2) 
   {
  	tmp[0][index][0] = tmp[0][index][1] + alpha *(MAP              - tmp[0][index][1]);
  	tmp[1][index][0] = tmp[1][index][1] + alpha *(tmp[0][index][0] - tmp[1][index][1]);
  	tmp[2][index][0] = tmp[2][index][1] + alpha *(tmp[1][index][0] - tmp[2][index][1]);
  	tmp[3][index][0] = tmp[0][index][0] + v*(tmp[0][index][0] + v*(tmp[0][index][0]-tmp[1][index][0]) - tmp[1][index][0] - v*(tmp[1][index][0] - tmp[2][index][0])); 
  	}
   
   return(tmp[3][index][0]);
}
//**************************************************************************//
//**************************************************************************//
double TEMAOnArray(int index, double price, int per, double v, int bar)
{
   double alpha = 2.0/(per+1);
	
	if (bar == Bars-2) {tmp[0][index][0] = price; tmp[1][index][0] = price; tmp[2][index][0] = price;}
	else 
   if (bar <  Bars-2) 
   {
  	tmp[0][index][0] = tmp[0][index][1] + alpha *(price     - tmp[0][index][1]);
  	tmp[1][index][0] = tmp[1][index][1] + alpha *(tmp[0][index][0] - tmp[1][index][1]);
  	tmp[2][index][0] = tmp[2][index][1] + alpha *(tmp[1][index][0] - tmp[2][index][1]);
  	tmp[3][index][0] = tmp[0][index][0] + v*(tmp[0][index][0] + v*(tmp[0][index][0]-tmp[1][index][0]) - tmp[1][index][0] - v*(tmp[1][index][0] - tmp[2][index][0])); 
  	}
   
   return(tmp[3][index][0]);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=24: T3 by T.Tillson (correct version) 
double T3(int index, int num, double price, int per, double v, int bar)
{
   double len = MathMax((per + 5.0)/3.0-1,1), dema1, dema2;
   double T3, MAP = iMA(NULL,0,1,0,0,price,bar); 
   
   if (bar == Bars-2) for (int k=0;k<6;k++) tmp[num+k][index][0] = MAP;
   else 
   if (bar < Bars-2) 
   {
   dema1 = DEMAOnArray(index,num  ,MAP  ,len,v,bar); 
   dema2 = DEMAOnArray(index,num+2,dema1,len,v,bar); 
   T3    = DEMAOnArray(index,num+4,dema2,len,v,bar);
   }
   
   return(T3);
}
//**************************************************************************//
//**************************************************************************//
double T3OnArray(int index, int num, double price, int per, double v, int bar)
{
   double len = MathMax((per + 5.0)/3.0-1,1), dema1, dema2;
   
   if (bar == Bars-2) 
   {
   double T3 = price; 
   for (int k=0;k<6;k++) tmp[num+k][index][0] = T3;
   }
   else 
   if (bar < Bars-2) 
   {
   dema1 = DEMAOnArray(index,num  ,price,len,v,bar); 
   dema2 = DEMAOnArray(index,num+2,dema1,len,v,bar); 
   T3    = DEMAOnArray(index,num+4,dema2,len,v,bar);
   }
      
   return(T3);
}
//**************************************************************************//
//**************************************************************************//
// MA_Method=25: Laguerre filter by J.Ehlers
double Laguerre(int index, int price, int per, int order, int bar)
{
   double gamma = 1-10.0/(per+9);
   double MAP   = iMA(NULL,0,1,0,0,price,bar);
   double tPrice[];
   
   ArrayResize(tPrice,order);
   
   for (int i=0;i<order;i++)
   {
      if (bar >= Bars-order) tmp[i][index][0] = MAP;
      else
      {
         if (i == 0) tmp[i][index][0] = (1 - gamma)*MAP + gamma*tmp[i][index][1];
         else
         tmp[i][index][0] = -gamma * tmp[i-1][index][0] + tmp[i-1][index][1] + gamma * tmp[i][index][1];
      
      tPrice[i] = tmp[i][index][0];
      }
   }
   double laguerre = TriMA_genOnArray(tPrice,order,0);  

   return(laguerre);
}
//**************************************************************************//
//**************************************************************************//
double LaguerreOnArray(int index, double price, int per, int order, int bar)
{
   double gamma = 1-10.0/(per+9);
   double tPrice[];
   
   ArrayResize(tPrice,order);
   
   for (int i=0;i<order;i++)
   {
      if (bar >= Bars-order) tmp[i][index][0] = price;
      else
      {
         if (i == 0) tmp[i][index][0] = (1 - gamma)*price + gamma*tmp[i][index][1];
         else
         tmp[i][index][0] = -gamma * tmp[i-1][index][0] + tmp[i-1][index][1] + gamma * tmp[i][index][1];
      
      tPrice[i] = tmp[i][index][0];
      }
   }
   double laguerre = TriMA_genOnArray(tPrice,order,0);  

   return(laguerre);
}
//**************************************************************************//
//**************************************************************************//
string stringMTF(int perMTF)
{  
   if (perMTF==0)      perMTF=_Period;
   if (perMTF==1)      return("M1");
   if (perMTF==5)      return("M5");
   if (perMTF==15)     return("M15");
   if (perMTF==30)     return("M30");
   if (perMTF==60)     return("H1");
   if (perMTF==240)    return("H4");
   if (perMTF==1440)   return("D1");
   if (perMTF==10080)  return("W1");
   if (perMTF==43200)  return("MN1");
   if (perMTF== 2 || 3  || 4  || 6  || 7  || 8  || 9 ||       /// нестандартные периоды для грфиков Renko
               10 || 11 || 12 || 13 || 14 || 16 || 17 || 18)  return("M"+(string)_Period);
//------
   return("Period error!");
}
//**************************************************************************//
//**************************************************************************//         		
//**************************************************************************//         		