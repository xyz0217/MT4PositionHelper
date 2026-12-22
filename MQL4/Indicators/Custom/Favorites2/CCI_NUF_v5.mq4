//+------------------------------------------------------------------+
//|                                                          CCI.mq4 |
//+------------------------------------------------------------------+
#property strict
#property indicator_separate_window
#property indicator_buffers    8
#property indicator_color1     LightSeaGreen
#property indicator_color5     DimGray
#property indicator_width5     2
#property indicator_level1    -100.0
#property indicator_level2     100.0
#property indicator_level3     0.0
#property indicator_level4     200.0
#property indicator_level5     -200.0
#property indicator_levelcolor C'100,100,100'
#property indicator_levelstyle STYLE_DOT
//--- input parameter
input int      InpCCIPeriod   = 14; //21 CCI Period
input ENUM_APPLIED_PRICE Price = 5;
extern double  level          = 100;
extern double  level2         = 200;
extern color   ClrUpUp        = clrLime;
extern color   ClrDnDn        = clrLime;
extern color   ClrUp          = clrRed;
extern color   ClrDn          = clrRed;
extern color   ClrNeutralUp   = clrDodgerBlue;
extern color   ClrNeutralDn   = clrOrange;
//extern int     HistWidth      = 2;
extern bool ПоказыватьСжатиеВолатильности=false;//显示波动性的压缩
extern bool Шпильки = false;//Alert


