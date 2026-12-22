//-----------------------------------------------------------------
//-----------------------------------------------------------------
#property copyright ""

#property indicator_chart_window
#property indicator_buffers 3
#property indicator_color1  clrTurquoise
#property indicator_color2  clrOrange
#property indicator_color3  clrOrange
#property indicator_width1  2
#property indicator_width2  2
#property indicator_width3  2
#property strict

extern ENUM_APPLIED_PRICE Price        = 0;               // Price to use
extern double             K            = 1;               // Filter
extern double             Sharpness    = 1;               // Sharpness

double val[],valda[],valdb[],state[],vel[];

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
   IndicatorBuffers(5);
   SetIndexBuffer(0,val);
   SetIndexBuffer(1,valda);
   SetIndexBuffer(2,valdb);
   SetIndexBuffer(3,state);
   SetIndexBuffer(4,vel);
   IndicatorDigits(_Digits);
   return(0);
}
int start()
{
   int counted_bars = IndicatorCounted();
      if(counted_bars < 0) return(-1);
      if(counted_bars > 0) counted_bars--;
           int limit = MathMin(Bars-counted_bars,Bars-1);
           
   //
   //
   //
   //
   //

/*   
   double value = iMA(NULL,0,1,0,MODE_SMA,Mode,draw_begin+1);
   
   for(i=draw_begin;i>=0;i--) {
   
      Distance =  iMA(NULL,0,1,0,MODE_SMA,Mode,i) - value;
      Error = value + Distance * MathSqrt(Sharpness*K/100);
      Velocity = Velocity + Distance*K/100;
      value = Error+Velocity;
      
      //color lines
      if (Velocity>0) {
         ExtMapBufferUp[i] = value; 
         //ExtMapBufferUp[i] = S; 
         ExtMapBufferDown[i] = EMPTY_VALUE;
         
         if (ExtMapBufferUp[i+1] == EMPTY_VALUE) ExtMapBufferUp[i+1] = ExtMapBufferDown[i+1]; 
      } else {
         ExtMapBufferUp[i] = EMPTY_VALUE; 
         ExtMapBufferDown[i] = value;
         //ExtMapBufferDown[i] = S;

         if (ExtMapBufferDown[i+1] == EMPTY_VALUE) ExtMapBufferDown[i+1] = ExtMapBufferUp[i+1]; 
      }
      
   }
*/
   
   if (state[limit]==-1) CleanPoint(limit,valda,valdb);
 	for(int i = limit; i>=0; i--) 
 	{
      double price = iMA(NULL,0,1,0,MODE_SMA,Price,i);
      if (i>=(Bars-1)) { vel[i] = 0; val[i] = price; continue; }
         double distance   = price - val[i+1];
         double error      = val[i+1] + distance * MathSqrt(Sharpness*K/100);
                  vel[i]   = vel[i+1] + distance*K/100;
                  val[i]   = error+vel[i];
                  valda[i] = EMPTY_VALUE;
                  valdb[i] = EMPTY_VALUE;
                  state[i] = state[i+1];
         if (vel[i]>0) state[i] =  1;
         if (vel[i]<0) state[i] = -1;
         if (state[i] ==-1) PlotPoint(i,valda,valdb,val);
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

void CleanPoint(int i,double& first[],double& second[])
{
   if (i>=Bars-3) return;
   if ((second[i]  != EMPTY_VALUE) && (second[i+1] != EMPTY_VALUE))
        second[i+1] = EMPTY_VALUE;
   else
      if ((first[i] != EMPTY_VALUE) && (first[i+1] != EMPTY_VALUE) && (first[i+2] == EMPTY_VALUE))
          first[i+1] = EMPTY_VALUE;
}

void PlotPoint(int i,double& first[],double& second[],double& from[])
{
   if (i>=Bars-2) return;
   if (first[i+1] == EMPTY_VALUE)
      if (first[i+2] == EMPTY_VALUE) 
            { first[i]  = from[i];  first[i+1]  = from[i+1]; second[i] = EMPTY_VALUE; }
      else  { second[i] =  from[i]; second[i+1] = from[i+1]; first[i]  = EMPTY_VALUE; }
   else     { first[i]  = from[i];                           second[i] = EMPTY_VALUE; }
}