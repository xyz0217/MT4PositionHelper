//+------------------------------------------------------------------+
//|                           Kaufman Adaptive ma bands with signals |
//+------------------------------------------------------------------+
#property copyright "www.forex-station.com"
#property link      "www.forex-station.com"

#property indicator_chart_window
#property indicator_buffers 8
#property indicator_color1  clrDarkViolet
#property indicator_color2  clrDodgerBlue
#property indicator_color3  clrOrangeRed
#property indicator_color4  clrSilver
#property indicator_color5  clrAqua        // 'line'  (inner BB upper band)
#property indicator_color6  clrAqua        // 'line'  (inner BB lower band)
#property indicator_color7  clrMagenta     // 'line'  (outer BB upper band)
#property indicator_color8  clrMagenta     // 'line'  (outer BB lower band)

//
//
//
//
//

enum enCalcType
{
   st_sam, // Custom standard deviation - with sample correction
   st_nos  // Custom standard deviation - without sample correction
};

extern int                AmaPeriod       = 10;
extern ENUM_APPLIED_PRICE AmaPrice        = PRICE_CLOSE;
extern int                Nfast           = 2;
extern int                Nslow           = 30;
extern double             GCoeff          = 2.0;
extern double             dK              = 2.0; 
extern enCalcType         DevType         = st_sam;             // Deviation calculation type
extern bool               InnerBandsOn    = true;
extern double             BandsDevInn     = 1.0;
extern bool               OuterBandsOn    = true;
extern double             BandsDevOut     = 2.0;
extern bool               alertsOn        = true;               // Turn alerts on?
extern bool               alertsOnCurrent = false;              // Alerts on current (still opened) bar?
extern bool               alertsMessage   = true;               // Alerts showing a pop-up message?
extern bool               alertsPushNotif = false;              // Alerts sending a push notification?
extern bool               alertsSound     = false;              // Alerts playing sound?
extern bool               alertsEmail     = false;              // Alerts sending email?
extern string             soundFile       = "alert2.wav";       // Alerts Sound File to use

double kAMA[],kAMAupsig[],kAMAdnsig[],kAMAnusig[],Iub[],Ilb[],Oub[],Olb[],diff[],trend[],fastend,slowend;

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
//
//
//
//
//

int init()
{
   IndicatorBuffers(10);
   SetIndexBuffer(0,kAMA);
   SetIndexBuffer(1,kAMAupsig); SetIndexStyle(1,DRAW_ARROW); SetIndexArrow(1,225);
   SetIndexBuffer(2,kAMAdnsig); SetIndexStyle(2,DRAW_ARROW); SetIndexArrow(2,226);
   SetIndexBuffer(3,kAMAnusig); SetIndexStyle(3,DRAW_ARROW); SetIndexArrow(3,251);
   SetIndexBuffer(4,Iub);       SetIndexStyle(4,InnerBandsOn ? DRAW_LINE  :  DRAW_NONE);
   SetIndexBuffer(5,Ilb);       SetIndexStyle(5,InnerBandsOn ? DRAW_LINE  :  DRAW_NONE);
   SetIndexBuffer(6,Oub);       SetIndexStyle(6,OuterBandsOn ? DRAW_LINE  :  DRAW_NONE);
   SetIndexBuffer(7,Olb);       SetIndexStyle(7,OuterBandsOn ? DRAW_LINE  :  DRAW_NONE);
   SetIndexBuffer(8,diff);
   SetIndexBuffer(9,trend);
 
   fastend   = (2.0 /(Nfast + 1));
   slowend   = (2.0 /(Nslow + 1));
 
   IndicatorShortName("Kaufman AMA signals ("+AmaPeriod+")");
   return(0);
}
int deinit(){ return(0);}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
//
//
//
//
//

