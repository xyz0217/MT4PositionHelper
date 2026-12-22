//
bool K线低点抬高(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   int i = 0;
   for(; i < bars; i++)
     {
      if(iLow(NULL, period, i) < iLow(NULL, period, i + 1))
         break;
     }
   i22max[0] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }

//
bool  K线高点降低(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   int i = 0;
   for(; i < bars; i++)
     {
      if(iHigh(NULL, period, i) > iHigh(NULL, period, i + 1))
         break;
     }
   i22max[1] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }

//
//多少根的新高
bool  xingao(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   double K0H,  K0H_0;
   K0H_0 = iHigh(NULL, period, 0);//当前K线的最高价
   int i = 1;
   for(; i < bars; i++)
     {
      K0H = iHigh(NULL, period, i);
      if(K0H > K0H_0)
         break;
     }
   i22max[2] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }
//多少根的新低
bool xindi(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   double K0L_0,  K0L;
   K0L_0 = iLow(NULL, period, 0);//当前K线的最低价
   int i = 1;
   for(; i < bars; i++)
     {
      K0L = iLow(NULL, period, i);
      if(K0L < K0L_0)
         break;
     }
   i22max[3] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }
//穿越均线的位置函数,从0起步
bool MAup(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4, const int Ma = 14)
  {
   double K0H, K0L, iMa; //价格
   int i = 0;
   for(int j = 0 ; i < bars; i++)  //(初始变量,条件,执行)  //  i = 0;//初始位置 j = 0;//循环次数计数
     {
      K0H = iHigh(NULL, period, i);
      K0L = iLow(NULL, period, i);
      iMa = iMA(NULL, period, Ma, 0, MODE_SMA, PRICE_CLOSE, i);
      if(K0L < iMa)
         break;
     }
   i22max[4] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }
//穿越均线的位置函数,从0起步
bool MAdn(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4, const int Ma = 14)
  {
   double K0H, K0L, iMa; //价格
   int i = 0;
   for(int j = 0 ; i < bars; i++)  //(初始变量,条件,执行)  //  i = 0;//初始位置 j = 0;//循环次数计数
     {
      K0H = iHigh(NULL, period, i);
      K0L = iLow(NULL, period, i);
      iMa = iMA(NULL, period, Ma, 0, MODE_SMA, PRICE_CLOSE, i);
      if(K0H > iMa)
         break;
     }
   i22max[5] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }
//
bool 连续上分形降低(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   GetFHarr(T, can, NULL, period); //分型数组获取
   int i = 0;
   for(; i < can; i++)
     {
      if(T[i] > T[i + 1])
         break;
     }
   i22max[6] = i;
   if(i >= can)
      return(true);
   else
      return(false);
  }
//
bool 连续下分形抬高(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   GetFLarr(T, can, NULL, period);
   int i = 0;
   for(; i < can; i++)
     {
      if(T[i] < T[i + 1])
         break;
     }
   i22max[7] = i;
   if(i >= can)
      return(true);
   else
      return(false);
  }
//
bool 连续上zz降低(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   GetZZUParr(T, can, NULL, period); //分型数组获取
   int i = 0;
   for(; i < can; i++)
     {
      if(T[i] > T[i + 1])
         break;
     }
   i22max[8] = i;
   if(i >= can)
      return(true);
   else
      return(false);
  }
//
bool 连续下zz上涨(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   GetZZDNarr(T, can, NULL, period);
   int i = 0;
   for(; i < can; i++)
     {
      if(T[i] < T[i + 1])
         break;
     }
   i22max[9] = i;
   if(i >= can)
      return(true);
   else
      return(false);
  }
//
bool  连续阴线(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   int i = 0;
   for(; i < bars; i++)
     {
      if(iClose(NULL, period, i) > iOpen(NULL, period, i))
         break;
     }
   i22max[10] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }
//
bool 连续阳线(ENUM_TIMEFRAMES period = PERIOD_CURRENT, int can = 4)
  {
   int i = 0;
   for(; i < bars; i++)
     {
      if(iClose(NULL, period, i) < iOpen(NULL, period, i))
         break;
     }
   i22max[11] = i;
   if(i > can)
      return(true);
   else
      return(false);
  }
//12
bool 放量拉伸(ENUM_TIMEFRAMES period = PERIOD_CURRENT, double can = 2)
  {
   double bili = 0;
   if((iHigh(NULL, period, 1) - iLow(NULL, period, 1)) > 0)
      bili = (iHigh(NULL, period, 0) - iLow(NULL, period, 0)) / (iHigh(NULL, period, 1) - iLow(NULL, period, 1));
   a22flbmax = bili;
   if(bili >= can)
      return(true);
   else
      return(false);
  }
//13
bool 点差放大(ENUM_TIMEFRAMES period = PERIOD_CURRENT,double can = 200)
  {
   int spread = (int)SymbolInfoInteger(NULL, SYMBOL_SPREAD);
   i22max[13] = spread;
   if(spread > can)
      return(true);
   else
      return(false);
  }
//+------------------------------------------------------------------+
