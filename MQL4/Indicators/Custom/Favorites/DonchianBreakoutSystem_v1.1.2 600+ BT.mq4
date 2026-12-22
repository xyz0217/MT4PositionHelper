// https://forex-station.com/viewtopic.php?p=1295478806#p1295478806 //button code1
// https://forex-station.com/viewtopic.php?p=1295478883#p1295478883 //button code2
//+------------------------------------------------------------------+
//|                           DonchianBreakoutSystem_v1.1.2 600+.mq4 |
//|                                Copyright © 2017, TrendLaboratory |
//|            http://finance.groups.yahoo.com/group/TrendLaboratory |
//|                                   E-mail: igorad2003@yahoo.co.uk |
//+------------------------------------------------------------------+
#property copyright "Copyright © 2017, TrendLaboratory"
#property link      "http://finance.groups.yahoo.com/group/TrendLaboratory"
#property link      "http://newdigital-world.com/forum.php"

//---- indicator settings
#property indicator_chart_window
#property indicator_buffers 6
#property indicator_color1 clrLimeGreen
#property indicator_color2 clrCoral
#property indicator_color3 clrGreen
#property indicator_color4 clrFireBrick

#property indicator_color5 clrLimeGreen
#property indicator_color6 clrCoral


enum ENUM_PRICE
{
   close,               // Close
   median,              // Median
   typical,             // Typical
   weightedClose,       // Weighted Close
   heikenAshiClose,     // Heiken Ashi Close
   heikenAshiMedian,    // Heiken Ashi Median
   heikenAshiTypical,   // Heiken Ashi Typical
   heikenAshiWeighted   // Heiken Ashi Weighted Close   
};

//---- indicator parameters
input string      UniqueName           = "DonchianBrk";
input ENUM_PRICE  Price                = heikenAshiClose;
input int         ChannelPeriod        =        5;
input int         MaxChannelPeriod     =       30;
input double      Margin               =        0;
input double      MinChannelWidth      =       10;  
input color       UpTrendColor         = clrDodgerBlue;   
input color       DnTrendColor         = clrLightCoral;
input bool        ShowFilledBoxes      =     true;
input bool        ShowChannel          =     true;
input string      ArrowStuffs          = "=== Arrow Stuffs ===";
input int         UpArrowCode          = 233;
input int         UpArrowSize          = 2;
input color       UpArrowColor         = clrLimeGreen;
input int         DownArrowCode        = 234;
input int         DownArrowSize        = 2;
input color       DownArrowColor       = clrRed;

input string      AnalysisSets         = "=== Trade Analysis ===";
input bool        ShowAnalysis         =     true;
input bool        ShowStatsComment     =     true;
input bool        ShowArrows           =     true;
input bool        ShowProfit           =     true;
input bool        ShowExits            =     true;
input color       WinColor             = clrLimeGreen;   
input color       LossColor            = clrTomato;

input string      alerts               = "==== Alerts & Emails: ====";
input bool        AlertOn              =    false;       //
input int         AlertShift           =        1;       // Alert Shift:0-current bar,1-previous bar
input int         SoundsNumber         =        5;       // Number of sounds after Signal
input int         SoundsPause          =        5;       // Pause in sec between sounds 
input string      UpTrendSound         = "alert.wav";
input string      DnTrendSound         = "alert2.wav";
input bool        EmailOn              =    false;       // 
input int         EmailsNumber         =        1;       //
input bool        PushNotificationOn   =    false;

//Forex-Station button template start41; copy and paste
extern string             button_note1_         = "------------------------------";
extern int                btn_Subwindow         = 0;                               // What window to put the button on.  If <0, the button will use the same sub-window as the indicator.
extern ENUM_BASE_CORNER   btn_corner            = CORNER_LEFT_UPPER;               // button corner on chart for anchoring
extern string             btn_text              = "DONCHIAN";                      // a button name
extern string             btn_Font              = "Arial";                         // button font name
extern int                btn_FontSize          = 9;                               // button font size               
extern color              btn_text_ON_color     = clrLime;                         // ON color when the button is turned on
extern color              btn_text_OFF_color    = clrRed;                          // OFF color when the button is turned off
extern color              btn_background_color  = clrDimGray;                      // background color of the button
extern color              btn_border_color      = clrBlack;                        // border color the button
extern int                button_x              = 20;                              // x coordinate of the button     
extern int                button_y              = 85;                              // y coordinate of the button     
extern int                btn_Width             = 80;                              // button width
extern int                btn_Height            = 20;                              // button height
extern string             UniqueButtonID        = "BreakOut";                      // Unique ID for each button        
extern string             button_note2          = "------------------------------";

bool show_data, recalc=false;
string IndicatorObjPrefix, buttonId;
//Forex-Station button template end41; copy and paste

//---- indicator buffers
double UpSignal[], DnSignal[], UpBand[], LoBand[], buyexit[], sellexit[], trend[], buycnt[], sellcnt[], pf[];


int      timeframe, buylosscnt[2], selllosscnt[2];
bool     buystop[2], sellstop[2];
double   _point, buyopen[], buyclose[], sellopen[], sellclose[], lobound, upbound, totbuyprofit[2], totsellprofit[2], totbuyloss[2], totsellloss[2];
datetime buyopentime[], buyclosetime[], sellopentime[], sellclosetime[], prevtime;
string   short_name, TF, IndicatorName;