int start()
{
   int counted_bars=IndicatorCounted();
      if(counted_bars<0) return(-1);
      if(counted_bars>0) counted_bars--;
           int limit=MathMin(Bars-counted_bars,Bars-1);

   //
   //
   //
   //
   //
   
   for(int i=limit; i>=0; i--)
   {
      double price = iMA(NULL,0,1,0,MODE_SMA,AmaPrice,i);

         if (i > Bars-AmaPeriod) { kAMA[i] = price; continue; }
   
         //
         //
         //
         //
         //
   
         double efratio = 1.00;
         double noise   = 0.00;
         double smooth;
         double signal;
             signal  = fabs(price-iMA(NULL,0,1,0,MODE_SMA,AmaPrice,i+AmaPeriod));
             diff[i] = fabs(price-iMA(NULL,0,1,0,MODE_SMA,AmaPrice,i+1));
             for (int k=0;k<AmaPeriod;k++) noise += diff[i+k];

          //
          //
          //
          //
          //

          if (noise != 0) efratio = signal/noise;
                          smooth  = pow(efratio*(fastend-slowend)+slowend,GCoeff);
                          kAMA[i] = kAMA[i+1] + smooth*(price-kAMA[i+1]);
                          double std = iDeviation(price,AmaPeriod,DevType==st_sam,i,Bars);
                          Iub[i] = kAMA[i] + std*BandsDevInn;
                          Ilb[i] = kAMA[i] - std*BandsDevInn;
                          Oub[i] = kAMA[i] + std*BandsDevOut;
                          Olb[i] = kAMA[i] - std*BandsDevOut;   

          //
          //
          //
          //
          //
                                    
         kAMAupsig[i] = EMPTY_VALUE;
         kAMAdnsig[i] = EMPTY_VALUE;
         kAMAnusig[i] = EMPTY_VALUE;
         double ddK = kAMA[i] - kAMA[i+1];
         trend[i] = 0;
               if ((fabs(ddK)) > (dK*Point) && (ddK > 0))                     
               {
                  kAMAupsig[i] = kAMA[i];
                  kAMAdnsig[i] = EMPTY_VALUE;
                  kAMAnusig[i] = EMPTY_VALUE;
                  trend[i] = 1;
               }
               else if ((fabs(ddK)) > (dK*Point) && (ddK < 0))                      
               {
                  kAMAupsig[i] = EMPTY_VALUE;
                  kAMAdnsig[i] = kAMA[i];
                  kAMAnusig[i] = EMPTY_VALUE;
                  trend[i] =-1;
               }
               else
               {
                  kAMAupsig[i] = EMPTY_VALUE;
                  kAMAdnsig[i] = EMPTY_VALUE;
                  kAMAnusig[i] = kAMA[i];  
                  trend[i] = 0;
               }                  
   }

   //
   //
   //
   //
   //
      
   if (alertsOn)
   {
      int whichBar = 1; if (alertsOnCurrent) whichBar = 0; 
      static datetime time1 = 0;
      static string   mess1 = "";
      if (trend[whichBar] != trend[whichBar+1])
      {
         if (trend[whichBar] == 1) doAlert(time1,mess1,whichBar,"buy");
         if (trend[whichBar] ==-1) doAlert(time1,mess1,whichBar,"sell");
         if (trend[whichBar] == 0) doAlert(time1,mess1,whichBar,"wait"); 
      }         
    }
return(0);
}


//
//
//
//
//

void doAlert(datetime& previousTime, string& previousAlert, int forBar, string doWhat)
{
   string message;
   
   if (previousAlert != doWhat || previousTime != Time[forBar]) {
       previousAlert  = doWhat;
       previousTime   = Time[forBar];
       
       //
       //
       //
       //
       //

       message = timeFrameToString(_Period)+" "+_Symbol+" at "+TimeToStr(TimeLocal(),TIME_SECONDS)+" AMA bands "+doWhat;
          if (alertsMessage)    Alert(message);
          if (alertsPushNotif)  SendNotification(message);
          if (alertsEmail)      SendMail(_Symbol+" AMA bands ",message);
          if (alertsSound)      PlaySound(soundFile);
      }
}


//------------------------------------------------------------------
//                                                                  
//------------------------------------------------------------------
// 
//
//
//
//

#define _devInstances 1
double workDev[][_devInstances];
double iDeviation(double values, int length, bool isSample, int i, int bars, int instanceNo=0)
{
   if (ArrayRange(workDev,0)!=bars) ArrayResize(workDev,bars); i=bars-i-1; workDev[i][instanceNo] = values;
                 
   //
   //
   //
   //
   //
   
      double oldMean   = values;
      double newMean   = values;
      double squares   = 0; int k;
      for (k=1; k<length && (i-k)>=0; k++)
      {
         newMean  = (workDev[i-k][instanceNo]-oldMean)/(k+1)+oldMean;
         squares += (workDev[i-k][instanceNo]-oldMean)*(workDev[i-k][instanceNo]-newMean);
         oldMean  = newMean;
      }
      return(MathSqrt(squares/fmax(k-isSample,1)));
}

//
//
//
//
//

string sTfTable[] = {"M1","M5","M15","M30","H1","H4","D1","W1","MN"};
int    iTfTable[] = {1,5,15,30,60,240,1440,10080,43200};

string timeFrameToString(int tf)
{
   for (int i=ArraySize(iTfTable)-1; i>=0; i--) 
         if (tf==iTfTable[i]) return(sTfTable[i]);
                              return("");
}