//
bool 存在订单(const int tickct)
  {
   for(int i = 0; i < OrdersTotal(); i++)
     {
      if(!OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
         continue;//订单选择失败
      if(tickct == OrderTicket())
         return(true);
     }
   return(false);
  }
//穿越1分钟(NULL,0);//视为穿越
bool 穿越1分钟(const string symbol, const double price)
  {
   if(fmax(iHigh(symbol, PERIOD_M1, 0), iHigh(symbol, PERIOD_M1, 1)) > price && fmin(iLow(symbol, PERIOD_M1, 0), iLow(symbol, PERIOD_M1, 1)) < price) 
      return(true);
   else
      return(false);
  }
//四价(2, 2, NULL, 0,12);
double 四价(const int kfz = 2, const int h356l = 0, const string symbol = NULL, const int timeframe = PERIOD_CURRENT, const int Depth = 12)
  {
   double ht = 0.618;
   double h = 0, l = 0, h6 = 0, l6 = 0;
   if(kfz == 0)
     {
      h = iHigh(symbol, timeframe, 1);
      l = iLow(symbol, timeframe, 1);
      h6 = l + (h - l) * ht;
      l6 = h - (h - l) * ht;
     }
   if(kfz == 1)
     {
      h = GetFH(0, symbol, timeframe);
      l = GetFL(0, symbol, timeframe);
      h6 = l + (h - l) * ht;
      l6 = h - (h - l) * ht;
     }
   if(kfz == 2)
     {
      h = GetZZH(0, Depth, symbol, (ENUM_TIMEFRAMES)timeframe);
      l = GetZZL(0, Depth, symbol, (ENUM_TIMEFRAMES)timeframe);
      h6 = l + (h - l) * ht;
      l6 = h - (h - l) * ht;
     }
   switch(h356l)
     {
      case  0:
         return(h - l);
      case  1:
         return(h);
      case  2:
         return(h6);
      case  3:
         return(l6);
      case  4:
         return(l);
     }
   return(h - l);
  }
//