//+------------------------------------------------------------------------------------------------------------------+
//Forex-Station button template start42; copy and paste
int OnInit()
{
   IndicatorDigits(Digits);
   IndicatorObjPrefix = "__" + btn_text + "__";
      
   // The leading "_" gives buttonId a *unique* prefix.  Furthermore, prepending the swin is usually unique unless >2+ of THIS indy are displayed in the SAME sub-window. (But, if >2 used, be sure to shift the buttonId position)
   buttonId = "_" + UniqueButtonID + IndicatorObjPrefix + "_BT_";
   if (ObjectFind(buttonId)<0) 
      createButton(buttonId, btn_text, btn_Width, btn_Height, btn_Font, btn_FontSize, btn_background_color, btn_border_color, btn_text_ON_color);
   ObjectSetInteger(0, buttonId, OBJPROP_YDISTANCE, button_y);
   ObjectSetInteger(0, buttonId, OBJPROP_XDISTANCE, button_x);

   OnInit2();

   show_data = ObjectGetInteger(0, buttonId, OBJPROP_STATE);
   
   if (show_data) ObjectSetInteger(0,buttonId,OBJPROP_COLOR,btn_text_ON_color); 
   else ObjectSetInteger(0,buttonId,OBJPROP_COLOR,btn_text_OFF_color);
   return(INIT_SUCCEEDED);
}
//+------------------------------------------------------------------------------------------------------------------+
void createButton(string buttonID,string buttonText,int width2,int height,string font,int fontSize,color bgColor,color borderColor,color txtColor)
{
      ObjectDelete    (0,buttonID);
      ObjectCreate    (0,buttonID,OBJ_BUTTON,btn_Subwindow,0,0);
      ObjectSetInteger(0,buttonID,OBJPROP_COLOR,txtColor);
      ObjectSetInteger(0,buttonID,OBJPROP_BGCOLOR,bgColor);
      ObjectSetInteger(0,buttonID,OBJPROP_BORDER_COLOR,borderColor);
      ObjectSetInteger(0,buttonID,OBJPROP_BORDER_TYPE,BORDER_RAISED);
      ObjectSetInteger(0,buttonID,OBJPROP_XSIZE,width2);
      ObjectSetInteger(0,buttonID,OBJPROP_YSIZE,height);
      ObjectSetString (0,buttonID,OBJPROP_FONT,font);
      ObjectSetString (0,buttonID,OBJPROP_TEXT,buttonText);
      ObjectSetInteger(0,buttonID,OBJPROP_FONTSIZE,fontSize);
      ObjectSetInteger(0,buttonID,OBJPROP_SELECTABLE,0);
      ObjectSetInteger(0,buttonID,OBJPROP_CORNER,btn_corner);
      ObjectSetInteger(0,buttonID,OBJPROP_HIDDEN,1);
      ObjectSetInteger(0,buttonID,OBJPROP_XDISTANCE,9999);
      ObjectSetInteger(0,buttonID,OBJPROP_YDISTANCE,9999);
      // Upon creation, set the initial state to "true" which is "on", so one will see the indicator by default
      ObjectSetInteger(0, buttonId, OBJPROP_STATE, true);
}
//+------------------------------------------------------------------------------------------------------------------+
void OnDeinit(const int reason) 
{
   // If just changing a TF', the button need not be deleted, therefore the 'OBJPROP_STATE' is also preserved.
   if(reason != REASON_CHARTCHANGE) ObjectDelete(buttonId);
   deinit2();
}
//+------------------------------------------------------------------------------------------------------------------+
void OnChartEvent(const int id, //don't change anything here
                  const long &lparam,
                  const double &dparam,
                  const string &sparam)
{
   // If another indy on the same chart has enabled events for create/delete/mouse-move, just skip this events up front because they aren't
   //    needed, AND in the worst case, this indy might cause MT4 to hang!!  Skipping the events seems to help, along with other (major) changes to the code below.
   if(id==CHARTEVENT_OBJECT_CREATE || id==CHARTEVENT_OBJECT_DELETE) return; // This appears to make this indy compatible with other programs that enabled CHART_EVENT_OBJECT_CREATE and/or CHART_EVENT_OBJECT_DELETE
   if(id==CHARTEVENT_MOUSE_MOVE    || id==CHARTEVENT_MOUSE_WHEEL)   return; // If this, or another program, enabled mouse-events, these are not needed below, so skip it unless actually needed. 

   if (id==CHARTEVENT_OBJECT_CLICK && sparam == buttonId)
   {
      show_data = ObjectGetInteger(0, buttonId, OBJPROP_STATE);
      
      if (show_data)
      {
         ObjectSetInteger(0,buttonId,OBJPROP_COLOR,btn_text_ON_color); 
         OnInit2();
         // Is it a problem to call 'start()' ??  Possibly it makes no difference, but now calling "mystart()" instead of "start()"; and "start()" simply runs "mystart()", so should be same as before.
         recalc=true;
         mystart();
      }
      else
      {
         ObjectSetInteger(0,buttonId,OBJPROP_COLOR,btn_text_OFF_color);
         for (int ForexStation=0; ForexStation<indicator_buffers; ForexStation++)
              SetIndexStyle(ForexStation,DRAW_NONE);
         deinit2();
      }
   }
}
//Forex-Station button template end42; copy and paste
//+------------------------------------------------------------------------------------------------------------------+
//+------------------------------------------------------------------+
//| Custom indicator initialization function                         |
//+------------------------------------------------------------------+
int OnInit2()
{
   timeframe = Period(); 
   TF = tf(timeframe);
  
   if(ShowChannel) int drawmode = DRAW_LINE; else drawmode = DRAW_NONE;
   IndicatorDigits(Digits);  
//---- drawing settings
   IndicatorBuffers(10);

   SetIndexBuffer(0,UpSignal); SetIndexStyle(0,DRAW_ARROW,EMPTY,UpArrowSize,UpArrowColor); SetIndexArrow(0,UpArrowCode);
   SetIndexBuffer(1,DnSignal); SetIndexStyle(1,DRAW_ARROW,EMPTY,DownArrowSize,DownArrowColor); SetIndexArrow(1,DownArrowCode);
   SetIndexBuffer(2,  UpBand); SetIndexStyle(2,drawmode  );
   SetIndexBuffer(3,  LoBand); SetIndexStyle(3,drawmode  );
   SetIndexBuffer(4, buyexit); SetIndexStyle(4,DRAW_ARROW); 
   SetIndexBuffer(5,sellexit); SetIndexStyle(5,DRAW_ARROW);
   SetIndexBuffer(6,   trend);
   SetIndexBuffer(7,  buycnt);
   SetIndexBuffer(8, sellcnt);
   SetIndexBuffer(9,      pf);
   
   int draw_begin = ChannelPeriod;
//---- 
   IndicatorName = WindowExpertName(); 
   short_name    = IndicatorName+"["+TF+"]("+ChannelPeriod+")";
   IndicatorShortName(short_name);
   SetIndexLabel(0,"UpTrend Signal");
   SetIndexLabel(1,"DnTrend Signal");
   SetIndexLabel(2,"Upper Band");
   SetIndexLabel(3,"Lower Band");
   
   
   SetIndexDrawBegin(0,draw_begin);
   SetIndexDrawBegin(1,draw_begin);
   SetIndexDrawBegin(2,draw_begin);
   SetIndexDrawBegin(3,draw_begin);
   
   
   SetIndexEmptyValue(4,0);
   SetIndexEmptyValue(5,0);
   SetIndexEmptyValue(7,0);
   SetIndexEmptyValue(8,0);
   
   _point = Point*MathPow(10,Digits%2);
//---- initialization done
   return(INIT_SUCCEEDED);
}
//+------------------------------------------------------------------+
//| Indicator deinitialization function                              |
//+------------------------------------------------------------------+
int deinit2() 
{
   Comment("");
   ObjectsDeleteAll(0,UniqueName);
   
   ChartRedraw();
   return(0);
}

