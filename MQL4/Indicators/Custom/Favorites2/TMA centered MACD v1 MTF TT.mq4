//+++======================================================================+++
//+++                TriangularMA centered.mq4   ///   mladen              +++
//+++======================================================================+++
#property copyright   "©  Tankk,  7  September  2016,  http://forexsystems.ru/" 
#property link        "http://forexsystemsru.com/indikatory-foreks-f41/" 
#property description "mladen  //  mladenfx@gmail.com" 
#property description "*****************************************************************************************************"
#property description "Алгоритм расчёта от mladen'а не тронут. Выбор всех настроек в главном окне."
#property description "The indicator is maliciously redrawn-Индикатор злостно перерисовывается!!!"

#property indicator_separate_window
#property indicator_buffers 3

enum LNtype { LINE, HISTO };
//+++======================================================================+++
//+++                 Custom indicator input parameters                    +++
//+++======================================================================+++

extern string           TimeFrame  =  "current time frame";
extern int         FastHalfLength  =  50;   //50;24
extern int         SlowHalfLength  =  100;   //100;96
extern ENUM_APPLIED_PRICE   Price  =  PRICE_CLOSE;
extern LNtype             Display  =  HISTO;
extern color              TrendUP  =  clrMediumSeaGreen,
                          TrendDN  =  clrOrangeRed,
                         ZeroLine  =  clrDimGray;
extern int              TrendSize  =  2,
                          ZRLSize  =  0;
extern ENUM_LINE_STYLE TrendStyle  =  STYLE_SOLID,            
                         ZRLStyle  =  STYLE_SOLID;
extern bool               ShowZRL  =  true,
                      Interpolate  =  true; 

//+++======================================================================+++
//+++                     Custom indicator buffers                         +++
//+++======================================================================+++
double Uptrend[], Dntrend[], buffer2[];
double MAINBUFF[], buffer3[], buffer4[];
double pricesArray[], trend[];

string indicatorFileName;
bool   calculateValue, returnBars;
int    timeFrame;
//+++======================================================================+++
//+++              Custom indicator initialization function                +++
//+++======================================================================+++
int init()
{
  //////////////
   int scale = int(ChartGetInteger(0,CHART_SCALE));
   switch(scale)
     {
      case 0:
         TrendSize =  1;
         break;
      case 1:
         TrendSize =  1;
         break;
      case 2:
         TrendSize =  2;
         break;
      case 3:
         TrendSize =  3;
         break;
      case 4:
         TrendSize =  6;
         break;
      case 5:
         TrendSize = 14;
         break;
     }
/////////////
   FastHalfLength=MathMax(FastHalfLength,1);
   SlowHalfLength=MathMax(SlowHalfLength,1);

   IndicatorBuffers(8);   
   
   SetIndexBuffer(0,Uptrend);   SetIndexDrawBegin(0,SlowHalfLength);
   SetIndexBuffer(1,Dntrend);   SetIndexDrawBegin(1,SlowHalfLength);
   SetIndexBuffer(2,buffer2);
   
      int LNT = DRAW_LINE;    if (Display==HISTO) LNT = DRAW_HISTOGRAM;    
      SetIndexStyle(0,LNT,TrendStyle,TrendSize,TrendUP);
      SetIndexStyle(1,LNT,TrendStyle,TrendSize,TrendDN);
      
      int ZRLT = DRAW_NONE;   if (ShowZRL==true) ZRLT = DRAW_LINE;    
      SetIndexStyle(2,ZRLT,ZRLStyle,ZRLSize,ZeroLine);
      
         SetIndexLabel(0,"UPtrend");
         SetIndexLabel(1,"DNtrend");
         SetIndexLabel(2,NULL);
      
   SetIndexBuffer(3,MAINBUFF);   
   ArraySetAsSeries(MAINBUFF,true); 
         
   SetIndexBuffer(4,buffer3);
   SetIndexBuffer(5,buffer4);
   SetIndexBuffer(6,pricesArray);
   SetIndexBuffer(7,trend);
   
   indicatorFileName = WindowExpertName();
   calculateValue    = (TimeFrame=="CalculateValue"); if (calculateValue) return(0);
   returnBars        = (TimeFrame=="returnBars");     if (returnBars)     return(0);
   timeFrame         = stringToTimeFrame(TimeFrame);
   
   IndicatorShortName(timeFrameToString(timeFrame)+" - TMA MACD v1 TT ["+FastHalfLength+"-"+SlowHalfLength+"]"); 
   
//---//---//---//---
return(0);
}
//+++======================================================================+++
//+++              Custom indicator deinitialization function              +++
//+++======================================================================+++
int deinit() { return(0); }
//+++======================================================================+++
//+++                 Custom indicator iteration function                  +++
//+++======================================================================+++

