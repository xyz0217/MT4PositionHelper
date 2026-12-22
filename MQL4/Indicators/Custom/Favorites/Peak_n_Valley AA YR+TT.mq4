//+------------------------------------------------------------------+
//|                                            peak_n_valley_IND.mq4 |
//+------------------------------------------------------------------+
#property copyright   "© 2014, Gold_Specialist   © Yaroslavik, Tankk,   17 июля 2019,   http://forexsystemsru.com/" 
#property link        "https://forexsystemsru.com/indikatory-foreks/86203-indikatory-sobranie-sochinenii-tankk.html"   ///"https://forexsystemsru.com/1259817-post7617.html"   ///https://forexsystemsru.com/1198113-post65.html"   //http://forexsystemsru.com/indikatory-foreks-f41/"   //#property link        "https://forexsystemsru.com/1242968-post6662.html"  //http://forexsystemsru.com/indikatory-foreks-f41/" 
#property description "Асимметричный Фрактал: PeakValleyPeriod = количество свечей слева от пика/дна."
#property description "Количество свечей справа = PeakValleyPeriod/DividerForPeriod = Фрактал сформирован!"
#property description "SIGNALBAR скорректирован + PeakValleyPeriod/DividerForPeriod."  
#property description "Фрактал вверх — это серия, из как минимум, пяти последовательных баров," 
#property description "где непосредственно перед самым высоким максимумом, и сразу же после него," 
#property description "находятся по два бара с более низкими максимумами."
#property description "Противоположная конфигурация соответствует фракталу вниз."
#property description " "  //* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * "
#property description "Почта:  tualatine@mail.ru" 
#property version  "1.23"
//------
#property indicator_chart_window
#property indicator_buffers 2
//------
////#property indicator_color1  clrLimeGreen  //Blue
////#property indicator_color2  clrRed
//////------
////#property indicator_width1  1
////#property indicator_width2  1
//+------------------------------------------------------------------+
//***                 Custom indicator ENUM settings               ***
//+------------------------------------------------------------------+
enum showARR { HideArrows, aINSIDE, aCENTER, aOUTSIDE };  //enum showAR { aDoNotCALC, HideArrows, aOnCHART, aOnINDIK };  
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+

extern int PeakValleyPeriod  =  24;
extern int DividerForPeriod  =  3;

extern showARR   ShowArrows  =  aOUTSIDE;  ///    
/*extern*/ int     ARROWBAR  =  0;   //На каком баре рисовать Стрелку: =0 - рисовать на текущем (до закрытия - может исчезнуть)       
extern color      PeakColor  =  clrCrimson,   //Magenta;    //Gold;    //Red;   //HotPink;  //Orange;   //SlateBlue;   //DodgerBlue;   //;   //Lavender;  //
                  VallColor  =  clrPaleGreen;   //LightCyan,  //Blue, //Aqua,    //White,   //DarkTurquoise,  //LimeGreen,  //FireBrick,   //,   // 
extern int      PeakVallGap  =  2,    //Дистанция от High/Low свечи    
                   PeakCode  =  117,  //233,  //241,  //217,  //147,  116, 117, 234,   //226
                   PeakSize  =  1,    
                   VallCode  =  117,  //234,  //242,  //218,   //181,  233,   //225
                   ValleySize  =  1;    