//+------------------------------------------------------------------+
//| DonchianBreakoutSystem_v1.1.2 600+                                 |
//+------------------------------------------------------------------+
//+------------------------------------------------------------------------------------------------------------------+
int start() {return(mystart()); }
//+------------------------------------------------------------------------------------------------------------------+
int mystart()
  {
   if (show_data)
      {
   int   shift, limit, counted_bars = IndicatorCounted();
   double buyprofit, sellprofit;

        if(recalc) 
        {
           // If a button goes from off-to-on, everything must be recalculated.  The 'recalc' variable is used as a trigger to do this.
           counted_bars = 0;
           recalc=false;
        }
//---- 
   if(counted_bars > 0) limit = Bars - counted_bars - 1;
   if(counted_bars < 0) return(0);
   if(counted_bars < 1)
   { 
   limit = Bars - 1;   
      for(int i=limit;i>=0;i--) 
      {
      UpBand[i]   = EMPTY_VALUE; 
      LoBand[i]   = EMPTY_VALUE;
      UpSignal[i] = EMPTY_VALUE;
      DnSignal[i] = EMPTY_VALUE;
      buyexit[i]  = 0;
      sellexit[i] = 0;
      } 
   }   
     
   
   
   for(shift=limit; shift>=0; shift--)
   {
      if(Time[shift] != prevtime)
      {
      buystop[1]  = buystop[0];
      sellstop[1] = sellstop[0];
      prevtime    = Time[shift];    
      }
   
   
   int maxperiod = MaxChannelPeriod;
   int hhbar     = iHighest(NULL,0,MODE_HIGH,ChannelPeriod,shift);
   int llbar     = iLowest (NULL,0,MODE_LOW ,ChannelPeriod,shift);   
   double hh     = High[hhbar];
   double ll     = Low [llbar];
   double width  = (hh - ll)*(1 - 2*Margin);
  
   if(shift > Bars - maxperiod) continue;
      
      if(width < MinChannelWidth*_point)
      { 
         for(i=ChannelPeriod+1;i<=maxperiod;i++)  
         {
         hhbar = iHighest(NULL,0,MODE_HIGH,i,shift); 
         llbar = iLowest (NULL,0,MODE_LOW ,i,shift);
      
         hh = High[hhbar];
         ll = Low [llbar];
      
         width = (hh - ll)*(1 - 2*Margin);
         
            if(width >= MinChannelWidth*_point) break; 
            else
            { 
               if(i >= maxperiod && shift + i < Bars - 2) maxperiod = maxperiod + 1;
               else
               continue;
            }
         }
      }
           
   UpBand[shift] = hh - width*Margin;
   LoBand[shift] = ll + width*Margin;
   
   trend[shift] = trend[shift+1];
   
      if(priceWrapper(Price,shift) > UpBand[shift+1]) trend[shift] = 1;
      if(priceWrapper(Price,shift) < LoBand[shift+1]) trend[shift] =-1;
  
      
      
      if(trend[shift+1] != trend[shift+2])
      {
      if(trend[shift+1] > 0) {totsellprofit[1] = totsellprofit[0]; totsellloss[1] = totsellloss[0]; selllosscnt[1] = selllosscnt[0];}
      if(trend[shift+1] < 0) {totbuyprofit[1]  =  totbuyprofit[0]; totbuyloss[1]  =  totbuyloss[0]; buylosscnt[1]  = buylosscnt[0];}
      }
   
   
   UpSignal[shift]  = EMPTY_VALUE;
   DnSignal[shift]  = EMPTY_VALUE;
   buycnt[shift]    = buycnt[shift+1];
   sellcnt[shift]   = sellcnt[shift+1];
   buyexit[shift]   = 0;
   sellexit[shift]  = 0;
   buystop[0]       = buystop[1];
   sellstop[0]      = sellstop[1];   
   
   
      if(trend[shift] > 0)
      {
         if(trend[shift+1] <= 0) 
         {
         lobound  = MathMin(LoBand[llbar],LoBand[MathMax(llbar,shift+ChannelPeriod)]);
            
            if(UpBand[shift+1] > 0 && UpBand[shift+1] != EMPTY_VALUE && lobound > 0 && lobound != EMPTY_VALUE)
            {
            SetBox(UniqueName+" UpBox "+TimeToString(Time[shift]),0,Time[shift],UpBand[shift+1],Time[MathMax(llbar,shift+ChannelPeriod)],lobound,ShowFilledBoxes,clrNONE,1,UpTrendColor,1); 
            UpSignal[shift] = lobound;
               
               if(ShowAnalysis)
               {
               buycnt[shift] = buycnt[shift+1] + 1;
                
               ArrayResize(buyopen ,buycnt[shift]);
               ArrayResize(buyclose,buycnt[shift]);
               ArrayResize(buyopentime ,buycnt[shift]);
               ArrayResize(buyclosetime,buycnt[shift]);
               
               buyopen[(int)buycnt[shift]-1]     = Close[shift];
               buyopentime[(int)buycnt[shift]-1] = Time[shift];
               buyclose[(int)buycnt[shift]-1]    = buyopen[(int)buycnt[shift]-1];
               buystop[0] = false;
                 
                  if(ShowArrows) 
                  {
                  ObjectDelete(UniqueName+" BuyOpen "+DoubleToStr(buycnt[shift],0)); 
                  plotArrow(UniqueName+" BuyOpen "+DoubleToStr(buycnt[shift],0),buyopentime[(int)buycnt[shift]-1],buyopen[(int)buycnt[shift]-1],1,UpTrendColor);
                  }
               }
            }
         
            if(High[shift] >= upbound && !sellstop[0] && sellclose[(int)sellcnt[shift]-1] == sellopen[(int)sellcnt[shift]-1]) 
            {
            sellclose[(int)sellcnt[shift]-1]     = upbound; 
            sellclosetime[(int)sellcnt[shift]-1] = Time[shift];
            sellstop[0]     = true;
            
               if(sellopentime[(int)sellcnt[shift]-1] > 0 && sellclosetime[(int)sellcnt[shift]-1] > 0)
               {   
               if(sellclose[(int)sellcnt[shift]-1] <= sellopen[(int)sellcnt[shift]-1]) color sellcolor = WinColor; else sellcolor = LossColor;
               plotTrend(UniqueName+" SellTrend "+DoubleToStr(sellcnt[shift],0),sellopentime[(int)sellcnt[shift]-1],sellopen[(int)sellcnt[shift]-1],sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],2,0,sellcolor);   
               if(ShowArrows && trend[shift+1] < 0) plotArrow(UniqueName+" SellClose "+DoubleToStr(sellcnt[shift],0),sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],3,DnTrendColor);
               if(ShowExits) sellexit[shift] = sellclose[(int)sellcnt[shift]-1];
               }
                  
         
               if(ShowProfit)
               { 
               sellprofit = (sellopen[(int)sellcnt[shift]-1] - sellclose[(int)sellcnt[shift]-1])/_point;
                  if(sellprofit >= 0) totsellprofit[0] = totsellprofit[1] + sellprofit; 
                  else 
                  {
                  totsellloss[0] = totsellloss[1] - sellprofit; 
                  selllosscnt[0] = selllosscnt[1] + 1;
                  }
               
               ObjectDelete(0,UniqueName+" SellProfit "+DoubleToStr(sellcnt[shift],0));
                  
                  if(sellprofit >= 0) plotText(UniqueName+" SellProfit "+DoubleToStr(sellcnt[shift],0),0,"+"+DoubleToStr(sellprofit,1),sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],ANCHOR_RIGHT_UPPER,WinColor,"Arial",8);
                  else plotText(UniqueName+" SellProfit "+DoubleToStr(sellcnt[shift],0),0,DoubleToStr(sellprofit,1),sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],ANCHOR_RIGHT_LOWER,LossColor,"Arial",8);
               }   
            }  
         }
      
      ObjectDelete(0,UniqueName+" DnBox "+TimeToString(Time[shift]));
      
         if(ShowAnalysis) 
         {
            if(trend[shift+1] > 0)
            {
               if(High[shift] > buyclose[(int)buycnt[shift]-1] && !buystop[0]) 
               {
               buyclose[(int)buycnt[shift]-1]     = High[shift]; 
               buyclosetime[(int)buycnt[shift]-1] = Time[shift];
               }
               
               if(Low[shift] <= lobound && !buystop[0] && buyclose[(int)buycnt[shift]-1] == buyopen[(int)buycnt[shift]-1]) 
               {
               buyclose[(int)buycnt[shift]-1]     = lobound;
               buyclosetime[(int)buycnt[shift]-1] = Time[shift];
               buystop[0] = true;
               }
            }
            
            
        ObjectDelete(0,UniqueName+" BuyTrend "+DoubleToStr(buycnt[shift],0)); 
        if(ShowArrows) ObjectDelete(0,UniqueName+" BuyClose "+DoubleToStr(buycnt[shift],0));
         
            if(buyopentime[(int)buycnt[shift]-1] > 0 && buyclosetime[(int)buycnt[shift]-1] > 0)
            {   
            if(buyclose[(int)buycnt[shift]-1] >= buyopen[(int)buycnt[shift]-1]) color buycolor = WinColor; else buycolor = LossColor;
            plotTrend(UniqueName+" BuyTrend "+DoubleToStr(buycnt[shift],0),buyopentime[(int)buycnt[shift]-1],buyopen[(int)buycnt[shift]-1],buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],2,0,buycolor);   
            if(ShowArrows && trend[shift+1] > 0) plotArrow(UniqueName+" BuyClose "+DoubleToStr(buycnt[shift],0),buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],3,UpTrendColor);
            if(ShowExits) buyexit[shift] = buyclose[(int)buycnt[shift]-1];
            }
         
         
            
            if(ShowProfit)
            { 
            buyprofit = (buyclose[(int)buycnt[shift]-1] - buyopen[(int)buycnt[shift]-1])/_point;
               if(buyprofit >= 0) totbuyprofit[0] = totbuyprofit[1] + buyprofit; 
               else 
               {
               totbuyloss[0] = totbuyloss[1] - buyprofit;
               buylosscnt[0] = buylosscnt[1] + 1;
               }
                  
            ObjectDelete(0,UniqueName+" BuyProfit "+DoubleToStr(buycnt[shift],0));
               
               if(buyprofit >= 0) plotText(UniqueName+" BuyProfit "+DoubleToStr(buycnt[shift],0),0,"+"+DoubleToStr(buyprofit,1),buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],ANCHOR_RIGHT_LOWER,WinColor,"Arial",8);
               else plotText(UniqueName+" BuyProfit "+DoubleToStr(buycnt[shift],0),0,DoubleToStr(buyprofit,1),buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],ANCHOR_RIGHT_UPPER,LossColor,"Arial",8);
            }
         
         if(ShowArrows) 
            if(ObjectGetInteger(0,UniqueName+" SellOpen "+DoubleToStr(sellcnt[shift]+1,0),OBJPROP_TIME) == Time[shift]) ObjectDelete(0,UniqueName+" SellOpen "+DoubleToStr(sellcnt[shift]+1,0));
         }
      }
      
      if(trend[shift] < 0)
      {
         if(trend[shift+1] >= 0) 
         {
         upbound = MathMax(UpBand[hhbar],UpBand[MathMax(hhbar,shift+ChannelPeriod)]); //High[iHighest(NULL,0,MODE_HIGH,MathMax(hhbar - shift,ChannelPeriod),shift+1)]; 
         
            if(LoBand[shift+1] > 0 && LoBand[shift+1] != EMPTY_VALUE && upbound > 0 && upbound != EMPTY_VALUE)
            {
            SetBox(UniqueName+" DnBox "+TimeToString(Time[shift]),0,Time[shift],LoBand[shift+1],Time[MathMax(hhbar,shift+ChannelPeriod)],upbound,ShowFilledBoxes,clrNONE,1,DnTrendColor,1); 
            DnSignal[shift] = upbound;
               
               if(ShowAnalysis)
               {
               sellcnt[shift] = sellcnt[shift+1] + 1;
               
               ArrayResize(sellopen ,sellcnt[shift]);
               ArrayResize(sellclose,sellcnt[shift]);
               ArrayResize(sellopentime ,sellcnt[shift]);
               ArrayResize(sellclosetime,sellcnt[shift]);
               
               //sellopen[(int)sellcnt[shift]-1]     = HeikenAshi(0,0,shift);
               sellopen[(int)sellcnt[shift]-1]     = Close[shift];
               sellopentime[(int)sellcnt[shift]-1] = Time[shift];
               sellclose[(int)sellcnt[shift]-1]    = sellopen[(int)sellcnt[shift]-1];
               sellstop[0] = false;
                   
                  if(ShowArrows) 
                  {
                  ObjectDelete(UniqueName+" SellOpen "+DoubleToStr(sellcnt[shift],0));
                  plotArrow(UniqueName+" SellOpen "+DoubleToStr(sellcnt[shift],0),sellopentime[(int)sellcnt[shift]-1],sellopen[(int)sellcnt[shift]-1],2,DnTrendColor);
                  }
               }
            }
            
            if(Low[shift] <= lobound && !buystop[0] && buyclose[(int)buycnt[shift]-1] == buyopen[(int)buycnt[shift]-1]) 
            {
            buyclose[(int)buycnt[shift]-1]     = lobound;
            buyclosetime[(int)buycnt[shift]-1] = Time[shift];
            buystop[0] = true;
            
               if(buyopentime[(int)buycnt[shift]-1] > 0 && buyclosetime[(int)buycnt[shift]-1] > 0)
               {   
               if(buyclose[(int)buycnt[shift]-1] >= buyopen[(int)buycnt[shift]-1]) buycolor = WinColor; else buycolor = LossColor;
               plotTrend(UniqueName+" BuyTrend "+DoubleToStr(buycnt[shift],0),buyopentime[(int)buycnt[shift]-1],buyopen[(int)buycnt[shift]-1],buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],2,0,buycolor);   
               if(ShowArrows && trend[shift+1] > 0) plotArrow(UniqueName+" BuyClose "+DoubleToStr(buycnt[shift],0),buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],3,UpTrendColor);
               if(ShowExits) buyexit[shift] = buyclose[(int)buycnt[shift]-1];
               }
            
               if(ShowProfit)
               { 
               buyprofit = (buyclose[(int)buycnt[shift]-1] - buyopen[(int)buycnt[shift]-1])/_point;
                  if(buyprofit >= 0) totbuyprofit[0] = totbuyprofit[1] + buyprofit; 
                  else 
                  {
                  totbuyloss[0] = totbuyloss[1] - buyprofit;
                  buylosscnt[0] = buylosscnt[1] + 1;
                  }
                  
               ObjectDelete(0,UniqueName+" BuyProfit "+DoubleToStr(buycnt[shift],0));
                  
                  if(buyprofit >= 0) plotText(UniqueName+" BuyProfit "+DoubleToStr(buycnt[shift],0),0,"+"+DoubleToStr(buyprofit,1),buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],ANCHOR_RIGHT_LOWER,WinColor,"Arial",8);
                  else plotText(UniqueName+" BuyProfit "+DoubleToStr(buycnt[shift],0),0,DoubleToStr(buyprofit,1),buyclosetime[(int)buycnt[shift]-1],buyclose[(int)buycnt[shift]-1],ANCHOR_RIGHT_UPPER,LossColor,"Arial",8);
               }
            }
         }
      
      ObjectDelete(0,UniqueName+" UpBox "+TimeToString(Time[shift]));
      
         if(ShowAnalysis) 
         {
            if(trend[shift+1] < 0)
            {
               if(Low[shift] < sellclose[(int)sellcnt[shift]-1] && !sellstop[0]) 
               {
               sellclose[(int)sellcnt[shift]-1]     = Low[shift]; 
               sellclosetime[(int)sellcnt[shift]-1] = Time[shift];
               }
               
               if(High[shift] >= upbound && !sellstop[0] && sellclose[(int)sellcnt[shift]-1] == sellopen[(int)sellcnt[shift]-1]) 
               {
               sellclose[(int)sellcnt[shift]-1]     = upbound; 
               sellclosetime[(int)sellcnt[shift]-1] = Time[shift];
               sellstop[0] = true;
               }  
            }   
        
        ObjectDelete(0,UniqueName+" SellTrend "+DoubleToStr(sellcnt[shift],0));
        if(ShowArrows) ObjectDelete(0,UniqueName+" SellClose "+DoubleToStr(sellcnt[shift],0));
         
            if(sellopentime[(int)sellcnt[shift]-1] > 0 && sellclosetime[(int)sellcnt[shift]-1] > 0)
            {   
            if(sellclose[(int)sellcnt[shift]-1] <= sellopen[(int)sellcnt[shift]-1]) sellcolor = WinColor; else sellcolor = LossColor;
            plotTrend(UniqueName+" SellTrend "+DoubleToStr(sellcnt[shift],0),sellopentime[(int)sellcnt[shift]-1],sellopen[(int)sellcnt[shift]-1],sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],2,0,sellcolor);   
            if(ShowArrows && trend[shift+1] < 0) plotArrow(UniqueName+" SellClose "+DoubleToStr(sellcnt[shift],0),sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],3,DnTrendColor);
            if(ShowExits) sellexit[shift] = sellclose[(int)sellcnt[shift]-1];
            }
                  
         
            if(ShowProfit)
            { 
            sellprofit = (sellopen[(int)sellcnt[shift]-1] - sellclose[(int)sellcnt[shift]-1])/_point;
               if(sellprofit >= 0) totsellprofit[0] = totsellprofit[1] + sellprofit; 
               else 
               {
               totsellloss[0] = totsellloss[1] - sellprofit; 
               selllosscnt[0] = selllosscnt[1] + 1;
               }
                         
            ObjectDelete(0,UniqueName+" SellProfit "+DoubleToStr(sellcnt[shift],0));
               
               if(sellprofit >= 0) plotText(UniqueName+" SellProfit "+DoubleToStr(sellcnt[shift],0),0,"+"+DoubleToStr(sellprofit,1),sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],ANCHOR_RIGHT_UPPER,WinColor,"Arial",8);
               else plotText(UniqueName+" SellProfit "+DoubleToStr(sellcnt[shift],0),0,DoubleToStr(sellprofit,1),sellclosetime[(int)sellcnt[shift]-1],sellclose[(int)sellcnt[shift]-1],ANCHOR_RIGHT_LOWER,LossColor,"Arial",8);
            }
                
         if(ObjectGetInteger(0,UniqueName+" BuyOpen "+DoubleToStr(buycnt[shift]+1,0),OBJPROP_TIME) == Time[shift])  ObjectDelete(0,UniqueName+" BuyOpen "+DoubleToStr(buycnt[shift]+1,0));
         }
      }   
   
   if((totbuyloss[0] + totsellloss[0]) > 0) pf[shift] = (totbuyprofit[0] + totsellprofit[0])/(totbuyloss[0] + totsellloss[0]); else pf[shift] = 0; 
   } 
   
   
   
   
   
   if(ShowStatsComment)
   {
   if(pf[0] > 0) string pftext = DoubleToStr(pf[0],1); else pftext = "n/a";
   
   if(sellcnt[0]==0 || buycnt[0]==0){
      Comment("\n","DONCHIAN BREAKOUT SYSTEM(Breakout on "+price_type(Price)+")\n============================\nToo few trades");
   }else
      Comment( "\n","DONCHIAN BREAKOUT SYSTEM(Breakout on "+price_type(Price)+")","\n",
               "============================","\n", 
               "Long positions (% won): ",buycnt[0]," (",DoubleToStr(100*(buycnt[0] - buylosscnt[0])/buycnt[0],1),"%)","\n",
               "Short positions(% won): ",sellcnt[0]," (",DoubleToStr(100*(sellcnt[0] - selllosscnt[0])/sellcnt[0],1),"%)","\n",
               "Profit factor: ",pftext,"\n");  
      }

   
   
   if(AlertOn || EmailOn || PushNotificationOn)
   {
   bool uptrend = trend[AlertShift] > 0 && trend[AlertShift+1] <= 0;                  
   bool dntrend = trend[AlertShift] < 0 && trend[AlertShift+1] >= 0;
         
      if(uptrend || dntrend)
      {
         if(isNewBar(timeframe))
         {
            if(AlertOn)
            {
            BoxAlert(uptrend," : BUY Signal @ " +DoubleToStr(Close[AlertShift],Digits));   
            BoxAlert(dntrend," : SELL Signal @ "+DoubleToStr(Close[AlertShift],Digits)); 
            }
                   
            if(EmailOn)
            {
            EmailAlert(uptrend,"BUY" ," : BUY Signal @ " +DoubleToStr(Close[AlertShift],Digits),EmailsNumber); 
            EmailAlert(dntrend,"SELL"," : SELL Signal @ "+DoubleToStr(Close[AlertShift],Digits),EmailsNumber); 
            }
         
            if(PushNotificationOn)
            {
            PushAlert(uptrend," : BUY Signal @ " +DoubleToStr(Close[AlertShift],Digits));   
            PushAlert(dntrend," : SELL Signal @ "+DoubleToStr(Close[AlertShift],Digits)); 
            }
         }
         else
         {
            if(AlertOn)
            {
            WarningSound(uptrend,SoundsNumber,SoundsPause,UpTrendSound,Time[AlertShift]);
            WarningSound(dntrend,SoundsNumber,SoundsPause,DnTrendSound,Time[AlertShift]);
            }
         }   
      }
   }   
      } //if (show_data)  
