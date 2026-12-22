/*
https://forex-station.com/viewtopic.php?f=579496&t=8473841&start=900
https://forex-station.com/viewtopic.php?f=579496&t=8474345&p=1295437829&hilit=Hama+Jurik+mtf#p1295437829
https://forex-station.com/viewtopic.php?t=8418142&p=1295414149#p1295414149
https://www.forexfactory.com/thread/696822-jurik-indicators?page=7
*/
//+------------------------------------------------------------------+
//|                                            Heiken Ashi Ma T3.mq4 |
//+------------------------------------------------------------------+
//|                                                      mod by Raff |
//|                                               2009 mod by mladen |
//+------------------------------------------------------------------+
#property copyright "Copyright © 2008,Forex-TSD.com"
#property link      "http://www.forex-tsd.com/"

#property indicator_chart_window
#property indicator_buffers 4


enum enTimeFrames
  {
   tf_cu  = PERIOD_CURRENT, // Current time frame
   tf_m1  = PERIOD_M1,      // 1 minute
   tf_m5  = PERIOD_M5,      // 5 minutes
   tf_m15 = PERIOD_M15,     // 15 minutes
   tf_m30 = PERIOD_M30,     // 30 minutes
   tf_h1  = PERIOD_H1,      // 1 hour
   tf_h4  = PERIOD_H4,      // 4 hours
   tf_d1  = PERIOD_D1,      // Daily
   tf_w1  = PERIOD_W1,      // Weekly
   tf_mn1 = PERIOD_MN1,     // Monthly
   tf_n1  = -1,             // First higher time frame
   tf_n2  = -2,             // Second higher time frame
   tf_n3  = -3              // Third higher time frame
  };

extern enTimeFrames    TimeFrame       = tf_cu;//默认tf_n1 使用比当前周期 大一个周期 的指标值 显示在当前周期  修改周期看上面的 黑色代码 VPS运行上一定要修改 tf_n1
extern int             MaPeriod        = 13;//使用均线 指标延后性比较大 但适合中长线持有
extern ENUM_MA_METHOD  MaMetod         = 0;//均线方法
extern int             Step            = 1;
extern bool            BetterFormula   = true;//优化的计算方案 不开启 短线反映更灵敏 但包容度不够  
extern bool            jurik           = true;//这个开启时 不使用上面均线的计算方法 使用下面 Length 这个值 反应更灵敏
extern int             Length          = 8;//34
extern double          Phase           = 0;

input int             WickWidth        = 1;                 // Candle wick width
input int             BodyWidth        = 2;                 // If auto width = false then use this
input bool            UseAutoWidth     = true;              // Auto adjust candle body width
extern color           color1          = C'144,0,144';      // Bearish candle wick color
extern color           color2          = C'0,144,144';      // Bullish candle wick color
extern color           color3          = clrMagenta;        // Bearish candle body color
extern color           color4          = clrAqua;           // Bullish candle body color
extern bool            alertsOn        = false;
extern bool            alertsOnCurrent = false;
extern bool            alertsMessage   = true;
extern bool            alertsSound     = true;
extern bool            alertsEmail     = false;
extern bool            Interpolate     = true;

//template code
extern string             button_note1          = "------------------------------";
extern int                btn_Subwindow         = 0;
extern ENUM_BASE_CORNER   btn_corner            = CORNER_LEFT_LOWER;
extern string             btn_text              = "Hama Jurik";
extern string             btn_Font              = "Arial";
extern int                btn_FontSize          = 8;
extern color              btn_text_ON_color     = clrWhite;
extern color              btn_text_OFF_color    = clrRed;
extern string             btn_pressed           = "HJ off";
extern string             btn_unpressed         = "HJ on";
extern color              btn_background_color  = clrDimGray;
extern color              btn_border_color      = clrDarkGray;
extern int                button_x              = 595;
extern int                button_y              = 45;
extern int                btn_Width             = 65;
extern int                btn_Height            = 20;
extern string             soundBT               = "tick.wav";
extern string             button_note2          = "------------------------------";

