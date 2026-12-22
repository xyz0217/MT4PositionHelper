//+------------------------------------------------------------------+
//|                                      Heiken Ashi Ma Smoothed.mq4 |
//+------------------------------------------------------------------+
//|                                                      mod by Raff |
//|                                               2009 mod by mladen |
//|                                              tools made it lines |
//+------------------------------------------------------------------+
#property copyright ""
#property link      ""

#property indicator_chart_window
#property indicator_buffers 4   
#property indicator_color1  Pink
#property indicator_color2  SkyBlue
#property indicator_color3  Yellow 
#property indicator_color4  Red   


//
//
//
//
//

extern ENUM_TIMEFRAMES TimeFrame       = PERIOD_CURRENT;   // Time frame
extern int             MaPeriod        = 5;
extern ENUM_MA_METHOD  MaMetod         = 2;
extern int             Step            = 1;
extern bool            BetterFormula   = true;
extern bool            alertsOn        = false;
extern bool            alertsOnCurrent = false;
extern bool            alertsMessage   = true;
extern bool            alertsSound     = true;
extern bool            alertsNotify    = false;
extern bool            alertsEmail     = false;
extern string          soundFile       = "alert2.wav";
extern bool            ShowArrows      = true;
extern int             arrowSize       = 1;
extern int             uparrowCode     = 233;
extern int             dnarrowCode     = 234;
input bool             ArrowOnFirst    = false;
input bool             Interpolate     = true;             // Interpolate in multi time frame mode?

//
//
//
//
//

double Buffer1[];
double Buffer2[];
double arrowUp[];
double arrowDn[];
double Buffer3[];
double Buffer4[];
double trend[],count[];
string indicatorFileName; 
#define _mtfCall(_buf,_ind) iCustom(NULL,TimeFrame,indicatorFileName,0,MaPeriod,MaMetod,Step,BetterFormula,alertsOn,alertsOnCurrent,alertsMessage,alertsSound,alertsNotify,alertsEmail,soundFile,ShowArrows,arrowSize,uparrowCode,dnarrowCode,ArrowOnFirst,_buf,_ind)

//+------------------------------------------------------------------+
//|                                                                  |
//|------------------------------------------------------------------|
//
//
//
//
//

