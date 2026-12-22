//-----------------------------------------------------------------
//-----------------------------------------------------------------
#property copyright "www.forex-station.com"
#property link      "www.forex-station.com"

#property indicator_separate_window
#property indicator_buffers 2
#property indicator_minimum 0
#property indicator_maximum 1

extern ENUM_TIMEFRAMES    TimeFrame           = PERIOD_CURRENT;       // Time frame
extern ENUM_APPLIED_PRICE Price               = PRICE_WEIGHTED;       // Price to use
extern double             K                   = 1;                    // Filter
extern double             Sharpness           = 1;                    // Sharpness
input int                 HistoWidth          = 3;                    // Histogram bars width
input color               UpHistoColor        = clrLimeGreen;         // Up histogram color
input color               DnHistoColor        = clrRed;               // Down histogram color
input bool                alertsOn            = false;                // Alerts on true/false?
input bool                alertsOnCurrent     = true;                 // Alerts on still opened bar true/false?
input bool                alertsMessage       = true;                 // Alerts pop-up message true/false?
input bool                alertsSound         = false;                // Alerts sound true/false?
input bool                alertsNotify        = false;                // Alerts push notification true/false?
input bool                alertsEmail         = false;                // Alerts email true/false?
input string              soundFile           = "alert2.wav";         // Sound file

double val[],valda[],valdb[],state[],vel[],count[];
string indicatorFileName;
#define _mtfCall(_buff,_ind) iCustom(NULL,TimeFrame,indicatorFileName,PERIOD_CURRENT,Price,K,Sharpness,HistoWidth,UpHistoColor,DnHistoColor,alertsOn,alertsOnCurrent,alertsMessage,alertsSound,alertsNotify,alertsEmail,soundFile,_buff,_ind)

//------------------------------------------------------------------
//
//------------------------------------------------------------------
//
//
//
//
//

int init()
{
   IndicatorBuffers(6);
   SetIndexBuffer(0,valda); SetIndexStyle(0, DRAW_HISTOGRAM,EMPTY,HistoWidth,UpHistoColor);
   SetIndexBuffer(1,valdb); SetIndexStyle(1, DRAW_HISTOGRAM,EMPTY,HistoWidth,DnHistoColor);
   SetIndexBuffer(2,vel);
   SetIndexBuffer(3,state);
   SetIndexBuffer(4,val);
   SetIndexBuffer(5,count);
   
   indicatorFileName = WindowExpertName();
   TimeFrame         = fmax(TimeFrame,_Period);
   
   IndicatorShortName(timeFrameToString(TimeFrame)+" Kalman filter velocity");
return(0);
}
int start()
{
   int i,counted_bars = IndicatorCounted();
      if(counted_bars < 0) return(-1);
      if(counted_bars > 0) counted_bars--;
           int limit = fmin(Bars-counted_bars,Bars-1); count[0] = limit;
            if (TimeFrame != _Period)
            {
               limit = (int)fmax(limit,fmin(Bars-1,_mtfCall(5,0)*TimeFrame/Period()));
               for (i=limit; i>=0; i--)
               {
                  int y = iBarShift(NULL,TimeFrame,Time[i]);
                     valda[i] = _mtfCall(0,y);
                     valdb[i] = _mtfCall(1,y);
               }
   return(0);
   }
           
   //
   //
   //
   //
   //
   
 	for(i = limit; i>=0; i--) 
 	{
      double price = iMA(NULL,0,1,0,MODE_SMA,Price,i);
      if (i>=(Bars-1)) { vel[i] = 0; val[i] = price; continue; }
         double distance   = price - val[i+1];
         double error      = val[i+1] + distance * sqrt(Sharpness*K/100);
                  vel[i]   = vel[i+1] + distance*K/100;
                  val[i]   = error+vel[i];
                  state[i] = (i<Bars-1) ? (vel[i]>0)  ? 1 : (vel[i]<0)  ? -1 : state[i+1] : 0;  
                  valda[i] = (state[i] == 1) ? 1 : EMPTY_VALUE;
                  valdb[i] = (state[i] ==-1) ? 1 : EMPTY_VALUE;                  
   }
   
   //
   //
   //
   //
   //
   
   if (alertsOn)
   {
      int whichBar = 1; if (alertsOnCurrent) whichBar = 0; 
      if (state[whichBar] != state[whichBar+1])
      {
        if (state[whichBar] ==  1) doAlert(whichBar," crossing zero up");
        if (state[whichBar] == -1) doAlert(whichBar," crossing zero down");
      }
   }
return(0);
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
       
       message = timeFrameToString(_Period)+" "+Symbol()+" at "+TimeToStr(TimeLocal(),TIME_SECONDS)+" Kalman "+doWhat;
          if (alertsMessage) Alert(message);
          if (alertsNotify)  SendNotification(message);
          if (alertsEmail)   SendMail(_Symbol+" Kalman ",message);
          if (alertsSound)   PlaySound(soundFile);
       
   }
}