int       bolPrd=20;
double    bolDev=2.0;
int       keltPrd=20;
double    keltFactor=1.5;
//--- buffers
double BufCCI[], BufUpUp[], BufDnDn[], BufUp[], BufDn[], BufNeUp[], BufNeDn[], upB2[], loB2[];
datetime key;
int candlewidth=1;
//+------------------------------------------------------------------+
int OnInit(void)
  {
  //////////////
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
   IndicatorBuffers(9);
//--- 2 additional buffers are used for counting.
   SetIndexBuffer(0,BufUpUp);
   SetIndexStyle(0,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth,ClrUpUp);
   SetIndexLabel(0,"UpUp");
   SetIndexBuffer(1,BufDnDn);
   SetIndexStyle(1,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth,ClrDnDn);
   SetIndexLabel(1,"DnDn");
   SetIndexBuffer(2,BufUp);
   SetIndexStyle(2,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth,ClrUp);
   SetIndexLabel(2,"Up");
   SetIndexBuffer(3,BufDn);
   SetIndexStyle(3,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth,ClrDn);
   SetIndexLabel(3,"Dn");
   SetIndexBuffer(4,BufNeUp);
   SetIndexStyle(4,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth,ClrNeutralUp);
   SetIndexLabel(4,"N_Up");
   SetIndexBuffer(5,BufNeDn);
   SetIndexStyle(5,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth,ClrNeutralDn);
   SetIndexLabel(5,"N_Dn");
   SetIndexBuffer(6,upB2);
   SetIndexStyle(6,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth);
   SetIndexLabel(6,"BSq");
   SetIndexBuffer(7,loB2);
   SetIndexStyle(7,DRAW_HISTOGRAM,STYLE_SOLID,candlewidth);
   SetIndexLabel(7,"BSq");
   SetIndexBuffer(8,BufCCI);

   if(InpCCIPeriod<=1)
     {
      Print("Wrong input parameter CCI Period=",InpCCIPeriod);
      return(INIT_FAILED);
     }
//---
   SetIndexDrawBegin(0,InpCCIPeriod);
   string short_name="CCI_НУФ_v5 ("+IntegerToString(InpCCIPeriod)+")";
   IndicatorShortName(short_name);
//--- initialization done
   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
int start()
  {
    //////////////
   if(ChartGetInteger(0,CHART_SCALE) != candlewidth)
      OnInit();
////////////////
   double diff,std,bbs;
   int i,limit,counted_bars=IndicatorCounted();
   int uptrending=0,downtrending=0;
   if(counted_bars<0)
      return(-1);
   if(counted_bars>0)
      counted_bars--;
   limit=Bars-counted_bars;

   for(i=0; i<limit; i++)
     {
      BufCCI[i]=iCCI(NULL,0,InpCCIPeriod,Price,i);
      BufNeUp[i] = 0;
      BufNeDn[i] = 0;
      BufUp[i] = 0;
      BufDn[i] = 0;
      BufUpUp[i] = 0;
      BufDnDn[i] = 0;

      if(ПоказыватьСжатиеВолатильности)
        {
         upB2[i] = 0;
         loB2[i] = 0;
         diff=iATR(NULL,0,keltPrd,i)*keltFactor*10000;
         std=iStdDev(NULL,0,bolPrd,MODE_SMA,0,PRICE_CLOSE,i)*10000;
         bbs=bolDev * div(std,diff);

         if(BufCCI[i] > 0)
            if(bbs<1)
               upB2[i] = BufCCI[i];
         if(BufCCI[i]<= 0)
            if(bbs<1)
               loB2[i] = BufCCI[i];
        }
     }

   for(i=limit; i>=0; i--)
     {
      if(i<=Bars-3)
        {
         double curr = BufCCI[i];
         if(curr > 0)
           {
            if(curr >= level2)
              {
               BufNeUp[i] = level;
               BufNeDn[i] = 0;
               BufUp[i]   = level2;
               BufDn[i]   = 0;
               BufUpUp[i] = curr;
               BufDnDn[i] = 0;
              }
            if(curr >= level && curr < level2)
              {
               BufNeUp[i] = level;
               BufNeDn[i] = 0;
               BufUp[i]   = curr;
               BufDn[i]   = 0;
               BufUpUp[i] = 0;
               BufDnDn[i] = 0;
              }
            if(curr <= level)
              {
               BufNeUp[i] = curr;
               BufNeDn[i] = 0;
               BufUp[i]   = 0;
               BufDn[i]   = 0;
               BufUpUp[i] = 0;
               BufDnDn[i] = 0;
              }
           }
         //---------------------------------------------------------------------------
         if(curr<= 0)
           {
            if(curr < -level2)
              {
               BufNeUp[i] = 0;
               BufNeDn[i] = -level;;
               BufUp[i] = 0;
               BufDn[i] = -level2;
               BufUpUp[i] = 0;
               BufDnDn[i] = curr;
              }
            if(curr < -level && curr > -level2)
              {
               BufNeUp[i] = 0;
               BufNeDn[i] = -level;;
               BufUp[i] = 0;
               BufDn[i] = curr;
               BufUpUp[i] = 0;
               BufDnDn[i] = 0;
              }
            if(curr >= -level)
              {
               BufNeUp[i] = 0;
               BufNeDn[i] = curr;
               BufUp[i] = 0;
               BufDn[i] = 0;
               BufUpUp[i] = 0;
               BufDnDn[i] = 0;
              }
           }
        }
     }
   if(key!=Time[0] && Шпильки)
     {
      if(BufCCI[1]< level  && BufCCI[2]> level)
         Alert(Symbol(), "   ",_Period,"    Шпилька-100 вверх закрылась.");
      if(BufCCI[1]>-level  && BufCCI[2]<-level)
         Alert(Symbol(), "   ",_Period,"    Шпилька-100 вниз закрылась.");
      if(BufCCI[1]< level2 && BufCCI[2]>level2)
         Alert(Symbol(), "   ",_Period,"    Шпилька-200 вверх закрылась.");
      if(BufCCI[1]>-level2 && BufCCI[2]<-level2)
         Alert(Symbol(),"   ",_Period,"    Шпилька-200 вниз закрылась.");
      key=Time[0];
     }
   return(0);
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
double div(double a, double b)
  {
   if(MathAbs(b)*1000>MathAbs(a))
      return(a*1.0/b);
   else
      return(0);
  }
//+------------------------------------------------------------------+
