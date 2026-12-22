//返回第N个单zz,不分上下
double GetZZ0(const int ne = 0, const  ENUM_TIMEFRAMES period = PERIOD_CURRENT, int Depth = 12, const  string symbol = NULL)
  {
   if(Depth <= 3)
      Depth = 12;
   double zz0;//价格
   for(int i = 0, j = 0 ; i < iBars(symbol, period); i++) //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      zz0 =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 0, i);//iCustom(货币名, 时间框架, "指标名", 指标参数, 缓冲区序号0, 位置i);//简化去除3个参数也可以
      if(zz0 != 0)
        {
         j ++;
         if(j > ne)
            return(zz0);
        }
     }
   Print("ZZ没有找到");
   return(0);
  }
//返回第n个上zz的价格。排除当前
double GetZZH(const int ne = 0, int  Depth = 12, const  string symbol = NULL, const  ENUM_TIMEFRAMES period = PERIOD_CURRENT)
  {
   if(Depth <= 3)
      Depth = 12;
   double zz, zzup; //价格
   for(int i = 0, j = 0, j2 = 0 ; i < iBars(symbol, period); i++) //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      zz =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 0, i);//12,5,3参数可以简化去掉
      zzup =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 1, i);
      //zz2 =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 2, i);//下zz，用不到。
      if(zz != 0 && j2 == 0)//跳过一个
        {
         j2++;
         continue;
        }
      if(zzup != 0 && zzup == zz)
        {
         j ++;
         if(j > ne)
            return(zzup);
        }
     }
   Print("上ZZ没有找到");
   return(0);
  }
//| 下zz 
double GetZZL(const int ne = 0, int Depth = 12, const  string symbol = NULL, const  ENUM_TIMEFRAMES period = PERIOD_CURRENT)
  {
   if(Depth <= 3)
      Depth = 12;
   double zz,  zzdn; //价格
   for(int i = 0, j = 0, j2 = 0; i < iBars(symbol, 0); i++)  //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      zz =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 0, i);
      //zz1 =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 1, i);//上zz，用不到
      zzdn =   iCustom(symbol, period, "ZigZag", Depth, 5, 3, 2, i);
      if(zz != 0 && j2 == 0)//跳过第一个ZZ
        {
         j2++;
         continue;
        }
      if(zzdn != 0 && zzdn == zz)
        {
         j ++;
         if(j > ne)
            return(zzdn);
        }
     }
   Print("下ZZ没有找到");
   return(0);
  }
//+------------------------------------------------------------------+