//----
   return(0);
}
//+------------------------------------------------------------------+


datetime prevnbtime;

bool isNewBar(int tf)
{
   bool res = false;
   
   if(tf >= 0)
   {
      if(iTime(NULL,tf,0) != prevnbtime)
      {
      res   = true;
      prevnbtime = iTime(NULL,tf,0);
      }   
   }
   else res = true;
   
   return(res);
}

string prevmess;
 
bool BoxAlert(bool cond,string text)   
{      
   string mess = IndicatorName + "("+Symbol()+","+TF + ")" + text;
   
   if (cond && mess != prevmess)
	{
	Alert (mess);
	prevmess = mess; 
	return(true);
	} 
  
   return(false);  
}

datetime pausetime;

bool Pause(int sec)
{
   if(TimeCurrent() >= pausetime + sec) {pausetime = TimeCurrent(); return(true);}
   
   return(false);
}

datetime warningtime;

void WarningSound(bool cond,int num,int sec,string sound,datetime curtime)
{
   static int i;
   
   if(cond)
   {
   if(curtime != warningtime) i = 0; 
   if(i < num && Pause(sec)) {PlaySound(sound); warningtime = curtime; i++;}       	
   }
}

string prevemail;

bool EmailAlert(bool cond,string text1,string text2,int num)   
{      
   string subj = "New " + text1 +" Signal from " + IndicatorName + "!!!";    
   string mess = IndicatorName + "("+Symbol()+","+TF + ")" + text2;
   
   if (cond && mess != prevemail)
	{
	if(subj != "" && mess != "") for(int i=0;i<num;i++) SendMail(subj, mess);  
	prevemail = mess; 
	return(true);
	} 
  
   return(false);  
}

