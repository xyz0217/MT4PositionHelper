//+------------------------------------------------------------------+
//|                                            Bheurekso_pattern.mq4 |
//|                                                   Nikelodeon     |
//|                                                                  |
//+------------------------------------------------------------------+
#property copyright "Nikelodeon"
#property link      ""

#property indicator_chart_window
#property indicator_buffers 2
#property indicator_color1  clrLime
#property indicator_color2  clrRed
//---- input parameters
extern int    MaxBars               = 500;//计算的最近多少根K线
extern bool   lines              = false;
bool   Dell                      = true;
extern string ___                = "Alerts";
extern bool   displayAlert       = false;
extern bool   alertsMessage      = true;
extern bool   alertsSound        = true;
extern bool   alertsNotify       = false;
extern bool   alertsEmail        = false;
extern string alertsSoundName    = "alert1.wav";
extern double arrowDisplacement  = 1.0;
extern double textDisplacement   = 1.5;
extern color  lineUpColor        = clrLimeGreen;
extern color  lineDnColor        = clrRed;
string prefix="Pattern_";

//----buffers
double ExtMapBuffer1[];
double ExtMapBuffer2[];
//+------------------------------------------------------------------+
//| Custom indicator initialization function                         |
//+------------------------------------------------------------------+
int init()
  {

   SetIndexStyle(0,DRAW_ARROW);
   SetIndexArrow(0,108);
   SetIndexBuffer(0,ExtMapBuffer1);
   SetIndexEmptyValue(0,0.0);
   SetIndexStyle(1,DRAW_ARROW);
   SetIndexArrow(1,108);
   SetIndexBuffer(1,ExtMapBuffer2);
   SetIndexEmptyValue(1,0.0);

   return(0);

  }
//+------------------------------------------------------------------+
//| Custor indicator deinitialization function                       |
//+------------------------------------------------------------------+
int deinit()
  {
//----
   ObjectsDeleteAll(0,prefix);

//----
   return(0);
  }

