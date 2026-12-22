#property copyright "Personalized for HAMA PAD Approach - Copyright © 2009"
#property link      "http://www.forex-station.com"

#property indicator_chart_window
#property indicator_buffers 6
#property indicator_color1 clrRed
#property indicator_color2 clrRoyalBlue
#property indicator_color3 clrRed
#property indicator_color4 clrRoyalBlue
#property indicator_color5 clrRoyalBlue
#property indicator_color6 clrRed
#property strict

extern int       MaPeriod         = 20;           // Hama ma period
extern bool      alertsOn         = false;        // Turn alerts on?
extern bool      alertsOnCurrent  = true;         // Alerts on current (still opened) bar?
extern bool      alertsMessage    = true;         // Alerts should show pop-up message?
extern bool      alertsSound      = false;        // Alerts should play alert sound?
extern bool      alertsNotify     = false;        // Alerts should send push notification?
extern bool      alertsEmail      = false;        // Alerts should send email?
extern string    soundFile        = "alert2.wav"; // Alerts sound file to use

//template code start1
extern string             button_note1          = "------------------------------";
extern ENUM_BASE_CORNER   btn_corner            = CORNER_LEFT_LOWER; // chart btn_corner for anchoring
extern string             btn_text              = "Hama";
extern string             btn_Font              = "Impact";
extern int                btn_FontSize          = 10;                             //btn__font size
extern color              btn_text_ON_color     = clrWhite;
extern color              btn_text_OFF_color    = C'120,120,120';
extern color              btn_background_color  = clrDarkRed;
extern color              btn_border_color      = clrBlack;
extern int                button_x              = 20;                                     //btn__x
extern int                button_y              = 20;                                     //btn__y
extern int                btn_Width             = 60;                                 //btn__width
extern int                btn_Height            = 20;                                //btn__height
extern string             UniqueButtonID        = "HamaSystem1";
extern string             button_note2          = "------------------------------";

bool                      show_data             = true;
string IndicatorName, IndicatorObjPrefix;
//template code end1
double buf0[], buf1[], buf2[], buf3[], buf4[], buf5[],trend[];
int candlewidth=1;
//+------------------------------------------------------------------------------------------------------------------+
string GenerateIndicatorName(const string target) //don't change anything here
{
   string name = target;
   int try = 2;
   while (WindowFind(name) != -1)
   {
      name = target + " #" + IntegerToString(try++);
   }
   return name;
}
//+------------------------------------------------------------------------------------------------------------------+
string buttonId;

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

   IndicatorName = GenerateIndicatorName(btn_text);
   IndicatorObjPrefix = "__" + IndicatorName + "__";
   IndicatorShortName(IndicatorName);
   IndicatorDigits(Digits);
   
   double val;
   if (GlobalVariableGet(IndicatorName + "_visibility", val))
      show_data = val != 0;

   ChartSetInteger(ChartID(), CHART_EVENT_MOUSE_MOVE, 1);
   buttonId = IndicatorObjPrefix + UniqueButtonID;
   createButton(buttonId, btn_text, btn_Width, btn_Height, btn_Font, btn_FontSize, btn_background_color, btn_border_color, btn_text_ON_color);
   ObjectSetInteger(ChartID(), buttonId, OBJPROP_YDISTANCE, button_y);
   ObjectSetInteger(ChartID(), buttonId, OBJPROP_XDISTANCE, button_x);

// put init() here
   init2();
   return(INIT_SUCCEEDED);
}
//+------------------------------------------------------------------------------------------------------------------+
//don't change anything here
void createButton(string buttonID,string buttonText,int width,int height,string font,int fontSize,color bgColor,color borderColor,color txtColor)
{
      ObjectDelete    (ChartID(),buttonID);
      ObjectCreate    (ChartID(),buttonID,OBJ_BUTTON,0,0,0);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_COLOR,txtColor);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_BGCOLOR,bgColor);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_BORDER_COLOR,borderColor);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_XSIZE,width);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_YSIZE,height);
      ObjectSetString (ChartID(),buttonID,OBJPROP_FONT,font);
      ObjectSetString (ChartID(),buttonID,OBJPROP_TEXT,buttonText);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_FONTSIZE,fontSize);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_SELECTABLE,0);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_CORNER,btn_corner);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_HIDDEN,1);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_XDISTANCE,9999);
      ObjectSetInteger(ChartID(),buttonID,OBJPROP_YDISTANCE,9999);
}
//+------------------------------------------------------------------------------------------------------------------+
int deinit()
{
   ObjectsDeleteAll(ChartID(), IndicatorObjPrefix);

//put deinit() here
	return(0);
}
//+------------------------------------------------------------------------------------------------------------------+
//don't change anything here
bool recalc = true;