string prevpush;
 
bool PushAlert(bool cond,string text)   
{      
   string push = IndicatorName + "("+Symbol() + "," + TF + ")" + text;
   
   if(cond && push != prevpush)
	{
	SendNotification(push);
	
	prevpush = push; 
	return(true);
	} 
  
   return(false);  
}



string tf(int itimeframe)
{
   string result = "";
   
   switch(itimeframe)
   {
   case PERIOD_M1:   result = "M1" ;
   case PERIOD_M5:   result = "M5" ;
   case PERIOD_M15:  result = "M15";
   case PERIOD_M30:  result = "M30";
   case PERIOD_H1:   result = "H1" ;
   case PERIOD_H4:   result = "H4" ;
   case PERIOD_D1:   result = "D1" ;
   case PERIOD_W1:   result = "W1" ;
   case PERIOD_MN1:  result = "MN1";
   default:          result = "N/A";
   }
   
   if(result == "N/A")
   {
   if(itimeframe <  PERIOD_H1 ) result = "M"  + itimeframe;
   if(itimeframe >= PERIOD_H1 ) result = "H"  + itimeframe/PERIOD_H1;
   if(itimeframe >= PERIOD_D1 ) result = "D"  + itimeframe/PERIOD_D1;
   if(itimeframe >= PERIOD_W1 ) result = "W"  + itimeframe/PERIOD_W1;
   if(itimeframe >= PERIOD_MN1) result = "MN" + itimeframe/PERIOD_MN1;
   }
   
   return(result); 
}



