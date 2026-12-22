//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
//%%%                        TMA+CG 4C RL AA MTF TT                        %%%
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
#property copyright   "©rajivxxx,  mladen  ©  Tankk,  12  июля  2018,  http://forexsystemsru.com/" 
#property link        "https://forexsystemsru.com/indikatory-foreks/86203-indikatory-sobranie-sochinenii-tankk.html"   ///"https://forexsystemsru.com/1259817-post7617.html"   ///https://forexsystemsru.com/1198113-post65.html"   //http://forexsystemsru.com/indikatory-foreks-f41/" 
#property description "Индикатор перерисовывается!!!"
#property description "^^^^   ^^^   ^^^   ^^^   ^^^   ^^^^" ////   ^^^   ^^^"     ^^^   ^^^   ^^^   ^^^   ^^^^"
#property description "Почта:  tualatine@mail.ru" 
#property version  "6.6"
//---
#property indicator_chart_window
#property indicator_buffers 7
//---
#property indicator_color1  clrSilver //Gray
#property indicator_color2  clrBlack  //Red  //Maroon
#property indicator_color3  clrBlack
#property indicator_color4  clrHotPink  //Red
#property indicator_color5  clrAqua  //Blue
#property indicator_color6  clrMaroon  //DarkOrange
#property indicator_color7  clrSteelBlue  //DarkBlue
//---
#property indicator_width1  0
#property indicator_width2  2
#property indicator_width3  2
#property indicator_width4  0
#property indicator_width5  0
#property indicator_width6  8
#property indicator_width7  8
//---
#property indicator_style1  STYLE_DOT
#property indicator_style2  STYLE_DOT
#property indicator_style3  STYLE_DOT
#property indicator_style6  STYLE_DOT
#property indicator_style7  STYLE_DOT
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
enum showCHL { NoLINES, onlyTMA, onlyBANDSc2, onlyBANDSc4, allLINES };
enum calcARR { ArrowsOFF, TrendOCLH, ChangeCOLOR };
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+

extern ENUM_TIMEFRAMES    TimeFrame     = PERIOD_CURRENT; // Time frame to use
extern int                HalfLength    = 34;  //56;
extern ENUM_APPLIED_PRICE Price         = PRICE_WEIGHTED;
extern double             Deviations    = 2.618;
extern int                SIGNALBAR     = 1;   //На каком баре сигналить....
extern bool               Interpolate   = false;
extern showCHL            ShowTMA       = onlyBANDSc4;
extern calcARR            CalcArrows    = ChangeCOLOR;

input bool                AlertsOn      = false;
extern bool               AlertsOnHiLo  = false;
extern bool               AlertsMessage = true,   //false,    
                          AlertsSound   = true,   //false,
                          AlertsEmail   = false,
                          AlertsMobile  = false;
extern string             SoundFile     = "alert2.wav";  //"news.wav";  //"expert.wav";  //   //"stops.wav"   //   //
//template code start1
extern string             button_note1          = "------------------------------";
extern ENUM_BASE_CORNER   btn_corner            = CORNER_LEFT_LOWER; // chart btn_corner for anchoring
extern string             btn_text              = "TMA";
extern string             btn_Font              = "Arial";
extern int                btn_FontSize          = 10;                             //btn__font size
extern color              btn_text_ON_color     = clrWhite;
extern color              btn_text_OFF_color    = clrRed;
extern color              btn_background_color  = clrDimGray;
extern color              btn_border_color      = clrBlack;
extern int                button_x              = 20;                                     //btn__x
extern int                button_y              = 25;                                     //btn__y
extern int                btn_Width             = 60;                                 //btn__width
extern int                btn_Height            = 20;                                //btn__height
extern string             UniqueButtonID        = "TMAmtf2";
extern string             button_note2          = "------------------------------";

