//+------------------------------------------------------------------+
//|                                        Wilders_Trailing_Stop.mq4 |
//|                               Copyright © 2013, Gehtsoft USA LLC |
//|                                            http://fxcodebase.com |
//|                                 non-repainting version by mladen |
//+------------------------------------------------------------------+
#property copyright "Copyright © 2013, Gehtsoft USA LLC"
#property link      "http://fxcodebase.com"

#property indicator_chart_window
#property indicator_buffers 5
#property indicator_color1 Orange
#property indicator_color2 LimeGreen
#property indicator_color3 LimeGreen
#property indicator_color4 LimeGreen
#property indicator_color5 Orange
#property indicator_width1 1
#property indicator_width2 1
#property indicator_width3 1
#property indicator_width4 1
#property indicator_width5 1

extern int    Length            = 5;//ATR period
extern double Coeff             = 3.5;//ATR multiple 
extern ENUM_APPLIED_PRICE Price = PRICE_CLOSE;
extern bool   alertsOn          = true;
extern bool   alertsOnCurrent   = false;
extern bool   alertsMessage     = true;
extern bool   alertsSound       = false;
extern bool   alertsNotify      = true;
extern bool   alertsEmail       = true;

double WTS[], WTSDna[],WTSDnb[], arrUp[], arrDn[], trend[];

//
//
//
//
//

int init()
{
   IndicatorShortName("Wilders Trailing Stop indicator");
   IndicatorDigits(Digits);
   IndicatorBuffers(6);
   SetIndexBuffer(0,WTS);
   SetIndexBuffer(1,WTSDna);
   SetIndexBuffer(2,WTSDnb);
   SetIndexBuffer(3,arrUp); SetIndexStyle(3,DRAW_ARROW); SetIndexArrow(3,SYMBOL_ARROWUP);
   SetIndexBuffer(4,arrDn); SetIndexStyle(4,DRAW_ARROW); SetIndexArrow(4,SYMBOL_ARROWDOWN);
   SetIndexBuffer(5,trend);
   return(0);
}
int deinit() { return(0); }
int start()
{
   int counted_bars=IndicatorCounted();
      if(counted_bars<0) return(-1);
      if(counted_bars>0) counted_bars--;
         int limit = MathMin(Bars-counted_bars,Bars-1);

   //
   //
   //
   //
   //

      if (trend[limit]==-1) CleanPoint(limit,WTSDna,WTSDnb);
      for(int pos=limit; pos>=0; pos--)
      {
         arrUp[pos]  = EMPTY_VALUE;
         arrDn[pos]  = EMPTY_VALUE;
         WTSDna[pos] = EMPTY_VALUE;
         WTSDnb[pos] = EMPTY_VALUE;
         trend[pos]  = trend[pos+1];
            double pricec = iMA(NULL,0,1,0,MODE_SMA,Price,pos);
            double pricep = iMA(NULL,0,1,0,MODE_SMA,Price,pos+1);
            double loss   = iATR(NULL, 0, Length, pos)*Coeff;
            if (pricec>WTS[pos+1] && pricep>WTS[pos+1])
                  { WTS[pos]=MathMax(WTS[pos+1],pricec-loss); trend[pos] = -1; }
            else
            {
               if (pricec<WTS[pos+1] && pricep<WTS[pos+1])
                     {  WTS[pos]=MathMin(WTS[pos+1],pricec+loss); trend[pos] = 1; }
               else
                  {
                     if (pricec>WTS[pos+1])
                           { WTS[pos]=pricec-loss; trend[pos] = -1; }
                     else  { WTS[pos]=pricec+loss; trend[pos] =  1; }
                  }
            }
  
         if (trend[pos] != trend[pos+1])
         {
            if (trend[pos]==-1) arrUp[pos] = WTS[pos]-iATR(NULL, 0, 10, pos)/2;
            if (trend[pos]== 1) arrDn[pos] = WTS[pos]+iATR(NULL, 0, 10, pos)/2;
         }            
         if (trend[pos] == -1) PlotPoint(pos,WTSDna,WTSDnb,WTS);
   } 
   
   //
   //
   //
   //
   //
   
   if (alertsOn)
   {
      if (alertsOnCurrent)
            int whichBar = 0;
       else     whichBar = 1; 
      if (arrUp[whichBar+1] == EMPTY_VALUE && arrUp[whichBar] != EMPTY_VALUE) doAlert(whichBar,"Buy");
      if (arrDn[whichBar+1] == EMPTY_VALUE && arrDn[whichBar] != EMPTY_VALUE) doAlert(whichBar,"Sell");
   }
   return(0);
}

//-------------------------------------------------------------------
//                                                                  
//-------------------------------------------------------------------
//
//
//
//
//

void doAlert(int forBar, string doWhat)
{
   static string   previousAlert="nothing";
   static datetime previousTime;
   string message;
   
      if (previousAlert != doWhat || previousTime != Time[forBar]) {
          previousAlert  = doWhat;
          previousTime   = Time[forBar];

          //
          //
          //
          //
          //

           message =  StringConcatenate(Symbol()," at ",TimeToStr(TimeLocal(),TIME_SECONDS)," Wilders_Trailing_Stop ",doWhat);
             if (alertsMessage) Alert(message);
             if (alertsNotify)  SendNotification(message);
             if (alertsEmail)   SendMail(StringConcatenate(Symbol(), Period(), " Wilders_Trailing_Stop "),message);
             if (alertsSound)   PlaySound("alert2.wav");
      }
}

//-------------------------------------------------------------------
//                                                                  
//-------------------------------------------------------------------
//
//
//
//
//

void CleanPoint(int i,double& first[],double& second[])
{
   if ((second[i]  != EMPTY_VALUE) && (second[i+1] != EMPTY_VALUE))
        second[i+1] = EMPTY_VALUE;
   else
      if ((first[i] != EMPTY_VALUE) && (first[i+1] != EMPTY_VALUE) && (first[i+2] == EMPTY_VALUE))
          first[i+1] = EMPTY_VALUE;
}
void PlotPoint(int i,double& first[],double& second[],double& from[])
{
   if (first[i+1] == EMPTY_VALUE)
      if (first[i+2] == EMPTY_VALUE) 
            { first[i]  = from[i]; first[i+1]  = from[i+1]; second[i] = EMPTY_VALUE; }
      else  { second[i] = from[i]; second[i+1] = from[i+1]; first[i]  = EMPTY_VALUE; }
   else     { first[i]  = from[i];                          second[i] = EMPTY_VALUE; }
}