//+------------------------------------------------------------------+
//| Draw a Box with given color for a symbol                       |
//+------------------------------------------------------------------+

void SetBox(string name,int win,datetime time1,double price1,datetime time2,double price2,bool fill,color bg_color,int border_type,color border_clr,int border_width)
{
   ObjectDelete(0,name);
   
   if(ObjectCreate(0,name,OBJ_RECTANGLE,win,0,0,0,0))
   {
   ObjectSetInteger(0,name,OBJPROP_TIME1      ,        time1);
   ObjectSetDouble (0,name,OBJPROP_PRICE1     ,       price1);
   ObjectSetInteger(0,name,OBJPROP_TIME2      ,        time2);
   ObjectSetDouble (0,name,OBJPROP_PRICE2     ,       price2);
   ObjectSetInteger(0,name,OBJPROP_COLOR      ,  border_clr);
   ObjectSetInteger(0,name,OBJPROP_BORDER_TYPE, border_type);
   ObjectSetInteger(0,name,OBJPROP_WIDTH      ,border_width);
   ObjectSetInteger(0,name,OBJPROP_STYLE      , STYLE_SOLID);
   ObjectSetInteger(0,name,OBJPROP_BACK       ,        fill);
   ObjectSetInteger(0,name,OBJPROP_SELECTABLE ,           1);
   ObjectSetInteger(0,name,OBJPROP_SELECTED   ,           0);
   ObjectSetInteger(0,name,OBJPROP_HIDDEN     ,       false);
   ObjectSetInteger(0,name,OBJPROP_ZORDER     ,           0);
   ObjectSetInteger(0,name,OBJPROP_BGCOLOR    ,    bg_color);
   }
}



