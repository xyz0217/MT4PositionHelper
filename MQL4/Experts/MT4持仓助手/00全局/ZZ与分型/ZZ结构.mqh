//+------------------------------------------------------------------+
struct  struct_getzz
  {
   int               i;
   double            p;
   datetime          t;
  }ZZ[6];
//struct_getzz zz[5];//建立结构数组
//GetZZ(ZZ, 5); //读取数组内容
//t1 = ZZ[1].t;//数据运用
//p1 = ZZ[1].p;
void GetZZsut(struct_getzz &myarr[], const int zs = 0, const string symbol = NULL, const ENUM_TIMEFRAMES period = PERIOD_CURRENT, int Depth = 12)
  {
   if(Depth <= 3)
      Depth = 12;
   double zzprice = 0; //价格
   ArrayResize(myarr, zs + 1); //Print("大小",ArraySize(zz1));
   for(int i = 0, j = 0 ; i < iBars(symbol, period); i++)
     {
      zzprice =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 0, i);
      if(zzprice != 0)
        {
         myarr[j].p = zzprice;
         myarr[j].t = iTime(NULL, 0, i);
         myarr[j].i = i;
         j ++;//第一次为0
         if(j > zs)
            return;
        }
     }
  }
//+------------------------------------------------------------------+