bool                      show_data             = true;
string IndicatorName, IndicatorObjPrefix,buttonId ;


double Buffer1[],Buffer2[],Buffer3[],Buffer4[],trend[],count[];
string indicatorFileName;
int candlewidth=0;
#define _mtfCall(_buff,_ind) iCustom(NULL,TimeFrame,indicatorFileName,PERIOD_CURRENT,MaPeriod,MaMetod,Step,BetterFormula,jurik,Length,Phase,WickWidth,BodyWidth,UseAutoWidth,color1,color2,color3,color4,alertsOn,alertsOnCurrent,alertsMessage,alertsSound,alertsEmail,Interpolate,button_note1,btn_Subwindow,btn_corner,btn_text,btn_Font,btn_FontSize,btn_text_ON_color,btn_text_OFF_color,btn_pressed,btn_unpressed,btn_background_color,btn_border_color,button_x,button_y,btn_Width,btn_Height,soundBT,button_note2,_buff,_ind)


//template code
string GenerateIndicatorName(const string target)
  {
   string name = target;
   int try
         = 2;
   while(WindowFind(name) != -1)
     {
      name = target + " #" + IntegerToString(try
                                                ++);
     }
   return name;
  }
//template code

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int init()
  {
   if(UseAutoWidth)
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
     }
   else
     {
      candlewidth = BodyWidth;
     }
   IndicatorBuffers(6);
   SetIndexBuffer(0, Buffer1);
   SetIndexStyle(0,DRAW_HISTOGRAM,0,WickWidth, color1);
   SetIndexBuffer(1, Buffer2);
   SetIndexStyle(1,DRAW_HISTOGRAM,0,WickWidth, color2);
   SetIndexBuffer(2, Buffer3);
   SetIndexStyle(2,DRAW_HISTOGRAM,0,candlewidth, color3);
   SetIndexBuffer(3, Buffer4);
   SetIndexStyle(3,DRAW_HISTOGRAM,0,candlewidth, color4);
   SetIndexBuffer(4, trend);
   SetIndexBuffer(5, count);

//template code
   IndicatorName = GenerateIndicatorName(btn_text);
   IndicatorObjPrefix = "__" + IndicatorName + "__";
   IndicatorShortName(WindowExpertName());
   IndicatorDigits(Digits);


   indicatorFileName = WindowExpertName();
   TimeFrame         = (enTimeFrames)timeFrameValue(TimeFrame);

   double val;
   if(GlobalVariableGet(IndicatorName + "_visibility", val))
      show_data = val != 0;

   ChartSetInteger(ChartID(), CHART_EVENT_MOUSE_MOVE, 1);
   buttonId = IndicatorObjPrefix+btn_text;
   createButton(buttonId, btn_text, btn_Width, btn_Height, btn_Font, btn_FontSize, btn_background_color, btn_border_color, btn_text_ON_color);
   ObjectSetInteger(ChartID(), buttonId, OBJPROP_YDISTANCE, button_y);
   ObjectSetInteger(ChartID(), buttonId, OBJPROP_XDISTANCE, button_x);


   return(0);
  }


//template code
void createButton(string buttonID,string buttonText,int width,int height,string font,int fontSize,color bgColor,color borderColor,color txtColor)
  {
   ObjectDelete(ChartID(),buttonID);
   ObjectCreate(ChartID(),buttonID,OBJ_BUTTON,btn_Subwindow,0,0);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_COLOR,txtColor);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_BGCOLOR,bgColor);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_BORDER_COLOR,borderColor);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_XSIZE,width);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_YSIZE,height);
   ObjectSetString(ChartID(),buttonID,OBJPROP_FONT,font);
   ObjectSetString(ChartID(),buttonID,OBJPROP_TEXT,buttonText);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_FONTSIZE,fontSize);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_SELECTABLE,0);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_CORNER,btn_corner);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_HIDDEN,1);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_XDISTANCE,9999);
   ObjectSetInteger(ChartID(),buttonID,OBJPROP_YDISTANCE,9999);
  }