//+------------------------------------------------------------------+
//SetArrow(t[shift1],l[shift1]-15*Point,241,LIME);
void SetArrow(int sh, datetime tm, double pr, int cod,color clr)
  {
   ObjectCreate(prefix+"Arrow-"+sh,OBJ_ARROW,0,tm,pr);
   ObjectSet(prefix+"Arrow-"+sh,OBJPROP_ARROWCODE,cod);
   ObjectSet(prefix+"Arrow-"+sh,OBJPROP_COLOR,clr);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void SetArrow1(int sh, datetime tm, double pr, int cod,color clr)
  {
   ObjectCreate(prefix+"Arrow+"+sh,OBJ_ARROW,0,tm,pr);
   ObjectSet(prefix+"Arrow+"+sh,OBJPROP_ARROWCODE,cod);
   ObjectSet(prefix+"Arrow+"+sh,OBJPROP_COLOR,clr);
  }

//SetText(t[shift1],l[shift1]-28*Point,"Engulfing",LIME);
void SetText(int sh,datetime tm,double pr,string text,color clr)
  {
   ObjectCreate(prefix+"x"+sh,OBJ_TEXT,0,tm,pr);
   ObjectSetText(prefix+"x"+sh,text);
   ObjectSet(prefix+"x"+sh,OBJPROP_COLOR,clr);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void SetText1(int sh,datetime tm,double pr,string text,color clr)
  {
   ObjectCreate(prefix+"y"+sh,OBJ_TEXT,0,tm,pr);
   ObjectSetText(prefix+"y"+sh,text);
   ObjectSet(prefix+"y"+sh,OBJPROP_COLOR,clr);
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void Setline(int sh,datetime tm,double pr,datetime tm1,double pr1, color clr)
  {
   ObjectCreate(prefix+"-"+sh,OBJ_TREND,0,tm,pr,tm1,pr1,clr);
   ObjectSet(prefix+"-"+sh,7,STYLE_SOLID);
   ObjectSet(prefix+"-"+sh,10,false);
   ObjectSet(prefix+"-"+sh,6,clr);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void Setline1(int sh,datetime tm,double pr,datetime tm1,double pr1, color clr)
  {
   ObjectCreate(prefix+"+"+sh,OBJ_TREND,0,tm,pr,tm1,pr1,clr);
   ObjectSet(prefix+"+"+sh,7,STYLE_SOLID);
   ObjectSet(prefix+"+"+sh,10,false);
   ObjectSet(prefix+"+"+sh,6,clr);
  }

//+------------------------------------------------------------------+
//| Custom indicator iteration function                              |
//+------------------------------------------------------------------+
int start()
  {
   int counted_bars=IndicatorCounted();
//---- check for possible errors
   if(counted_bars<0)
      return(-1);
//---- the last counted bar will be recounted
   if(counted_bars>0)
      counted_bars--;
//----
   int myBars=0, StartBar=0;//, Kedip(false);
   int shift=0, shift1=0, shift2=0, shift3=0;
   bool BullEngulf=False, MorningStar=False, BullPierce=False, Hammer=False,Name=false,Arrow=false;
   bool BearEngulf=False, EveningStar=False, DarkCloud=False, Shooter=False,Name1=false,Arrow1=false;
   bool BullHarami=False, BearHarami=false, BullCross=false, BearCross=false,up=false,down=false;
   int limit,n,a,b,x, doji=false;
   double  l[1000],h[1000];

   int p3[100],x1[100];
   p3[1]=0;
   /*
   if(myBars!=Bars)
     {
      myBars=Bars;
     }*/

   if(counted_bars==0)
      limit=MaxBars;
   else
      limit=Bars-counted_bars;

   if(Volume[0]==2)
     {
      ObjectsDeleteAll(0,prefix);
      limit=MaxBars;
     }

// limit=step;//Bars-counted_bars;
//Print("limit= ",limit);
   for(shift=limit; shift>=0; shift--)
     {
      // Manjakan MT
      shift1=shift+1;
      shift2=shift+2;
      shift3=shift+3;

      //*** periksa pola bullish***
      //***************************
      //Îïðåäåëåíèå ðûíî÷íîé òåíäåíöèè
      //Â ÍØ ìîæíî îòôèëüòðîâàòü äëÿ ïðîãíîçà áóäóùå¸ íà âðåìÿ
      if((iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift)>iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift1)) &&
         (iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift1)>iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift2)) &&
         (iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift2)>iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift3)))
         up=true;
      else
         up=false;
      if((iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift)<iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift1)) &&
         (iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift1)<iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift2)) &&
         (iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift2)<iMA(NULL,0,5,0,MODE_EMA,PRICE_CLOSE,shift3)))
         down=true;
      else
         down=false;

      if(5    == Period())
        {
         a=7;    //a=text b= arrows
         b=3;
        }
      if(15   == Period())
        {
         a=15;
         b=5;
        }
      if(60   == Period())
        {
         a=25;
         b=15;
        }
      if(240  == Period())
        {
         a=30;
         b=20;
        }
      if(1440 == Period())
        {
         a=35;
         b=25;
        }


      //Âûÿâëåíèÿ âñåõ ìîäåëåé
      //Õàðàìè Ââåðõ
      if((down)&&(Open[shift2]>Close[shift2]) && (Open[shift1]>Close[shift2]) && (Close[shift1]<Open[shift2]) &&
         (Close[shift1]>Open[shift1]))
         BullHarami=true;
      else
         BullHarami=false;

      //Ïðîíèêàþùèå ëèíèè áû÷êîâ

      if((Open[shift2]>Close[shift2]) && (Open[shift1]>Close[shift2])&& (Open[shift1]<Open[shift2])&& (Close[shift1]>Open[shift2]))
         BullCross=true;
      else
         BullCross=false;

      //--- Bullish Engulfing (2 bars)
      if((Close[shift2]<Open[shift2]) && (Open[shift1]<Close[shift2]) && //| l[shift1] < l[shift2]) &
         (Close[shift1]>Open[shift2]))
         BullEngulf=True;
      else
         BullEngulf=False;

      //--- Bullish Piercing (2 bars) cuma cari kalo ga ada BullEngulf
      if(!BullEngulf)
        {
         if((Close[shift2]<Open[shift2]) && (Close[shift1]>Open[shift1]) &&
            ((Open[shift1]<Close[shift2]) /*|| (Low[shift1]<Low[shift2])*/) &&
            (Close[shift1]>Close[shift2]+((Open[shift2]-Close[shift2])/2)))
            BullPierce=True;
         else
            BullPierce=False;
        }
      else
        {
         BullPierce=False;
        }

      // Morning Star (3 bars)
      if((Close[shift3]<Open[shift3]) && (Open[shift2]<Close[shift3]) && (Close[shift2]<Close[shift3]) &&
         ((Open[shift1]>Close[shift2]) && (Open[shift1]>Open[shift2])) && (Close[shift1]>=Close[shift3]))
         MorningStar=True;
      else
         MorningStar=False;

      // Hammer
      if((Open[shift1]-Low[shift1]>MathMax(High[shift1]-Close[shift1],Close[shift1]-Open[shift1])*3) &&
         (Close[shift1]-Low[shift1]>MathMax(High[shift1]-Close[shift1],Close[shift1]-Open[shift1])*3))
         Hammer=True;
      else
         Hammer=False;

      //*** periksa pola bearish***
      //***************************
      //Õàðàìè Âíèç
      if((up)&&(Open[shift2]<Close[shift2]) && (Open[shift1]<Close[shift2]) && (Close[shift1]>Open[shift2]) &&
         (Close[shift1]<Open[shift1]))
         BearHarami=true;
      else
         BearHarami=false;

      //Ïðîíèêàþùèå ëèíèè ìåäâåæàò

      if((Open[shift2]<Close[shift2]) && (Open[shift1]<Close[shift2])&&(Open[shift1]>Open[shift2])&& (Close[shift1]<Open[shift2]))
         BearCross=true;
      else
         BearCross=false;


      //--- Bearish Engulfing (2 bars)
      if((Close[shift2]>Open[shift2]) && (Close[shift1]<Open[shift1]) && (Open[shift1]>Close[shift2]) &&
         ((Close[shift1]<Open[shift2])))
         BearEngulf=True;
      else
         BearEngulf=False;

      //--- Bearish Dark Cloud (2 bars) cuma cari kalo ga ada BearEngulf
      if(!BearEngulf)
        {
         if((Close[shift2]>Open[shift2]) && ((Open[shift1]>Close[shift2]) /*|| (High[shift1]>High[shift2]*/) &&
            (Close[shift1]<Close[shift2]-((Close[shift2]-Open[shift2])/2)))
            DarkCloud=True;
         else
            DarkCloud=False;
        }
      else
        {
         DarkCloud=False;
        }

      // Evening Star (3 bars)
      if((Close[shift3]>Open[shift3]) && (Open[shift2]>Close[shift3]) && (Close[shift2]>Close[shift3]) &&
         ((Open[shift1]<Close[shift2]) && (Open[shift1]<Open[shift2])) && (Close[shift1]<Close[shift3]))
         EveningStar=True;
      else
         EveningStar=False;

      // Shooting Star
      if((up)&&(High[shift1]-Open[shift1]>MathMax(Close[shift1]-Low[shift1],Open[shift1]-Close[shift1])*3)&&
         (High[shift1]-Close[shift1]>MathMax(Close[shift1]-Low[shift1],Open[shift1]-Close[shift1])*3))
         Shooter=True;
      else
         Shooter=False;

      //ïîäòâåðæäåíèå
      if((BullEngulf || BullPierce || MorningStar || BullHarami || BullCross) &&
         (Close[shift]>Close[shift1])&& Close[shift]>Open[shift1])
        {
         //       ExtMapBuffer1[shift] = Low[shift]-7*Point;
         Name=true;
         Arrow=true;
        }
      else
        {ExtMapBuffer1[shift] = 0.0; Name=false; Arrow=false; }

      if((BearEngulf || DarkCloud || EveningStar || Shooter || BearHarami || BearCross) &&
         (Close[shift]<Close[shift1])&& Close[shift]<Open[shift1])
        {
         //       ExtMapBuffer2[shift] = High[shift]+7*Point;
         Name1=true;
         Arrow1=true;
        }
      else
        {ExtMapBuffer2[shift] = 0.0; Name1=false; Arrow1=false;}

      //Ïîäòâåðæäåíèå ìîëîòà îòäåëüíî

      if(Hammer)
        {
         if((down))
           {
            Name=true;
            Arrow=true;
           }
         //                        ExtMapBuffer1[shift] = Low[shift]-7*Point;}
         else
           {
            Name=false;
            Arrow=false;
           }
         if((up))
           {
            Name1=true;
            Arrow1=true;
           }

         //                ExtMapBuffer2[shift] = High[shift]+7*Point;}
         else
           {
            Name1=false;
            Arrow1=false;
           }
        }



      // Âûâîä ñâå÷íûõ ìîäåëåé íà ýêðàí
      // Ìîäåëè áûêîâ
      if(BullHarami)
        {
         if(Name)
           {
            n++;
            l[n]=Low[shift1];
            Setline(n,Time[shift1],l[n],Time[shift],l[n],lineUpColor);
            SetText(n,Time[shift1],Low[shift1]-textDisplacement*iATR(NULL,0,20,shift1),"BullHarami",Lime);
           }
         if(Arrow)
            SetArrow(n,Time[shift1],Low[shift1]-arrowDisplacement*iATR(NULL,0,20,shift1),241,Lime);
         if(displayAlert == true)
            DisplayAlert("Bull Harami",shift);
        }

      if(BullCross)
        {
         if(Name)
           {
            n++;
            SetText(n,Time[shift1],Low[shift1]-textDisplacement*iATR(NULL,0,20,shift1),"BullCross",Aqua);

            l[n]=Low[shift1];
            Setline(n,Time[shift1],l[n],Time[shift],l[n],lineUpColor);
           }

         if(Arrow)
            SetArrow(n,Time[shift1],Low[shift1]-arrowDisplacement*iATR(NULL,0,20,shift1),241,Aqua);
         if(displayAlert == true)
            DisplayAlert("Bull Cross",shift);
        }


      if(BullEngulf)
        {
         if(Name)
           {
            n++;
            l[n]=Low[shift1];
            Setline(n,Time[shift1],l[n],Time[shift],l[n],lineUpColor);
            SetText(n,Time[shift1],Low[shift1]-textDisplacement*iATR(NULL,0,20,shift1),"BullEngulf",DodgerBlue);
           }
         if(Arrow)
            SetArrow(n,Time[shift1],Low[shift1]-arrowDisplacement*iATR(NULL,0,20,shift1),241,DodgerBlue);
         if(displayAlert == true)
            DisplayAlert("Bullish Engulfing",shift);
        }
      if(BullPierce)
        {
         if(Name)
           {
            n++;
            l[n]=Low[shift1];
            Setline(n,Time[shift1],l[n],Time[shift],l[n],lineUpColor);
            SetText(n,Time[shift1],Low[shift1]-textDisplacement*iATR(NULL,0,20,shift1),"BullPierce",Aqua);
           }
         if(Arrow)
            SetArrow(n,Time[shift1],Low[shift1]-arrowDisplacement*iATR(NULL,0,20,shift1),241,Aqua);
         if(displayAlert == true)
            DisplayAlert("Bullish Piercing",shift);
        }


      if(MorningStar)
        {
         if(Name)
           {
            n++;
            SetText(n,Time[shift2],Low[shift2]-textDisplacement*iATR(NULL,0,20,shift2),"MorningStar",Aqua);
            l[n]=Low[shift2];
            Setline(n,Time[shift2],l[n],Time[shift],l[n],lineUpColor);
           }

         if(Arrow)
            SetArrow(n,Time[shift2],Low[shift2]-arrowDisplacement*iATR(NULL,0,20,shift2),241,Aqua);
         if(displayAlert == true)
            DisplayAlert("Morning Star",shift);
        }


      if(Hammer)
        {
         if(Name)
           {
            n++;
            SetText(n,Time[shift1],Low[shift1]-textDisplacement*iATR(NULL,0,20,shift1),"Hammer",OrangeRed);
            l[n]=Low[shift1];
            Setline(n,Time[shift1],l[n],Time[shift],l[n],lineUpColor);
           }

         if(Arrow)
            SetArrow(n,Time[shift1],Low[shift1]-arrowDisplacement*iATR(NULL,0,20,shift1),241,OrangeRed);
         if(displayAlert == true)
            DisplayAlert("Bullish Hammer",shift);
        }
      ///
      ////////////////////////////////////////////////////////////////////////////////////
      //

      //ìîäåëè ìåäâåäåé
      if(BearHarami)
        {
         if(Name1)
           {
            x++;
            h[x]=High[shift1];
            Setline1(x,Time[shift1],h[x],Time[shift],h[x],lineDnColor);

            SetText1(x,Time[shift1],High[shift1]+textDisplacement*iATR(NULL,0,20,shift1),"BearHarami",Crimson);
           }
         if(Arrow1)
            SetArrow1(x,Time[shift1],High[shift1]+arrowDisplacement*iATR(NULL,0,20,shift1),242,Crimson);
         if(displayAlert == true)
            DisplayAlert("Bear Harami",shift);
        }

      if(BearCross)
        {
         if(Name1)
           {
            x++;
            SetText1(x,Time[shift1],High[shift1]+textDisplacement*iATR(NULL,0,20,shift1),"BearCross",Crimson);
            h[x]=High[shift1];
            Setline1(x,Time[shift1],h[x],Time[shift],h[x],lineDnColor);
           }

         if(Arrow1)
            SetArrow1(x,Time[shift1],High[shift1]+arrowDisplacement*iATR(NULL,0,20,shift1),242,Crimson);
         if(displayAlert == true)
            DisplayAlert("Bear Cross",shift);
        }


      if(Hammer)
        {
         if(Name1)
           {
            x++;
            SetText1(x,Time[shift1],High[shift1]+textDisplacement*iATR(NULL,0,20,shift1),"Hammer",OrangeRed);

            h[x]=High[shift1];
            Setline1(x,Time[shift1],h[x],Time[shift],h[x],lineDnColor);
           }
         if(Arrow1)
            SetArrow1(x,Time[shift1],High[shift1]+arrowDisplacement*iATR(NULL,0,20,shift1),242,OrangeRed);
         if(displayAlert == true)
            DisplayAlert("Bearish Hammer",shift);
        }


      if(BearEngulf)
        {
         if(Name1)
           {
            x++;
            h[x]=High[shift1];
            Setline1(x,Time[shift1],h[x],Time[shift],h[x],lineDnColor);

            SetText1(x,Time[shift1],High[shift1]+textDisplacement*iATR(NULL,0,20,shift1),"BearEngulf",Crimson);
           }
         if(Arrow1)
            SetArrow1(x,Time[shift1],High[shift1]+arrowDisplacement*iATR(NULL,0,20,shift1),242,Crimson);
         if(displayAlert == true)
            DisplayAlert("Bearish Engulfing",shift);
        }

      if(DarkCloud)
        {
         if(Name1)
           {
            x++;
            h[x]=High[shift1];
            Setline1(x,Time[shift1],h[x],Time[shift],h[x],Crimson);

            SetText1(x,Time[shift1],High[shift1]+textDisplacement*iATR(NULL,0,20,shift1),"DarkCloud",Crimson);
           }
         if(Arrow1)
            SetArrow1(x,Time[shift1],High[shift1]+arrowDisplacement*iATR(NULL,0,20,shift1),242,Crimson);
         if(displayAlert == true)
            DisplayAlert("Dark Cloud",shift);
        }


      if(EveningStar)
        {
         if(Name1)
           {
            x++;
            h[x]=High[shift2];
            Setline1(x,Time[shift2],h[x],Time[shift],h[x],Magenta);

            SetText1(x,Time[shift2],High[shift2]+textDisplacement*iATR(NULL,0,20,shift2),"EveningStar",Magenta);
           }
         if(Arrow1)
            SetArrow1(x,Time[shift2],High[shift2]+arrowDisplacement*iATR(NULL,0,20,shift2),242,Magenta);
         if(displayAlert == true)
            DisplayAlert("Evening Star",shift);
        }

      if((Shooter))
        {
         if(Name1)
           {
            x++;
            SetText1(x,Time[shift1],High[shift1]+textDisplacement*iATR(NULL,0,20,shift1),"Shooter",OrangeRed);

            h[x]=High[shift1];
            Setline1(x,Time[shift1],h[x],Time[shift],h[x],lineDnColor);
           }

         if(Arrow1)
            SetArrow1(x,Time[shift1],High[shift1]+arrowDisplacement*iATR(NULL,0,20,shift1),242,OrangeRed);
         if(displayAlert == true)
            DisplayAlert("Shooting Star",shift);
        }


      //
      //
      //
      //
      //

      if(lines)
        {
         ObjectMove(prefix+"-"+n, 1,Time[1],l[n]);
         ObjectMove(prefix+"+"+x, 1,Time[1],h[x]);
         for(int i=1; i<100; i++)
           {
            if(Close[shift]<l[i])
              {
               ObjectSet(prefix+"-"+i,6,DodgerBlue);
               ObjectSet(prefix+"-"+i,7,STYLE_DASHDOT);
               ObjectSet(prefix+"x"+i,OBJPROP_COLOR,DarkBlue);
               ObjectSet(prefix+"Arrow-"+i,OBJPROP_COLOR,DodgerBlue);

               if(Dell)
                 {
                  ObjectDelete(prefix+"-"+i);
                  ObjectDelete(prefix+"x"+i);
                  ObjectDelete(prefix+"Arrow-"+i);
                 }

              }

           }
         for(int q=1; q<100; q++)
           {

            if(Close[shift]>h[q])
              {
               ObjectSet(prefix+"+"+q,6,White);
               ObjectSet(prefix+"+"+q,7,STYLE_DASHDOT);
               ObjectSet(prefix+"y"+q,OBJPROP_COLOR,White);
               ObjectSet(prefix+"Arrow+"+q,OBJPROP_COLOR,White);

               if(Dell)
                 {
                  ObjectDelete(prefix+"+"+q);
                  ObjectDelete(prefix+"y"+q);
                  ObjectDelete(prefix+"Arrow+"+q);
                 }

              }


           }

        }  // Tampilkan disaat ada konfirmasi.

      StartBar-=1;
     }

