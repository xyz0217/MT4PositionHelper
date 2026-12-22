//旧版的单个分型,关键点要用
//分型问题 1容易出现连续的上下分型 2分型并不能作为转向的指标
//|获取上分型
double GetFH(const int ne = 0, const string symbol = NULL, const int period = PERIOD_CURRENT)
  {
   double price;//价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      price = iFractals(symbol, period, MODE_UPPER, i);
      if(price != 0)
        {
         j ++;
         if(j > ne)
            return(price);
        }
     }
   Print("分型高点Fractals没有找到");
   return(0);
  }
//下分型
double GetFL(const int ne = 0, const  string symbol = NULL, const  int period = PERIOD_CURRENT)
  {
   double price;//价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      price = iFractals(symbol, period, MODE_LOWER, i);
      if(price != 0)
        {
         j ++;
         if(j > ne)
            return(price);
        }
     }
   Print("分型低点Fractals没有找到");
   return(0);
  }
//返回第N个分型价格 上下都有
double GetFHL(const int ne = 0, const string symbol = NULL, const int period = PERIOD_CURRENT)
  {
   double FL, FU; //价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      FU = iFractals(symbol, period, MODE_UPPER, i);
      FL = iFractals(symbol, period, MODE_LOWER, i);
      if(FL != 0 || FU  != 0)
        {
         j ++;
         if(j > ne)
           {
            if(FL != 0)
               return(FL);
            if(FU  != 0)
               return(FU);
           }
        }
     }
   Print("分型没有找到");
   return(-1);
  }
//返回第N个分型的多空 1为下分型看多 -1为上分型看空 0为喇叭口震荡
int GetFx(const int ne = 0, const string symbol = NULL, const int period = PERIOD_CURRENT)
  {
   double ZZUP, ZZDN; //价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)
     {
      ZZUP = iFractals(symbol, period, MODE_UPPER, i);//上分型看空
      ZZDN = iFractals(symbol, period, MODE_LOWER, i);//下分型看多
      if(ZZDN != 0 || ZZUP  != 0)
        {
         j ++;
         if(j > ne)
           {
            if(ZZDN != 0 && ZZUP != 0)
               return(0);
            if(ZZDN != 0)
               return(1);
            if(ZZUP  != 0)
               return(-1);
           }
        }
     }
   Print("分型方向没有找到");
   return(0);
  }


////|手工计算上分型
//double upFractals(const int nn = 1, const  int ne_tem = 0, const  int period = PERIOD_CURRENT, const  string symbol = NULL) //
//  {
//   for(int i = nn, j = 0; i < 1000; i++)  //limit为没有计算过的K线,初始为总数,以后为1
//     {
//      double dCurrent = iHigh(symbol, period, i);//当前价格大于之前最高点,与之后最高点.
//      if(dCurrent >= iHigh(symbol, period, iHighest(symbol, period, MODE_HIGH, nn, i + 1)) && dCurrent >= iHigh(symbol, period, iHighest(symbol, period, MODE_HIGH, nn, i -  nn)))
//        {
//         j ++;
//         if(j > ne_tem)
//            return(dCurrent);
//        }
//     }
//   Print("没找到上分型");
//   return(-1);
//  }
////|手工计算下分型
//double FractalsDN(const int nn = 1, const  int ne_tem = 0, const  int period = PERIOD_CURRENT, const  string symbol = NULL) //
//  {
//   for(int i = nn, j = 0; i < 1000; i++)  //limit为没有计算过的K线,初始为总数,以后为1
//     {
//      double  dCurrent = iLow(NULL, period, i);
//      if(dCurrent <= iLow(NULL, period, iLowest(NULL, period, MODE_LOW, nn, i + 1)) && dCurrent <= iLow(NULL, period, iLowest(NULL, period, MODE_LOW, nn, i -  nn)))
//        {
//         j ++;
//         if(j > ne_tem)
//            return(dCurrent);
//        }
//     }
//   Print("没找到下分型");
//   return(-1);
//  }
////|分型综合序列 nn表示左右根数 ne_tem 表示第几个
//double Fractals0(const int nn = 2, const  int ne_tem = 0, const  int period = PERIOD_CURRENT, const  string symbol = NULL) //
//  {
//   for(int i = nn + 1, j = 0; i < 1000; i++) //limit为没有计算过的K线,初始为总数,以后为1
//     {
//      double iHigh0 = iHigh(symbol, period, i);//当前价格大于之前最高点,与之后最高点.
//      if(iHigh0 >= iHigh(symbol, period, iHighest(symbol, period, MODE_HIGH, nn, i + 1)) && iHigh0 >= iHigh(symbol, period, iHighest(symbol, period, MODE_HIGH, nn, i -  nn)))
//        {
//         j ++;
//         if(j > ne_tem)
//            return(iHigh0);
//        }
//      double  iLow0 = iLow(symbol, period, i);
//      if(iLow0 <= iLow(symbol, period, iLowest(symbol, period, MODE_LOW, nn, i + 1)) && iLow0 <= iLow(symbol, period, iLowest(symbol, period, MODE_LOW, nn, i -  nn)))
//        {
//         j ++;
//         if(j > ne_tem)
//            return(iLow0);
//        }
//     }
//   Print("没找到上分型");
//   return(-1);
//  }
//
