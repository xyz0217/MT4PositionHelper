//GetZZarr(T, 3,sym,period,12);//数组名 数量
void GetZZarr(double &myarr[], const int zs = 0, const string symbol = NULL, const ENUM_TIMEFRAMES period = PERIOD_CURRENT, int Depth = 12)
  {
   if(Depth <= 3)
      Depth = 12;
   double zzprice;//价格
   ArrayResize(myarr, zs + 1);//重新定义数组大小
   for(int i = 0, j = 0 ; i < iBars(symbol, period); i++)
     {
      zzprice =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 0, i);
      if(zzprice != 0)
        {
         myarr[j] = zzprice;//第一次为0
         j ++;
         if(j > zs)
            return;
        }
     }
  }
//
void GetZZUParr(double &myarr[], const int zs = 0, const string symbol = NULL, const ENUM_TIMEFRAMES period = PERIOD_CURRENT, int Depth = 12)
  {
   if(Depth <= 3)
      Depth = 12;
   double zz0;//价格
   ArrayResize(myarr, zs + 1);//重新定义数组大小
   for(int i = 0, j = 0 ; i < iBars(symbol, period); i++)
     {
      zz0 =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 0, i);
      if(zz0 != 0)
        {
         myarr[j] = zz0;//第一次为0
         j ++;
         if(j > zs)
            return;
        }
     }
  }
//
void GetZZDNarr(double &myarr[], const int zs = 0, const string symbol = NULL, const ENUM_TIMEFRAMES period = PERIOD_CURRENT, int Depth = 12)
  {
   if(Depth <= 3)
      Depth = 12;
   double zz1;//价格
   ArrayResize(myarr, zs + 1);//重新定义数组大小
   for(int i = 0, j = 0 ; i < iBars(symbol, period); i++)
     {
      zz1 =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 1, i);
      if(zz1 != 0)
        {
         myarr[j] = zz1;//第一次为0
         j ++;
         if(j > zs)
            return;
        }
     }
  }
//+------------------------------------------------------------------+