void plotArrow(string name,datetime time,double price,int arrow,color clr)
{
   if(ObjectFind(0,name) < 0)
   {
   ObjectCreate(0,name,OBJ_ARROW,0,time,price);
   ObjectSetInteger(0,name,OBJPROP_ARROWCODE ,arrow); 
   ObjectSetInteger(0,name,OBJPROP_COLOR     ,  clr);
   }   
   else ObjectSetInteger(0,name,OBJPROP_COLOR,  clr);
}


void plotTrend(string name,datetime time1,double price1,datetime time2,double price2,int style,int width,color clr)
{
   if(ObjectFind(0,name) < 0)
   {
   ObjectCreate(0,name,OBJ_TREND,0,time1,price1,time2,price2);
   ObjectSetInteger(0,name,OBJPROP_STYLE,style); 
   ObjectSetInteger(0,name,OBJPROP_WIDTH,width);
   ObjectSetInteger(0,name,OBJPROP_RAY  ,false);
   ObjectSetInteger(0,name,OBJPROP_COLOR,  clr); 
   }
}     
    
void plotText(string name,int win,string text,datetime time,double price,int anchor,color clr,string font,int fontsize)
{
   ObjectDelete(0,name);
   
   if(ObjectCreate(0,name,OBJ_TEXT,win,0,0))
   {
   ObjectSetInteger(0,name,OBJPROP_TIME     ,    time);
   ObjectSetDouble (0,name,OBJPROP_PRICE    ,   price);
   ObjectSetInteger(0,name,OBJPROP_COLOR    ,     clr);
   ObjectSetString (0,name,OBJPROP_FONT     ,    font);
   ObjectSetInteger(0,name,OBJPROP_FONTSIZE ,fontsize);
   ObjectSetInteger(0,name,OBJPROP_ANCHOR   ,  anchor);
   ObjectSetString (0,name,OBJPROP_TEXT     ,    text);
   }
}