//template code


int deinit()

  {
   ObjectsDeleteAll(0,"HAMA j");
   ObjectsDeleteAll(ChartID(), IndicatorObjPrefix);

   return(0);
  }

bool recalc = true;

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void handleButtonClicks()
  {
   if(ObjectGetInteger(ChartID(), buttonId, OBJPROP_STATE))
     {
      ObjectSetInteger(ChartID(), buttonId, OBJPROP_STATE, false);
      show_data = !show_data;
      GlobalVariableSet(IndicatorName + "_visibility", show_data ? 1.0 : 0.0);
      recalc = true;
      start();
     }
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void OnChartEvent(const int id,
                  const long &lparam,
                  const double &dparam,
                  const string &sparam)
  {
   handleButtonClicks();
   if(id==CHARTEVENT_OBJECT_CLICK && ObjectGet(sparam,OBJPROP_TYPE)==OBJ_BUTTON)
     {
      if(soundBT!="")
         PlaySound(soundBT);
     }
  }
//template code
//


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int start()
  {
   if(ChartGetInteger(0,CHART_SCALE) != candlewidth)
      init();
//template code
   handleButtonClicks();
   recalc = false;

   start2();

   SetIndexStyle(0,DRAW_HISTOGRAM);
   SetIndexStyle(1,DRAW_HISTOGRAM);
   SetIndexStyle(2,DRAW_HISTOGRAM);
   SetIndexStyle(3,DRAW_HISTOGRAM);

   if(show_data)
     {
      ObjectSetInteger(ChartID(),buttonId,OBJPROP_COLOR,btn_text_ON_color);
      ObjectSetString(ChartID(),buttonId,OBJPROP_TEXT,btn_unpressed);
     }
   else
     {
      ObjectSetInteger(ChartID(),buttonId,OBJPROP_COLOR,btn_text_OFF_color);
      ObjectSetString(ChartID(),buttonId,OBJPROP_TEXT,btn_pressed);
      SetIndexStyle(0,DRAW_NONE);
      SetIndexStyle(1,DRAW_NONE);
      SetIndexStyle(2,DRAW_NONE);
      SetIndexStyle(3,DRAW_NONE);
      //template code
     }
   return(0);
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int start2()
  {
   double maOpen, maClose, maLow, maHigh;
   double haOpen, haClose, haLow, haHigh;

   int i,pointModifier,counted_bars=IndicatorCounted();
   if(counted_bars<0)
      return(-1);
   if(counted_bars>0)
      counted_bars--;
   int limit = fmin(Bars-counted_bars,Bars-1);
   count[0] = limit;
   if(_Digits==3 || _Digits==5)
      pointModifier = 10;
   else
      pointModifier = 1;
   if(TimeFrame != _Period)
     {
      limit = (int)fmax(limit,fmin(Bars-1,_mtfCall(5,0)*TimeFrame/_Period));
      for(i=limit; i>=0 && !_StopFlag; i--)
        {
         int y = iBarShift(NULL,TimeFrame,Time[i]);
         Buffer1[i] = _mtfCall(0,y);
         Buffer2[i] = _mtfCall(1,y);
         Buffer3[i] = _mtfCall(2,y);
         Buffer4[i] = _mtfCall(3,y);

         //
         //
         //
         //
         //

         if(!Interpolate || (i>0 && y==iBarShift(NULL,TimeFrame,Time[i-1])))
            continue;
#define _interpolate(buff) buff[i+k] = buff[i]+(buff[i+n]-buff[i])*k/n
         int n,k;
         datetime time = iTime(NULL,TimeFrame,y);
         for(n = 1; (i+n)<Bars && Time[i+n] >= time; n++)
            continue;
         for(k = 1; k<n && (i+n)<Bars && (i+k)<Bars; k++)
           {
            _interpolate(Buffer1);
            _interpolate(Buffer2);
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

   for(int pos=limit; pos >= 0; pos--)
     {
      if(jurik)
        {
         maOpen  = iSmooth(Open[pos], Length,Phase,pos,0);
         maClose = iSmooth(Close[pos],Length,Phase,pos,10);
         maLow   = iSmooth(Low[pos],  Length,Phase,pos,20);
         maHigh  = iSmooth(High[pos], Length,Phase,pos,30);
        }
      else
        {
         maOpen  = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_OPEN, pos);
         maClose = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_CLOSE,pos);
         maLow   = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_LOW,  pos);
         maHigh  = iMA(NULL,0,MaPeriod,0,MaMetod,PRICE_HIGH, pos);
        }

      if(BetterFormula)
        {
         if(maHigh!=maLow)
            haClose = (maOpen+maClose)/2+(((maClose-maOpen)/(maHigh-maLow))*MathAbs((maClose-maOpen)/2));
         else
            haClose = (maOpen+maClose)/2;
        }
      else
         haClose = (maOpen+maHigh+maLow+maClose)/4;
      haOpen  = (Buffer3[pos+1]+Buffer4[pos+1])/2;
      haHigh  = fmax(maHigh,fmax(haOpen,haClose));
      haLow   = fmin(maOpen,fmin(haOpen,haClose));

      if(haOpen<haClose)
        {
         Buffer1[pos]=haLow;
         Buffer2[pos]=haHigh;
        }
      else
        {
         Buffer1[pos]=haHigh;
         Buffer2[pos]=haLow;
        }
      Buffer3[pos]=haOpen;
      Buffer4[pos]=haClose;
      //
      //
      //
      //
      //

      if(Step>0)
        {
         if(MathAbs(Buffer1[pos]-Buffer1[pos+1]) < Step*pointModifier*_Point)
            Buffer1[pos]=Buffer1[pos+1];
         if(MathAbs(Buffer2[pos]-Buffer2[pos+1]) < Step*pointModifier*_Point)
            Buffer2[pos]=Buffer2[pos+1];
         if(MathAbs(Buffer3[pos]-Buffer3[pos+1]) < Step*pointModifier*_Point)
            Buffer3[pos]=Buffer3[pos+1];
         if(MathAbs(Buffer4[pos]-Buffer4[pos+1]) < Step*pointModifier*_Point)
            Buffer4[pos]=Buffer4[pos+1];
        }
      trend[i] = trend[i+1];
      if(Buffer1[i]>Buffer2[i])
         trend[i] = -1;
      if(Buffer1[i]<Buffer2[i])
         trend[i] =  1;
     }
//
//
//
//
//

   if(alertsOn)
     {
      if(alertsOnCurrent)
         int whichBar = 0;
      else
         whichBar = 1;

      //
      //
      //
      //
      //

      if(trend[whichBar] != trend[whichBar+1])
         if(trend[whichBar] == 1)
            doAlert("up");  //up
         else
            doAlert("down");  //down
     }
   return(0);
  }

//
//
//

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void doAlert(string doWhat)
  {
   static string   previousAlert="nothing";
   static datetime previousTime;
   string message;

   if(previousAlert != doWhat || previousTime != Time[0])
     {
      previousAlert  = doWhat;
      previousTime   = Time[0];

      //
      //
      //
      //
      //

      message = timeFrameToString(_Period)+" "+_Symbol+" at "+TimeToStr(TimeLocal(),TIME_SECONDS)+" heiken ashi jurik smoothed trend changed to "+doWhat;
      if(alertsMessage)
         Alert(message);
      if(alertsEmail)
         SendMail(_Symbol+" heiken ashi jurik smoothed ",message);
      if(alertsSound)
         PlaySound("alert2.wav");
     }
  }

//
//
//

double wrk[][40];
#define bsmax  5
#define bsmin  6
#define volty  7
#define vsum   8
#define avolty 9


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double iSmooth(double price, double length, double phase, int i, int s=0)
  {
   if(length <=1)
      return(price);
   if(ArrayRange(wrk,0) != Bars)
      ArrayResize(wrk,Bars);

   int r = Bars-i-1;
   if(r==0)
     {
      for(int k=0; k<7; k++)
         wrk[r][k+s]=price;
      for(; k<10; k++)
         wrk[r][k+s]=0;
      return(price);
     }


   double len1   = MathMax(MathLog(MathSqrt(0.5*(length-1)))/MathLog(2.0)+2.0,0);
   double pow1   = MathMax(len1-2.0,0.5);
   double del1   = price - wrk[r-1][bsmax+s];
   double del2   = price - wrk[r-1][bsmin+s];
   double div    = 1.0/(10.0+10.0*(MathMin(MathMax(length-10,0),100))/100);
   int    forBar = MathMin(r,10);

   wrk[r][volty+s] = 0;
   if(MathAbs(del1) > MathAbs(del2))
      wrk[r][volty+s] = MathAbs(del1);
   if(MathAbs(del1) < MathAbs(del2))
      wrk[r][volty+s] = MathAbs(del2);
   wrk[r][vsum+s] =  wrk[r-1][vsum+s] + (wrk[r][volty+s]-wrk[r-forBar][volty+s])*div;

//
   wrk[r][avolty+s] = wrk[r-1][avolty+s]+(2.0/(MathMax(4.0*length,30)+1.0))*(wrk[r][vsum+s]-wrk[r-1][avolty+s]);
   if(wrk[r][avolty+s] > 0)
      double dVolty = wrk[r][volty+s]/wrk[r][avolty+s];
   else
      dVolty = 0;
   if(dVolty > MathPow(len1,1.0/pow1))
      dVolty = MathPow(len1,1.0/pow1);
   if(dVolty < 1)
      dVolty = 1.0;

//

   double pow2 = MathPow(dVolty, pow1);
   double len2 = MathSqrt(0.5*(length-1))*len1;
   double Kv   = MathPow(len2/(len2+1), MathSqrt(pow2));

   if(del1 > 0)
      wrk[r][bsmax+s] = price;
   else
      wrk[r][bsmax+s] = price - Kv*del1;
   if(del2 < 0)
      wrk[r][bsmin+s] = price;
   else
      wrk[r][bsmin+s] = price - Kv*del2;

//

   double R     = MathMax(MathMin(phase,100),-100)/100.0 + 1.5;
   double beta  = 0.45*(length-1)/(0.45*(length-1)+2);
   double alpha = MathPow(beta,pow2);

   wrk[r][0+s] = price + alpha*(wrk[r-1][0+s]-price);
   wrk[r][1+s] = (price - wrk[r][0+s])*(1-beta) + beta*wrk[r-1][1+s];
   wrk[r][2+s] = (wrk[r][0+s] + R*wrk[r][1+s]);
   wrk[r][3+s] = (wrk[r][2+s] - wrk[r-1][4+s])*MathPow((1-alpha),2) + MathPow(alpha,2)*wrk[r-1][3+s];
   wrk[r][4+s] = (wrk[r-1][4+s] + wrk[r][3+s]);

//

   return(wrk[r][4+s]);
  }


string sTfTable[] = {"M1","M5","M15","M30","H1","H4","D1","W1","MN"};
int    iTfTable[] = {1,5,15,30,60,240,1440,10080,43200};

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string timeFrameToString(int tf)
  {
   for(int i=ArraySize(iTfTable)-1; i>=0; i--)
      if(tf==iTfTable[i])
         return(sTfTable[i]);
   return("");
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int timeFrameValue(int _tf)
  {
   int add  = (_tf>=0) ? 0 : MathAbs(_tf);
   if(add != 0)
      _tf = _Period;
   int size = ArraySize(iTfTable);
   int i =0;
   for(; i<size; i++)
      if(iTfTable[i]==_tf)
         break;
   if(i==size)
      return(_Period);
   return(iTfTable[(int)MathMin(i+add,size-1)]);
  }
//+------------------------------------------------------------------+
