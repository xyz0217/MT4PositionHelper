////+------------------------------------------------------------------+
//void a23无脑开仓()
//  {
//   bool yy = (iClose(NULL, PERIOD_D1, 0) > iOpen(NULL, PERIOD_D1, 0));
//   iLow(NULL, PERIOD_D1, 0)
//   bid
//   (iClose(NULL, PERIOD_D1, 0) > iOpen(NULL, PERIOD_D1, 0))
//   kaichang(b, "无脑开仓");
//  }
//前K价格
double qiankprice(const int inx = 21)
  {
   string symbol = NULL;
   ENUM_TIMEFRAMES period = PERIOD_CURRENT;
   double iH1 = iHigh(symbol, period, 1);
   double iO1 = iOpen(symbol, period, 1);
   double iC1 = iClose(symbol, period, 1);
   double iL1 = iLow(symbol, period, 1);
   double iHL6 = (iH1 - iL1) * 0.618;
   double iH6 = iL1 + iHL6;
   double iL6 = iH1 - iHL6;
   switch(inx)
     {
      case  21:
         return(iH1);
      case  22:
         if(iC1 > iO1)
            return(iC1);
         else
            return(iO1);
      case  23:
         return(iH6);
      case  24:
         return(iL6);
      case  25:
         if(iC1 > iO1)
            return(iO1);
         else
            return(iC1);
      case  26:
         return(iL1);
     }
   return(1);
  }
//k线开仓
void v23ksend(const bool dk, const int inx = 21)
  {
   int cmd = OP_BUY;
   s = TFToStr();
   double price = qiankprice(inx);
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   if((dk && inx <= 23) || (!dk && inx >= 24)) //开多
     {
      if(price > bid)
         cmd = OP_BUYSTOP;
      else
         cmd = OP_BUYLIMIT;
     }
   if((dk && inx >= 24) || (!dk && inx <= 23)) //开空
      if(price > bid)
         cmd = OP_SELLLIMIT;
      else
         cmd = OP_SELLSTOP;
   if(dk)
      s += "追单";
   else
      s += "截单";
   switch(inx)
     {
      case  21:
         s += "最高价";
         break;
      case  22:
         s += "上开收";
         break;
      case  23:
         s += "上6";
         break;
      case  24:
         s += "下6";
         break;
      case  25:
         s += "下开收";
         break;
      case  26:
         s += "最低价";
         break;
     }
   if(G_lot < 0.01)
      G_lot = 0.01;
   int ticket = OrderSend(Symbol(), cmd, G_lot, N(price), 3, 0, 0, s);
   if(ticket < 0)//这个与平仓不同,会返回订单号.
      error();
  }
//
double getzz(const bool bzzfx, const int inx = 32)
  {
   GetZZarr(T, 3);
   double maxzz = fmax(T[1], T[2]);
   double minzz = fmin(T[1], T[2]);
   double zzup6 = minzz + (maxzz - minzz) * 0.618;
   double zzdn6 = maxzz - (maxzz - minzz) * 0.618;
   double fh = GetFH(); //上分行
   double fl = GetFL(); //下分型
   double maxfx = fmax(fh, fl);
   double minfx = fmin(fh, fl);
   double fxup6 = minfx + (maxfx - minfx) * 0.618;
   double fxdn6 = maxfx - (maxfx - minfx) * 0.618;
   string symbol = NULL;
   ENUM_TIMEFRAMES period = PERIOD_CURRENT;
   switch(inx)
     {
      case  32:
         if(bzzfx)
            return(maxzz);
         else
            return(maxfx);
      case  33:
         if(bzzfx)
            return(zzup6);
         else
            return(fxup6);
      case  34:
         if(bzzfx)
            return(zzdn6);
         else
            return(fxdn6);
      case  35:
         if(bzzfx)
            return(minzz);
         else
            return(minfx);
     }
   return(1);
  }
//zz开仓
void v23zzfxopen(const bool dk = true, const bool bzzfx = true, const int inx = 32)
  {
   int cmd = OP_BUY;
   s = TFToStr();
   double price = getzz(bzzfx, inx);
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   if((dk && inx <= 33) || (!dk && inx >= 34)) //开多
     {
      if(price > bid)
         cmd = OP_BUYSTOP;
      else
         cmd = OP_BUYLIMIT;
     }
   if((dk && inx >= 34) || (!dk && inx <= 33)) //开空
      if(price > bid)
         cmd = OP_SELLLIMIT;
      else
         cmd = OP_SELLSTOP;
   if(bzzfx)
      s += "zigzag";
   else
      s += "分型";
   if(dk)
      s += "追单";
   else
      s += "截单";
   switch(inx)
     {
      case  32:
         s += "最高价";
         break;
      case  33:
         s += "上6";
         break;
      case  34:
         s += "下6";
         break;
      case  35:
         s += "最低价";
         break;
     }
   if(G_lot < 0.01)
      G_lot = 0.01;
   int ticket = OrderSend(Symbol(), cmd, G_lot, N(price), 3, 0, 0, s);
   if(ticket < 0)//这个与平仓不同,会返回订单号.
      error();
  }
//+------------------------------------------------------------------+