double priceWrapper(int price, int bar){
   if(price>=4)
      return(HeikenAshi(0,Price-4,bar));
   if(price>0)
      price+=3;
   return(iMA(Symbol(),0,1,0,0,price,bar));
}

// HeikenAshi Price
double   haClose[1][2], haOpen[1][2], haHigh[1][2], haLow[1][2];
datetime prevhatime[1];

double HeikenAshi(int index,int price,int bar)
{ 

   if(prevhatime[index] != Time[bar])
   {
   haClose[index][1] = haClose[index][0];
   haOpen [index][1] = haOpen [index][0];
   haHigh [index][1] = haHigh [index][0];
   haLow  [index][1] = haLow  [index][0];
   prevhatime[index] = Time[bar];
   }
   
   if(bar == Bars - 1) 
   {
   haClose[index][0] = Close[bar];
   haOpen [index][0] = Open [bar];
   haHigh [index][0] = High [bar];
   haLow  [index][0] = Low  [bar];
   }
   else
   {
   haClose[index][0] = (Open[bar] + High[bar] + Low[bar] + Close[bar])/4;
   haOpen [index][0] = (haOpen[index][1] + haClose[index][1])/2;
   haHigh [index][0] = MathMax(High[bar],MathMax(haOpen[index][0],haClose[index][0]));
   haLow  [index][0] = MathMin(Low [bar],MathMin(haOpen[index][0],haClose[index][0]));
   }
   
   switch(price)
   {
   case  0: return(haClose[index][0]); break;
   case  1: return((haHigh[index][0] + haLow[index][0])/2); break;
   case  2: return((haHigh[index][0] + haLow[index][0] +   haClose[index][0])/3); break;
   case  3: return((haHigh[index][0] + haLow[index][0] + 2*haClose[index][0])/4); break;
   default: return(haClose[index][0]); break;
   }
}     

string price_type(int price)
{
   switch(price)
   {
   case 0:   return("Close");
   case 1:   return("Median");
   case 2:   return("Typical");
   case 3:   return("Weighted Close");
   case 4:   return("Heiken Ashi Close");
   case 5:   return("Heiken Ashi Median");
   case 6:   return("Heiken Ashi Typical");
   case 7:   return("Heiken Ashi Weighted Close");
   default:  return("Unknown price");
   }
}