extern string     SoundFile  =  "alert2.wav";   //"news.wav";  //"expert.wav";  //   //"stops.wav"   //
extern int        SIGNALBAR  =  0;   //На каком баре сигналить....
extern bool   AlertsMessage  =  false,   //false,    
                AlertsSound  =  false,   //false,
                AlertsEmail  =  false,
               AlertsMobile  =  false;
                     
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
double PB[], VB[];   int ARB, SGB;   datetime TimeBar=0;      
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
int OnInit()
{
   PeakValleyPeriod = fmax(PeakValleyPeriod,1);   
   DividerForPeriod = fmax(DividerForPeriod,2);   
   ARB = ARROWBAR;  SGB = SIGNALBAR + (PeakValleyPeriod/DividerForPeriod);                                                                    
//------   
  	IndicatorBuffers(2);    IndicatorDigits(Digits);   if (Digits==3 || Digits==5) IndicatorDigits(Digits-1);
//------ 2 распределенных буфера индикатора 
                           int ART=DRAW_NONE;  if (ShowArrows!=0) ART=DRAW_ARROW;
   SetIndexBuffer(0,PB);   SetIndexStyle(0,ART,EMPTY,PeakSize,PeakColor);  SetIndexArrow(0,PeakCode);   SetIndexLabel(0,"PEAK  ["+(string)PeakValleyPeriod+"/"+(string)DividerForPeriod+"]");   //SetIndexShift(2,Shift2);
   SetIndexBuffer(1,VB);   SetIndexStyle(1,ART,EMPTY,ValleySize,VallColor);  SetIndexArrow(1,VallCode);   SetIndexLabel(1,"VALLEY  ["+(string)PeakValleyPeriod+"/"+(string)DividerForPeriod+"]");   //SetIndexShift(3,Shift2);
//------   
   for (int i=0; i<=1; i++) SetIndexEmptyValue(i,0);
//------ "короткое имя" для DataWindow и подокна индикатора + и/или "уникальное имя индикатора"
   IndicatorShortName(WindowExpertName()+" ["+(string)PeakValleyPeriod+"/"+(string)DividerForPeriod+"]");       
//------   
return(INIT_SUCCEEDED);
}
//+------------------------------------------------------------------+
int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime &time[],
                const double &open[],
                const double &high[],
                const double &low[],
                const double &close[],
                const long &tick_volume[],
                const long &volume[],
                const int &spread[])
{
//---
   double PeakBuffer[], ValleyBuffer[];
   double FastShift = NormalizeDouble((PeakValleyPeriod/DividerForPeriod),0);
   double PVDomain = PeakValleyPeriod*5;
   int i, TotalBar = Bars-PVDomain;
   //---
   ArrayResize(PeakBuffer,TotalBar);
   ArrayResize(ValleyBuffer,TotalBar);
   //---
   for (i=0; i<TotalBar; i++)
    {
     PeakBuffer[i] = PeakFunction(i,PeakValleyPeriod,FastShift,PVDomain);
     ValleyBuffer[i] = ValleyFunction(i,PeakValleyPeriod,FastShift,PVDomain);
    }
//---
   ChartRedraw();
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+

   if (AlertsMessage || AlertsEmail || AlertsMobile || AlertsSound) 
    {  ///string sufix;   ////
     string messageDN = WindowExpertName()+" << "+_Symbol+", "+stringMTF(_Period)+"  << there is a PEAK";   ///Fractal UP << SELL";   
     string messageUP = WindowExpertName()+" >> "+_Symbol+", "+stringMTF(_Period)+"  >> there is a VALLEY";   ///Fractal LO >> BUY";   
   //------
     if (TimeBar!=Time[0] && PB[SGB] != 0) {
         if (AlertsMessage) Alert(messageDN);
         if (AlertsEmail)   SendMail(_Symbol,messageDN);
         if (AlertsMobile)  SendNotification(messageDN);
         if (AlertsSound)   PlaySound(SoundFile);   //"stops.wav"   //"news.wav"
         TimeBar=Time[0]; }  //return(0);
   //------
     else 
     if (TimeBar!=Time[0] && VB[SGB] != 0) { 
         if (AlertsMessage) Alert(messageUP);
         if (AlertsEmail)   SendMail(_Symbol,messageUP);
         if (AlertsMobile)  SendNotification(messageUP);
         if (AlertsSound)   PlaySound(SoundFile);   //"stops.wav"   //"news.wav"
         TimeBar=Time[0]; }  //return(0);
    }  ///*конец* АЛЕРТОВ для всех.....            
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
   ChartRedraw();
//---
return(rates_total);
}
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
// calculate peak
double PeakFunction(int i, int PeriodPV, int ShiftFast, int DomainPV)
{
   double Peak=0;   int bsPeak=0;
   
   for (int pw=i+ShiftFast; pw<=i+DomainPV; pw++)
    {
     PB[pw]=0;  
     if (iHigh(NULL,0,pw) >= High[iHighest(NULL,0,MODE_HIGH,ShiftFast,pw-ShiftFast)])
      {
       if (iHigh(NULL,0,pw) >= High[iHighest(NULL,0,MODE_HIGH,ShiftFast,pw+1)])
        {
         for (int Apw=pw-ShiftFast; Apw>=pw-(PeriodPV-ShiftFast); Apw--)
           if (iHigh(NULL,0,pw) == High[iHighest(NULL,0,MODE_HIGH,PeriodPV,Apw)])
            {
             Peak = iHigh(NULL,0,pw);
             bsPeak = pw;
             PB[pw] = setArrow("sell",pw);  //Peak;
             break;
            }
          if (bsPeak>0) break;   else continue;   
        }
      }
    }   
return(Peak);
}

//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
// calculate valley
double ValleyFunction(int i, int PeriodPV, int ShiftFast, int DomainPV)
{
   double Valley=0;   int bsValley=0;
   
   for (int vw=i+ShiftFast; vw<=i+DomainPV; vw++)
    {
     VB[vw]=0;
     if (iLow(NULL,0,vw) <= Low[iLowest(NULL,0,MODE_LOW,ShiftFast,vw-ShiftFast)])
      {
       if (iLow(NULL,0,vw) <= Low[iLowest(NULL,0,MODE_LOW,ShiftFast,vw+1)])
        {
         for (int Avw=vw-ShiftFast; Avw>=vw-(PeriodPV-ShiftFast); Avw--)
           if (iLow(NULL,0,vw) == Low[iLowest(NULL,0,MODE_LOW,PeriodPV,Avw)])
            {
             Valley = iLow(NULL,0,vw);
             bsValley = vw;
             VB[vw] = setArrow("buy",vw);  //Valley;
             break;
            }
          if (bsValley>0) break;   else continue;      
         }
      }
    }
return(Valley);
}
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
double setArrow(string BuySell, int i)
{
   double arrUP, arrDN, exit;   
   double GAP=PeakVallGap*_Point;   if (Digits==3 || Digits==5) GAP*=10;
   //---
   switch(ShowArrows)
    {  ////enum showARR { HideArrows, aINSIDE, aCENTER, aOUTSIDE };
     case 0: arrUP=888;                 arrDN=-888;  break;
     case 1: arrUP=High[i]+GAP;         arrDN=Low[i]-GAP; break;
     case 2: arrUP=(High[i]+Low[i])/2;  arrDN=(High[i]+Low[i])/2; break;
     case 3: arrUP=Low[i]-GAP;          arrDN=High[i]+GAP; break;
    } 
   //---
   if (BuySell=="buy")  exit = arrUP;
   if (BuySell=="sell") exit = arrDN;
//---   
return(exit);
}      
//+------------------------------------------------------------------+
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
//+------------------------------------------------------------------+