//Comment(p3[1],p3[2],p3[3],p3[4],p3[5],p3[6],p3[7],) ;
//Comment(x1[1],x1[2],x1[3],x1[4],x1[5],x1[6],x1[7],) ;

//----
   return(0);
  }

//
//
//
//
//

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void DisplayAlert(string doWhat, int shift)
  {
//Print(doWhat," shift ",shift);
   string message;
   static datetime lastAlertTime;
   if(shift < 1 && Time[0] != lastAlertTime)
     {
      //////////////////////
      if(message=="Bear Cross")
         Print(message," ",TimeCurrent());
      if(message=="Bull Cross")
         Print(message," ",TimeCurrent());
      if(message=="Bullish Engulfing")
         Print(message," ",TimeCurrent());
      if(message=="Bearish Engulfing")
         Print(message," ",TimeCurrent());
      if(message=="Dark Cloud")
         Print(message," ",TimeCurrent());
      //////////////////////
      message =  StringConcatenate(Symbol()," Candlestick ",doWhat);
      if(alertsMessage)
         Alert(message);
      if(alertsNotify)
         SendNotification(message);
      if(alertsEmail)
         SendMail(message,message);
      if(alertsSound)
         PlaySound(alertsSoundName);
      lastAlertTime = Time[0];
     }
  }

//
//
//
//
//

//+------------------------------------------------------------------+