void handleButtonClicks()
{
   if (ObjectGetInteger(ChartID(), buttonId, OBJPROP_STATE))
   {
      ObjectSetInteger(ChartID(), buttonId, OBJPROP_STATE, false);
      show_data = !show_data;
      GlobalVariableSet(IndicatorName + "_visibility", show_data ? 1.0 : 0.0);
      recalc = true;
      start();
   }
}
//+------------------------------------------------------------------------------------------------------------------+
void OnChartEvent(const int id, //don't change anything here
                  const long &lparam,
                  const double &dparam,
                  const string &sparam)
{
   handleButtonClicks();
}
//+------------------------------------------------------------------------------------------------------------------+
int start()
{
   handleButtonClicks();
   recalc = false;
   //put start () here
   if(ChartGetInteger(0,CHART_SCALE) != candlewidth)
      OnInit();   
   start2();
   
      if (show_data)
         {
           ObjectSetInteger(ChartID(),buttonId,OBJPROP_COLOR,btn_text_ON_color);
           for (int i=0; i<indicator_buffers; i++) SetIndexStyle(i,DRAW_LINE);
           SetIndexStyle(0,DRAW_HISTOGRAM);
           SetIndexStyle(1,DRAW_HISTOGRAM);
           SetIndexStyle(2,DRAW_HISTOGRAM); 
           SetIndexStyle(3,DRAW_HISTOGRAM); 
           SetIndexStyle(4,DRAW_LINE);
           SetIndexStyle(5,DRAW_LINE);
         }
      else
         {
           ObjectSetInteger(ChartID(),buttonId,OBJPROP_COLOR,btn_text_OFF_color);
           for (int banzai2=0; banzai2<indicator_buffers; banzai2++)
               SetIndexStyle(banzai2,DRAW_NONE);
         }
   return(0);
}
//+------------------------------------------------------------------------------------------------------------------+
int init2()
{
   for (int i=0; i<indicator_buffers; i++) SetIndexStyle(i,DRAW_LINE);
   IndicatorBuffers(7);
   SetIndexBuffer(0, buf0);  SetIndexStyle(0,DRAW_HISTOGRAM, 0, candlewidth);
   SetIndexBuffer(1, buf1);  SetIndexStyle(1,DRAW_HISTOGRAM, 0, candlewidth);
   SetIndexBuffer(2, buf2);  SetIndexStyle(2,DRAW_HISTOGRAM, STYLE_SOLID, 1); 
   SetIndexBuffer(3, buf3);  SetIndexStyle(3,DRAW_HISTOGRAM, STYLE_SOLID, 1); 
   SetIndexBuffer(4, buf4);  SetIndexStyle(4,DRAW_LINE, STYLE_SOLID, 0);
   SetIndexBuffer(5, buf5);  SetIndexStyle(5,DRAW_LINE, STYLE_SOLID, 0);
   SetIndexBuffer(6, trend);
return(0);
}

int start2()  
{
   int counted_bars=IndicatorCounted();
      if(counted_bars<0) return(-1);
      if(counted_bars>0) counted_bars--;
   int limit=fmin(Bars-counted_bars,Bars-1);

   //
   //
   //
   //
   //
   for(int pos=limit; pos>=0; pos--)
   {
   
      double maOpen  = iMA(NULL,0,MaPeriod,0,MODE_EMA,PRICE_OPEN, pos);
      double maClose = iMA(NULL,0,MaPeriod,0,MODE_EMA,PRICE_CLOSE,pos);
      double maLow   = iMA(NULL,0,MaPeriod,0,MODE_EMA,PRICE_LOW,  pos);
      double maHigh  = iMA(NULL,0,MaPeriod,0,MODE_EMA,PRICE_HIGH, pos);
           buf4[pos] = iMA(NULL,0,MaPeriod,0,MODE_EMA,PRICE_HIGH, pos);
           buf5[pos] = iMA(NULL,0,MaPeriod,0,MODE_EMA,PRICE_LOW,  pos);

      double haOpen  = (pos<Bars-1) ? (buf0[pos+1]+buf1[pos+1])/2.0 : maOpen;
      double haClose = (maOpen+maHigh+maLow+maClose)/4;
      
      if (haOpen<haClose) { buf2[pos]=Low[pos];  buf3[pos]=High[pos]; } 
      else                { buf2[pos]=High[pos]; buf3[pos]=Low[pos];  } 
                            buf0[pos]=haOpen;
                            buf1[pos]=haClose;   
      trend[pos]  = (pos<Bars-1) ? (buf0[pos]<buf1[pos]) ? 1 : (buf0[pos]>buf1[pos]) ? -1 : trend[pos+1] : 0;
   }
   if (alertsOn)
   {
      int whichBar = 1; if (alertsOnCurrent) whichBar = 0;
      static datetime time1 = 0;
      static string   mess1 = "";
      if (trend[whichBar] != trend[whichBar+1])
      {
         if (trend[whichBar] ==  1) doAlert(time1,mess1,whichBar," trend changed to up");
         if (trend[whichBar] == -1) doAlert(time1,mess1,whichBar," trend changed to down");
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

        message =  StringConcatenate(Symbol()," at ",TimeToStr(TimeLocal(),TIME_SECONDS)," HAMA ",doWhat);
          if (alertsMessage) Alert(message);
          if (alertsNotify)  SendNotification(message);
          if (alertsEmail)   SendMail(StringConcatenate(Symbol()," HAMA "),message);
          if (alertsSound)   PlaySound(soundFile);
   }
}