int init()
{
   IndicatorBuffers(8);   
   SetIndexBuffer(0,Buffer3); 
   SetIndexBuffer(1,Buffer4); 
   SetIndexBuffer(2,arrowUp);   
   SetIndexBuffer(3,arrowDn);     
   SetIndexBuffer(4,Buffer1); 
   SetIndexBuffer(5,Buffer2); 
   SetIndexBuffer(6,trend);
   SetIndexBuffer(7,count);
   
   IndicatorDigits(_Digits);
   if (ShowArrows)
   {
     SetIndexStyle(2,DRAW_ARROW,0,arrowSize); SetIndexArrow(2,uparrowCode);
     SetIndexStyle(3,DRAW_ARROW,0,arrowSize); SetIndexArrow(3,dnarrowCode);   
   }
   else
   {
     SetIndexStyle(2,DRAW_NONE);
     SetIndexStyle(3,DRAW_NONE);
   }  
   indicatorFileName = WindowExpertName();
   TimeFrame         = MathMax(TimeFrame,_Period);     

return(0);
}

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
   int    counted_bars=IndicatorCounted();
   int    pos,limit;

   if(counted_bars<0) return(-1);
   if(counted_bars>0) counted_bars--;
         limit=MathMin(Bars-counted_bars,Bars-1);
         int pointModifier = 1;if (_Digits==3 || _Digits==5) pointModifier = 10; count[0] = limit;
       if (TimeFrame != _Period)
       {
          limit = (int)fmax(limit,fmin(Bars-1,_mtfCall(7,0)*TimeFrame/_Period));
          for (int i=limit; i>=0; i--)
          {
             int y = iBarShift(NULL,TimeFrame,Time[i]);
             int x = y;
             if (ArrowOnFirst)
                   {  if (i<Bars-1) x = iBarShift(NULL,TimeFrame,Time[i+1]);               }
             else  {  if (i>0)      x = iBarShift(NULL,TimeFrame,Time[i-1]); else x = -1;  }
                Buffer3[i] = _mtfCall(0,y);
                Buffer4[i] = _mtfCall(1,y);
                arrowUp[i] = arrowDn[i] = EMPTY_VALUE;
                if (x!=y)
                {
                   arrowUp[i] = _mtfCall(2,y);
                   arrowDn[i] = _mtfCall(3,y);
                }
                     
                //
                //
                //

                 if (!Interpolate || (i>0 && y==iBarShift(NULL,TimeFrame,Time[i-1]))) continue;
                 #define _interpolate(_buff) _buff[i+k] = _buff[i]+(_buff[i+n]-_buff[i])*k/n
                  int n,k; datetime itime = iTime(NULL,TimeFrame,y);
                     for(n = 1; (i+n)<Bars && Time[i+n]>=itime; n++) continue;	
                     for(k = 1; (k<n) && (i+n)<Bars && (i+k)<Bars; k++)
                     {
                                 _interpolate(Buffer3); 
                                 _interpolate(Buffer4); 
                      }               
             }
   return(0);
   }             
          
   //
   //
   //
   //
   //
   
   for(pos=limit; pos >= 0; pos--)
   {
      double maOpen  = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_OPEN ,pos);
      double maClose = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_CLOSE,pos);
      double maLow   = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_LOW  ,pos);
      double maHigh  = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_HIGH ,pos);
      
      //
      //
      //
      //
      //
        
      if (BetterFormula) {
         if (maHigh!=maLow)
            double haClose = (maOpen+maClose)/2+(((maClose-maOpen)/(maHigh-maLow))*MathAbs((maClose-maOpen)/2));
         else      haClose = (maOpen+maClose)/2; }
         else      haClose = (maOpen+maHigh+maLow+maClose)/4;
            double haOpen  = (Buffer3[pos+1]+Buffer4[pos+1])/2;
            double haHigh  = MathMax(maHigh, MathMax(haOpen,haClose));
            double haLow   = MathMin(maLow,  MathMin(haOpen,haClose));

      if (haOpen<haClose) { Buffer1[pos]=haLow;  Buffer2[pos]=haHigh; } 
      else                { Buffer1[pos]=haHigh; Buffer2[pos]=haLow;  } 
                              Buffer3[pos]=haOpen;
                              Buffer4[pos]=haClose;
      
       //
       //
       //
       //
       //

       if (Step>0)
       {
         if(MathAbs(Buffer1[pos]-Buffer1[pos+1]) < Step*pointModifier*Point) Buffer1[pos]=Buffer1[pos+1];
         if(MathAbs(Buffer2[pos]-Buffer2[pos+1]) < Step*pointModifier*Point) Buffer2[pos]=Buffer2[pos+1];
         if(MathAbs(Buffer3[pos]-Buffer3[pos+1]) < Step*pointModifier*Point) Buffer3[pos]=Buffer3[pos+1];
         if(MathAbs(Buffer4[pos]-Buffer4[pos+1]) < Step*pointModifier*Point) Buffer4[pos]=Buffer4[pos+1];
       }         
       trend[pos] = trend[pos+1];
          if (Buffer3[pos] < Buffer4[pos]) trend[pos] =  1;
          if (Buffer3[pos] > Buffer4[pos]) trend[pos] = -1;  
          
          //
          //
          //
          //
          //
      
          arrowUp[pos] = EMPTY_VALUE;
          arrowDn[pos] = EMPTY_VALUE;
          if (trend[pos]!= trend[pos+1])
          if (trend[pos] == 1)
                arrowUp[pos] = Buffer3[pos] - iATR(NULL,0,20,pos)/2.0;
          else  arrowDn[pos] = Buffer4[pos] + iATR(NULL,0,20,pos)/2.0;  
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
      if (trend[whichBar] != trend[whichBar+1])
      if (trend[whichBar] == 1)
            doAlert("crossing up");
      else  doAlert("crossing down");       
    }
return(0);
}

//
//
//
//
//

//------------------------------------------------------------------
//
//------------------------------------------------------------------
//
//
//
//
//

void doAlert(string doWhat)
{
   static string   previousAlert="nothing";
   static datetime previousTime;
   string message;
   
       if (previousAlert != doWhat || previousTime != Time[0]) {
           previousAlert  = doWhat;
           previousTime   = Time[0];

       //
       //
       //
       //
       //

       message =  StringConcatenate(Symbol()," at ",TimeToStr(TimeLocal(),TIME_SECONDS)," Heiken Ashi Smoothed Lines ",doWhat);
             if (alertsMessage) Alert(message);
             if (alertsNotify)  SendNotification(message);
             if (alertsEmail)   SendMail(StringConcatenate(Symbol()," Heiken Ashi Smoothed Lines  "),message);
             if (alertsSound)   PlaySound(soundFile);
   }
}

//+-------------------------------------------------------------------
//|                                                                  
//+-------------------------------------------------------------------

string sTfTable[] = {"M1","M5","M15","M30","H1","H4","D1","W1","MN"};
int    iTfTable[] = {1,5,15,30,60,240,1440,10080,43200};

string timeFrameToString(int tf)
{
   for (int i=ArraySize(iTfTable)-1; i>=0; i--) 
         if (tf==iTfTable[i]) return(sTfTable[i]);
                              return("");
}



