//
double arr43[10][4];
int iSymbolTotal43;
int i43dep = 20; //深度
int i43sele = 1; //选中
//
void OCE43(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[43])
      return;
   string p2 = p + "43_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      for(int i = 1; i < 4; i++)
        {
         if(sparam == p2 + "t" + its(i))
           {
            i43sele = i;
            menu43();
            return;
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p2 + "dep")
         i43dep = si(otxt(p2 + "dep"));
     }
  }
//
void menu43()
  {
   int inx = 43;
   string p2 = p + "43_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 3;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   x += d(h);
   Edit(B[inx], p2 + "dep", is(i43dep), "深度,N根K线平均\n仅用于波动比", x, y, w, h, false);
   x += d(w);
   w = 24 - 3 - 2;
   Edit(B[inx], p2 + "m", "43 波动比排名", "适合交易的品种排名", x, y, w, h);
   xm(43);
   w = 10;
   x = x1;
   y += d(h);
   w = 8;
   Edit(B[inx], p2 +  "sym", "商品名", "商品名", x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 +  "t01", "波动比",  "这个比值是为了说明\n原油的交易成本高不适合做短线\n值大是适合短线的品种", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t02", "日风险", "0.01手的日风险比\n值大说明杠杆对应仓位不好控制\n不同的商品实际杠杆不同\n容易导致仓位失衡", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "t03", "成交量", "成交量\n大说明交易活跃", x, y, w, h);
   x = x1;
   y += d(h);
   if(!mo_drag)
      ArraySort43();
   string symbol;
// for(int i = iSymbolTotal43 - 1; i >= 0 ; i--)
   for(int i = 0; i < iSymbolTotal43 ; i++)
     {
      symbol = SymbolName((int)arr43[i][0], true);
      if(arr43[i][1] != 0)
        {
         w = 8;
         Edit(B[inx], p2 + its(i) + "sym", symbol, symbol, x, y, w, h);
         x += d(w);
         w = 5;
         Edit(B[inx], p2 + its(i) + "bdb", ds1(arr43[i][1]), symbol + " 波动比\n值大是适合做短线的品种", x, y, w, h);
         x += d(w);
         Edit(B[inx], p2 + its(i) + "fxb", ds2(arr43[i][2]), symbol + " 0.01手 日风险\n值大说明杠杆对应仓位不好控制", x, y, w, h);
         x += d(w);
         w = 6;
         Edit(B[inx], p2 + its(i) + "vol", ds0(arr43[i][3]), symbol + " 成交量\n值大说明交易活跃", x, y, w, h);
         x = x1;
         y += d(h);
        }
     }
  }
//排序
void ArraySort43()
  {
   iSymbolTotal43 = SymbolsTotal(true);
   ArrayResize(arr43, iSymbolTotal43);
   string symbol;
   double ATR, SPREAD, fengxian;
   if(i43dep == 0)
      i43dep = 20; //初始值
   for(int i = 0; i < iSymbolTotal43; i++)
     {
      symbol = SymbolName(i, true);
      ATR = iATR(symbol, PERIOD_D1, i43dep, 1); //平均波幅
      SPREAD = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
      d = SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE) * 0.01;
      if(d != 0)
         fengxian = ATR / SymbolInfoDouble(symbol, SYMBOL_POINT) * d;
      else
         fengxian = 0;
      if(SPREAD == 0)
         SPREAD = 1;
      arr43[i][0] = i;//序号
      arr43[i][1] = ATR / SPREAD;
      arr43[i][2] = fengxian;
      arr43[i][3] = (double)iVolume(symbol, PERIOD_D1, 0) + (double)iVolume(symbol, PERIOD_D1, 1);
     }
   int i = 0, j = 0; //循环计数器变量
   double mySwap0, mySwap1, mySwap2, mySwap3; //交换变量
   if(i43sele == 0 || i43sele > 3)
      i43sele = 1;
   for(i = 0; i < iSymbolTotal43; i++)
     {
      for(j = iSymbolTotal43 - 1; j > i; j--)
        {
         if(arr43[j][i43sele] > arr43[j - 1][i43sele])
           {
            mySwap0 = arr43[j - 1][0];
            mySwap1 = arr43[j - 1][1];
            mySwap2 = arr43[j - 1][2];
            mySwap3 = arr43[j - 1][3];
            arr43[j - 1][0] = arr43[j][0];
            arr43[j - 1][1] = arr43[j][1];
            arr43[j - 1][2] = arr43[j][2];
            arr43[j - 1][3] = arr43[j][3];
            arr43[j][0] = mySwap0;
            arr43[j][1] = mySwap1;
            arr43[j][2] = mySwap2;
            arr43[j][3] = mySwap3;
           }
        }
     }
   return;
  }
//