bool                      show_data             = true;
string IndicatorName, IndicatorObjPrefix;
//template code end1

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double tmBuffer[], upBuffer[], dnBuffer[];
double clrSEL[], clrBUY[];     double arrSEL[], arrBUY[];
double wuBuffer[], wdBuffer[], FLAG[];
//---
string IndikName;
bool calculateTma = false;   bool returnBars  = false;
string sufix;  datetime TimeBar=0;  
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
   deinit2();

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

   start2();
      if (show_data)
         {
           ObjectSetInteger(ChartID(),buttonId,OBJPROP_COLOR,btn_text_ON_color);
           int TMT = (ShowTMA==1 || ShowTMA==4) ? DRAW_LINE : DRAW_NONE;  
           SetIndexStyle(0,TMT);   
           int BNT = (ShowTMA==3 || ShowTMA==4) ? DRAW_LINE : DRAW_NONE;  
           SetIndexStyle(1,BNT);   
           SetIndexStyle(2,BNT);   
           SetIndexStyle(3,DRAW_ARROW);  
           SetIndexStyle(4,DRAW_ARROW);  
           int SBT = (ShowTMA==2 || ShowTMA==3 || ShowTMA==4) ? DRAW_LINE : DRAW_NONE;  
           SetIndexStyle(5,SBT);
           SetIndexStyle(6,SBT);   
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
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int init2()
{
   HalfLength = MathMax(HalfLength,1);
   IndikName    = WindowExpertName();
   returnBars   = TimeFrame==-99;
   calculateTma = TimeFrame==PERIOD_CURRENT;
   TimeFrame    = MathMax(TimeFrame,_Period);
   //---
   IndicatorBuffers(10);   //IndicatorDigits(Digits);
   //---  //enum showCHL { NoLINES, onlyTMA, onlyBANDSc2, onlyBANDSc4, allLINES };
   int TMT = (ShowTMA==1 || ShowTMA==4) ? DRAW_LINE : DRAW_NONE;  
   SetIndexBuffer(0,tmBuffer);  SetIndexStyle(0,TMT);   //SetIndexDrawBegin(0,HalfLength);
   int BNT = (ShowTMA==3 || ShowTMA==4) ? DRAW_LINE : DRAW_NONE;  
   SetIndexBuffer(1,upBuffer);  SetIndexStyle(1,BNT);   //SetIndexDrawBegin(1,HalfLength);
   SetIndexBuffer(2,dnBuffer);  SetIndexStyle(2,BNT);   //SetIndexDrawBegin(2,HalfLength);
   SetIndexBuffer(3,arrSEL);    SetIndexStyle(3,DRAW_ARROW);  SetIndexArrow(3,234);
   SetIndexBuffer(4,arrBUY);    SetIndexStyle(4,DRAW_ARROW);  SetIndexArrow(4,233);
   int SBT = (ShowTMA==2 || ShowTMA==3 || ShowTMA==4) ? DRAW_LINE : DRAW_NONE;  
   SetIndexBuffer(5,clrSEL);    SetIndexStyle(5,SBT);   //SetIndexDrawBegin(5,HalfLength);
   SetIndexBuffer(6,clrBUY);    SetIndexStyle(6,SBT);   //SetIndexDrawBegin(6,HalfLength);
   SetIndexBuffer(7,wuBuffer);
   SetIndexBuffer(8,wdBuffer);
   SetIndexBuffer(9,FLAG);
   //---
   for (int i=0; i<=10; i++) {
        //SetIndexStyle(i,DRAW_HISTOGRAM);   //--- настройка параметров отрисовки
        SetIndexEmptyValue(i,0.0);           //--- значение 0 отображаться не будет 
        //SetIndexShift(11,SlowShift);       //--- установка сдвига линий при отрисовке  
        SetIndexDrawBegin(i,HalfLength); }   //--- пропуск отрисовки первых баров

//--- отображение в DataWindow 
   SetIndexLabel(0,stringMTF(TimeFrame)+": TMA ["+(string)HalfLength+"]"); 
   SetIndexLabel(1,"Band UP  +"+DoubleToStr(Deviations,2));
   SetIndexLabel(2,"Band LO  -"+DoubleToStr(Deviations,2));
   SetIndexLabel(3,"Arrow SELL  ["+EnumToString(CalcArrows)+"]");
   SetIndexLabel(4,"Arrow BUY   ["+EnumToString(CalcArrows)+"]");
   SetIndexLabel(5,"Hard SELL");
   SetIndexLabel(6,"Weak BUY");

//--- "короткое имя" для DataWindow и подокна индикатора + и/или "уникальное имя индикатора"
//   IndicatorShortName(stringMTF(TimeFrame)+": TMA+CG 4C ["+(string)HalfLength+"]");
//---
return(0);
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int deinit2() { Comment("");  return(0); }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int start2()
{
   int CountedBars=IndicatorCounted();
   if (CountedBars<0) return(-1);
   if (CountedBars>0) CountedBars--;
   int i, y, x, limit = MathMin(Bars-1,Bars-CountedBars+HalfLength);
   //---
   if (returnBars)  { tmBuffer[0] = limit+1;  return(0); }
   if (calculateTma) { calculateTMA(limit);  return(0); }
   if (TimeFrame > _Period) limit = MathMax(limit,MathMin(Bars-1,iCustom(NULL,TimeFrame,IndikName,-99,0,0)*TimeFrame/_Period));
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
   
   for (i=limit; i>=0; i--)
    {
     y = iBarShift(NULL,TimeFrame,Time[i]);
     x = y;  if (i<Bars-1) x = iBarShift(NULL,TimeFrame,Time[i+1]);
     //---
     tmBuffer[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,0,y);
     upBuffer[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,1,y);
     dnBuffer[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,2,y);
     FLAG[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,9,y);
     //---
     if (!Interpolate) {
         if (x!=y) {
             arrSEL[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,3,y);
             arrBUY[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,4,y); } 
         //---
         clrSEL[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,5,y);
         clrBUY[i] = iCustom(NULL,TimeFrame,IndikName,PERIOD_CURRENT,HalfLength,Price,Deviations,6,y); }
     //---
     //---
     if (TimeFrame!=_Period) { if (CalcArrows==1) setupARROWS(i);  setupALERTS(FLAG); }
     //---
     //---
     if (TimeFrame <= _Period || y==iBarShift(NULL,TimeFrame,Time[i-1])) continue;
     if (!Interpolate) continue; 
     //---
     datetime time=iTime(NULL,TimeFrame,y);
     for (int n=1; i+n<Bars && Time[i+n]>=time; n++) continue;
     double factor=1.0/n;
     for (int k=1; k<n; k++)
      {
       tmBuffer[i+k] = k*factor*tmBuffer[i+n] + (1.0-k*factor)*tmBuffer[i];
       upBuffer[i+k] = k*factor*upBuffer[i+n] + (1.0-k*factor)*upBuffer[i];
       dnBuffer[i+k] = k*factor*dnBuffer[i+n] + (1.0-k*factor)*dnBuffer[i];
       //clrSEL[i+k] = k*factor*clrSEL[i+n] + (1.0-k*factor)*clrSEL[i];
       //clrBUY[i+k] = k*factor*clrBUY[i+n] + (1.0-k*factor)*clrBUY[i]; 
      }  
//+------------------------------------------------------------------+
    } //*конец цикла*  for (i=limit; i>=0; i--)
//+------------------------------------------------------------------+

   if (Interpolate) { for (i=limit; i>=0; i--) { setupCOLOR(i);  if (CalcArrows==2) setupARROWS(i); } }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
//---
return(0);
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void calculateTMA(int limit)
{
   int i, j, k;
   double FullLength = 2.0*HalfLength+1.0;
//+------------------------------------------------------------------+

   for (i=limit; i>=0; i--)
    {
     double sum  = (HalfLength+1)*iMA(NULL,0,1,0,MODE_SMA,Price,i);
     double sumw = (HalfLength+1);
     //---
     for (j=1, k=HalfLength; j<=HalfLength; j++, k--)
      {
       sum  += k*iMA(NULL,0,1,0,MODE_SMA,Price,i+j);
       sumw += k;
       //--
       if (j<=i)
        {
         sum  += k*iMA(NULL,0,1,0,MODE_SMA,Price,i-j);
         sumw += k;
        }
      }
     //---
     tmBuffer[i]=sum/sumw;
//+------------------------------------------------------------------+

     double diff = iMA(NULL,0,1,0,MODE_SMA,Price,i)-tmBuffer[i];
     if (i> (Bars-HalfLength-1)) continue;
     if (i==(Bars-HalfLength-1))
      {
       upBuffer[i] = tmBuffer[i];
       dnBuffer[i] = tmBuffer[i];
       //---
       if (diff>=0)
        {
         wuBuffer[i] = MathPow(diff,2);
         wdBuffer[i] = 0;
        }
       //---
       if (diff<0)
        {               
         wdBuffer[i] = MathPow(diff,2);
         wuBuffer[i] = 0;
        }                  
       continue;
      }
//+------------------------------------------------------------------+

     if (diff>=0)
      {
       wuBuffer[i] = (wuBuffer[i+1]*(FullLength-1)+MathPow(diff,2))/FullLength;
       wdBuffer[i] =  wdBuffer[i+1]*(FullLength-1)/FullLength;
      }
     //---
     if (diff<0)
      {
       wdBuffer[i] = (wdBuffer[i+1]*(FullLength-1)+MathPow(diff,2))/FullLength;
       wuBuffer[i] =  wuBuffer[i+1]*(FullLength-1)/FullLength;
      }
//+------------------------------------------------------------------+

     upBuffer[i] = tmBuffer[i] + Deviations*MathSqrt(wuBuffer[i]);
     dnBuffer[i] = tmBuffer[i] - Deviations*MathSqrt(wdBuffer[i]);
//+------------------------------------------------------------------+
     
     FLAG[i]=0;
     //---
     if (AlertsOnHiLo)       
      {
       if (High[i] > upBuffer[i] && High[i+1] < upBuffer[i+1]) { FLAG[i]=-444;  sufix="High"; }
       if (Low[i]  < dnBuffer[i] && Low[i+1]  > dnBuffer[i+1]) { FLAG[i]=444;  sufix="Low"; }
      }     
     //---
     if (!AlertsOnHiLo)       
      {
       if (Close[i] > upBuffer[i] && Close[i+1] < upBuffer[i+1]) { FLAG[i]=-888;  sufix="Close"; }
       if (Close[i]  < dnBuffer[i] && Close[i+1]  > dnBuffer[i+1]) { FLAG[i]=888;  sufix="Close"; }
      }     
//+------------------------------------------------------------------+

     if (TimeFrame==_Period) { setupARROWS(i);  setupALERTS(FLAG); }
     if (!Interpolate) { setupCOLOR(i); }
//+------------------------------------------------------------------+
    } //*конец цикла*
//+------------------------------------------------------------------+
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void setupCOLOR(int i)
{
   clrSEL[i]=0;   //upBuffer[i];
   clrBUY[i]=0;   //dnBuffer[i];
   //---
   if (upBuffer[i] < upBuffer[i+1] && upBuffer[i+1] < upBuffer[i+2]) clrSEL[i]=upBuffer[i];   //clrSEL[i+1]=0;
   if (dnBuffer[i] > dnBuffer[i+1] && dnBuffer[i+1] > dnBuffer[i+2]) clrBUY[i]=dnBuffer[i];   //clrBUY[i+1]=0;
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void setupARROWS(int i)   //enum calcARR { ArrowsOFF, TrendOCLH, ChangeCOLOR };
{
   arrSEL[i]=0;   arrBUY[i]=0;
   //---
   if (CalcArrows==1) {
       if (High[i+1] > upBuffer[i+1] && Close[i+1] > Open[i+1] && Close[i] < Open[i]) arrSEL[i] = High[i]+iATR(NULL,0,48,i);
       if (Low[i+1] < dnBuffer[i+1] && Close[i+1] < Open[i+1] && Close[i] > Open[i]) arrBUY[i] = Low[i]-iATR(NULL,0,48,i); }
   //---
   if (CalcArrows==2) {
       if (upBuffer[i] < upBuffer[i+1] && upBuffer[i+1] > upBuffer[i+2]) arrSEL[i] = High[i]+iATR(NULL,0,48,i);
       if (dnBuffer[i] > dnBuffer[i+1] && dnBuffer[i+1] < dnBuffer[i+2]) arrBUY[i] = Low[i]-iATR(NULL,0,48,i); }
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void setupALERTS(double& flag[])
{
   if (AlertsOn) 
   {
     string messageUP = WindowExpertName()+":  "+_Symbol+", "+stringMTF(_Period)+"  >>  " +sufix+ " touched BandLO  >>  BUY";
     string messageDN = WindowExpertName()+":  "+_Symbol+", "+stringMTF(_Period)+"  <<  " +sufix+ " touched BandUP  <<  SELL"; 
   //------
     if (TimeBar!=Time[0] &&  (flag[SIGNALBAR]==444 || flag[SIGNALBAR]==888)) {             
         if (AlertsMessage) Alert(messageUP);  
         if (AlertsEmail)   SendMail(_Symbol,messageUP);  
         if (AlertsMobile)  SendNotification(messageUP);  
         if (AlertsSound)   PlaySound(SoundFile);   //"stops.wav"   //"news.wav"   //"alert2.wav"  //"expert.wav"  
         TimeBar=Time[0]; } //return(0);
   //------
     else 
     if (TimeBar!=Time[0] &&  (flag[SIGNALBAR]==-444 || flag[SIGNALBAR]==-888)) {     
         if (AlertsMessage) Alert(messageDN);  
         if (AlertsEmail)   SendMail(_Symbol,messageDN);  
         if (AlertsMobile)  SendNotification(messageDN);  
         if (AlertsSound)   PlaySound(SoundFile);   //"stops.wav"   //"news.wav"   //"alert2.wav"  //"expert.wav"                
         TimeBar=Time[0]; } //return(0); 
    } //*конец* Алертов
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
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
   return("Ошибка периода");
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+ 