int start()
{
  //////////////
   if(ChartGetInteger(0,CHART_SCALE) != TrendSize)
      init();
////////////////
   int i, k, n, limit;
   
   int counted_bars=IndicatorCounted();
   if (counted_bars<0) return(-1);
   if (counted_bars>0) counted_bars--;
           limit=MathMin(Bars-counted_bars,Bars-1);
           limit=MathMax(limit,FastHalfLength);
           limit=MathMax(limit,SlowHalfLength);
   if (returnBars) { buffer2[0] = limit+1; return(0); }
//+++======================================================================+++
//+++======================================================================+++

  if (calculateValue || timeFrame==Period()) 
   {
    ArrayResize(trend, limit); 
    ArraySetAsSeries(trend, true); 
//+++======================================================================+++

    for (i=limit; i>=0; i--) pricesArray[i] = iMA(NULL,TimeFrame,1,0,MODE_SMA,Price,i); 
   
    for (i=limit; i>=0; i--)
     { 
       buffer3[i] = calculateTma(pricesArray,FastHalfLength,i);
       buffer4[i] = calculateTma(pricesArray,SlowHalfLength,i);
       
       MAINBUFF[i] = buffer3[i]-buffer4[i];
       buffer2[i] = 0; 
       //+++======================================================================+++
       
       trend[i] = trend[i+1];
       
       if (MAINBUFF[i] > MAINBUFF[i+1])  trend[i] = 1;
       if (MAINBUFF[i] < MAINBUFF[i+1])  trend[i] =-1;
     
       if (trend[i]>0)
        {  
         Uptrend[i] = MAINBUFF[i]; 
         if (trend[i+1] < 0)  Uptrend[i+1] = MAINBUFF[i+1];
         Dntrend[i] = EMPTY_VALUE;
        }
        
       else if (trend[i] < 0)
        { 
         Dntrend[i] = MAINBUFF[i]; 
         if (trend[i+1]>0)  Dntrend[i+1] = MAINBUFF[i+1];
         Uptrend[i] = EMPTY_VALUE;
        }     
     }
//---//---
    return(0);
   }
//+++======================================================================+++
   
   limit = MathMax(limit,MathMin(Bars,iCustom(NULL,timeFrame,indicatorFileName,"returnBars",0,0)*timeFrame/Period()));
   if (trend[limit]== 1) CleanPoint(limit,Uptrend);
   if (trend[limit]==-1) CleanPoint(limit,Dntrend);
   
   for (i=limit; i>=0; i--) 
    {
     int y = iBarShift(NULL,timeFrame,Time[i]);
      
     Uptrend[i]  = iCustom(NULL,timeFrame,indicatorFileName,"CalculateValue",FastHalfLength,SlowHalfLength,Price,Display,TrendUP,TrendDN,ZeroLine,TrendSize,ZRLSize,TrendStyle,ZRLStyle,ShowZRL,0,y);
      Dntrend[i]  = iCustom(NULL,timeFrame,indicatorFileName,"CalculateValue",FastHalfLength,SlowHalfLength,Price,Display,TrendUP,TrendDN,ZeroLine,TrendSize,ZRLSize,TrendStyle,ZRLStyle,ShowZRL,1,y);
       buffer2[i]  = iCustom(NULL,timeFrame,indicatorFileName,"CalculateValue",FastHalfLength,SlowHalfLength,Price,Display,TrendUP,TrendDN,ZeroLine,TrendSize,ZRLSize,TrendStyle,ZRLStyle,ShowZRL,2,y);
        MAINBUFF[i] = iCustom(NULL,timeFrame,indicatorFileName,"CalculateValue",FastHalfLength,SlowHalfLength,Price,Display,TrendUP,TrendDN,ZeroLine,TrendSize,ZRLSize,TrendStyle,ZRLStyle,ShowZRL,3,y);
         trend[i]    = iCustom(NULL,timeFrame,indicatorFileName,"CalculateValue",FastHalfLength,SlowHalfLength,Price,Display,TrendUP,TrendDN,ZeroLine,TrendSize,ZRLSize,TrendStyle,ZRLStyle,ShowZRL,7,y);
     //+++======================================================================+++
         
     if (!Interpolate || y==iBarShift(NULL,timeFrame,Time[i-1])) continue;
       datetime time = iTime(NULL,timeFrame,y);
         for (n = 1; i+n < Bars && Time[i+n] >= time; n++) continue;	
           for(k = 1; k < n; k++)
             MAINBUFF[i+k] = MAINBUFF[i] + (MAINBUFF[i+n]-MAINBUFF[i])*k/n;     
    }
  
   for (i=limit; i>=0; i--)
    {
     if (trend[i]== 1) PlotPoint(i,Uptrend,MAINBUFF);
     if (trend[i]==-1) PlotPoint(i,Dntrend,MAINBUFF);
    }
//+++======================================================================+++
//---//---//---//---
return(0);   //глобальный....
}
//+++======================================================================+++
//+++                TriangularMA centered.mq4   ///   mladen              +++
//+++======================================================================+++
double calculateTma(double& prices[], int halfLength, int i)
{
   int j, k;

   double sum  = (halfLength+1)*prices[i];
   double sumw = (halfLength+1);

   for(j=1, k=halfLength; j<=halfLength; j++, k--)
    {
      sum  += k*prices[i+j];
      sumw += k;

      if (j<=i)
       {
        sum  += k*prices[i-j];
        sumw += k;
       }
    }
//+++
return(sum/sumw);
}
//+++======================================================================+++
//+++======================================================================+++
string sTfTable[] = {"M1","M5","M15","M30","H1","H4","D1","W1","MN"};
int    iTfTable[] = {1,5,15,30,60,240,1440,10080,43200};
//+++======================================================================+++
int stringToTimeFrame(string tfs) 
{
   tfs = stringUpperCase(tfs);
   for (int i=ArraySize(iTfTable)-1; i>=0; i--)
         if (tfs==sTfTable[i] || tfs==""+iTfTable[i]) return(MathMax(iTfTable[i],Period()));
                                                      return(Period());
}
//+++======================================================================+++
string timeFrameToString(int tf) 
{
   for (int i=ArraySize(iTfTable)-1; i>=0; i--) 
         if (tf==iTfTable[i]) return(sTfTable[i]);
                              return("");
}
//+++======================================================================+++
string stringUpperCase(string str) 
{
   string   s = str;

   for (int length=StringLen(str)-1; length>=0; length--) 
    {
      int charA = StringGetChar(s, length);
         if((charA > 96 && charA < 123) || (charA > 223 && charA < 256))
                     s = StringSetChar(s, length, charA - 32);
         else if(charA > -33 && charA < 0)
                     s = StringSetChar(s, length, charA + 224);
    }
//---
return(s);
}
//+++======================================================================+++
//+++                TriangularMA centered.mq4   ///   mladen              +++
//+++======================================================================+++
void CleanPoint(int i,double& first[])
{
   //if ((second[i]  != EMPTY_VALUE) && (second[i+1] != EMPTY_VALUE))
   //     second[i+1] = EMPTY_VALUE;
   //else
      if ((first[i] != EMPTY_VALUE) && (first[i+1] != EMPTY_VALUE) && (first[i+2] == EMPTY_VALUE))
          first[i+1] = EMPTY_VALUE;
}
//+++======================================================================+++
void PlotPoint(int i,double& first[],double& from[])
{
   if (first[i+1] == EMPTY_VALUE)
    {
     if (first[i+2] == EMPTY_VALUE) 
      {
       first[i]   = from[i];
       first[i+1] = from[i+1];
       //second[i]  = EMPTY_VALUE;
      }
     else 
      {
       //second[i]   =  from[i];
       //second[i+1] =  from[i+1];
       first[i]    = EMPTY_VALUE;
      }
    }
   
   else
    {
     first[i]  = from[i];
     //second[i] = EMPTY_VALUE;
    }
}
//+++======================================================================+++
//+++======================================================================+++
//+++                TriangularMA centered.mq4   ///   mladen              +++
//+++======================================================================+++