bool b11all = true;//true为当前市场
int i1000 = 500;//K线根数
ENUM_TIMEFRAMES inp_period = PERIOD_CURRENT;//图表周期
int i11inp_ma = 60;//均线周期
struct structname
  {
   int               序列;
   int               值;
  };
structname mas[];
structname kh[];
structname kl[];
structname vol[];
//+------------------------------------------------------------------+
void 趋势排名()
  {
   int sum = SymbolsTotal(b11all) - 2;
   ArrayResize(mas, sum);
   for(int i = 0; i < sum ; i++)
     {
      mas[i].序列 = i;
      mas[i].值 = GetMA(SymbolName(i, b11all), inp_period, i11inp_ma);
     }
   egArraySort2(mas);//排序
//for(int i = 0; i < sum; i++)
   for(int i = sum - 1; i >= 0; i--)
      Print(i + 1, " 趋势排名 ", SymbolName(mas[i].序列, b11all), "=", mas[i].值);
  }

//+------------------------------------------------------------------+
void 连续K线()
  {
   int sum = SymbolsTotal(b11all) - 2;
   ArrayResize(kh, sum);
   ArrayResize(kl, sum);
   for(int i = 0; i < sum ; i++)
     {
      kh[i].序列 = i;
      kh[i].值 = i11K线高点降低(SymbolName(i, b11all), inp_period);
      kl[i].序列 = i;
      kl[i].值 = i11K线低点抬高(SymbolName(i, b11all), inp_period);
     }
   egArraySort2(kh);//排序
   egArraySort2(kl);//排序
   for(int i = 5; i >= 0; i--)
      Print(i + 1, " 连续K高点降低 ", SymbolName(kh[i].序列, b11all), "=", kh[i].值);
   Print("==================================");
   for(int i = 5; i >= 0; i--)
      Print(i + 1, " 连续K低点抬高 ", SymbolName(kl[i].序列, b11all), "=", kl[i].值);
  }
//+------------------------------------------------------------------+
void 成交量排名()
  {
   int sum = SymbolsTotal(b11all) - 2;
   ArrayResize(vol, sum);
   for(int i = 0; i < sum ; i++)
     {
      vol[i].序列 = i;
      vol[i].值 = (int)iVolume(SymbolName(vol[i].序列, b11all), inp_period, 1);
     }
   egArraySort2(vol);//排序
//  for(int i = 0; i < sum; i++)
   for(int i = sum - 1; i >= 0; i--)
      Print(i + 1, " 成交量排名 ", SymbolName(vol[i].序列, b11all), "=", vol[i].值);
  }
//穿越均线的位置函数,从0起步
int GetMA(string symbol = NULL, ENUM_TIMEFRAMES period = PERIOD_H1, const int Ma = 60)
  {
   int i11bars = 999;
   double K0H, K0L, iMa; //价格
   int i = 0;
   for(int j = 0 ; i < i11bars; i++)  //(初始变量,条件,执行)  //  i = 0;//初始位置 j = 0;//循环次数计数
     {
      K0H = iHigh(symbol, period, i);
      K0L = iLow(symbol, period, i);
      iMa = iMA(symbol, period, Ma, 0, MODE_SMA, PRICE_CLOSE, i);
      if(K0H > iMa && iMa > K0L)
         return(i);
     }
   return(i);
  }
//数组序列 正序
void egArraySort1(structname &myArray[])
  {
   if(ArraySize(myArray) <= 0)
      return;
   int i = 0, j = 0; //循环计数器变量
   int mySwap0 = 0, mySwap1 = 0; //交换变量
   for(i = 0; i < ArraySize(myArray); i++)
     {
      for(j = ArraySize(myArray) - 1; j > i; j--)
        {
         if(myArray[j].值 < myArray[j - 1].值)
           {
            mySwap0 = myArray[j - 1].序列;//交换给变量
            mySwap1 = myArray[j - 1].值;//交换给变量
            myArray[j - 1].序列 = myArray[j].序列;//进行交换
            myArray[j - 1].值 = myArray[j].值;//进行交换
            myArray[j].序列 = mySwap0;//再交换回来
            myArray[j].值 = mySwap1;//再交换回来
           }
        }
     }
   return;
  }
//数组序列 倒叙
void egArraySort2(structname &myArray[])
  {
   if(ArraySize(myArray) <= 0)
      return;
   int i = 0, j = 0; //循环计数器变量
   int mySwap0 = 0, mySwap1 = 0; //交换变量
   for(i = 0; i < ArraySize(myArray); i++)
     {
      for(j = ArraySize(myArray) - 1; j > i; j--)
        {
         if(myArray[j].值 > myArray[j - 1].值)
           {
            mySwap0 = myArray[j - 1].序列;//交换给变量
            mySwap1 = myArray[j - 1].值;//交换给变量
            myArray[j - 1].序列 = myArray[j].序列;//进行交换
            myArray[j - 1].值 = myArray[j].值;//进行交换
            myArray[j].序列 = mySwap0;//再交换回来
            myArray[j].值 = mySwap1;//再交换回来
           }
        }
     }
   return;
  }

//+------------------------------------------------------------------+
int i11K线高点降低(string symbol = NULL, ENUM_TIMEFRAMES period = PERIOD_H1)
  {
   int i = 0;
   for(; i < i1000; i++)
     {
      if(iHigh(symbol, period, i + 1) <= iHigh(symbol, period, i))
         break;
     }
   return(i + 1);
  }
//+------------------------------------------------------------------+
int i11K线低点抬高(string symbol = NULL, ENUM_TIMEFRAMES period = PERIOD_H1)
  {
   int i = 0;
   for(; i < i1000; i++)
     {
      if(iLow(symbol, period, i + 1) >= iLow(symbol, period, i))
         break;
     }
   return(i + 1);
  }
//+------------------------------------------------------------------+
void 多货币成交量对比()
  {
   int shift = 0;
   ENUM_TIMEFRAMES timeframe = PERIOD_CURRENT;//PERIOD_D1 PERIOD_H1 PERIOD_CURRENT
   long  volume = iVolume("EURUSDm", timeframe, shift);
   Print("EURUSDm=   ", volume);
   volume = iVolume("USDJPYm", timeframe, shift);
   Print("USD JPYm=   ", volume);
   volume = iVolume("GBPUSDm", timeframe, shift);
   Print("GBPUSDm=   ", volume);
   volume = iVolume("XAUUSDm", timeframe, shift);
   Print("XAUUSDm=   ", volume);
   volume = iVolume("BTCUSDm", timeframe, shift);
   Print("BTCUSDm=   ", volume);
   Print("==================================");
   volume = iVolume("SOLUSDm", timeframe, shift);
   Print("SOLUSDm=   ", volume);
   volume = iVolume("UKOILm", timeframe, shift);
   Print("UKOILm=      ", volume);
   volume = iVolume("USOILm", timeframe, shift);
   Print("USOILm=      ", volume);
   volume = iVolume("DE30m", timeframe, shift);
   Print("DE30m=       ", volume);
   volume = iVolume("US30m", timeframe, shift);
   Print("US30m=       ", volume);
   volume = iVolume("XAGUSDm", timeframe, shift);
   Print("XAGUSDm=   ", volume);
   volume = iVolume("DXYm", timeframe, shift);
   Print("DXYm=   ", volume);
   Print("成交量对比");
  }
//+------------------------------------------------------------------+
void 风险对比()
  {
   double Lot = 0.01, iATR1;
   string  symbol;
   double SPREAD1;
   symbol = "EURUSDm";
   iATR1 = iATR(symbol, PERIOD_D1, 60, 1); //平均波幅
   SPREAD1 = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(SPREAD1 != 0)
     {
      Print(symbol, " 平均波动与点差之比=",  DoubleToString(iATR1 / SPREAD1, 1));
      Print(Lot, "手 ", symbol, " 日风险金额", DoubleToString(iATR1 / SymbolInfoDouble(symbol, SYMBOL_POINT) * SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE)*Lot, 2), "$");
     }
   symbol = "USDJPYm";
   iATR1 = iATR(symbol, PERIOD_D1, 60, 1); //平均波幅
   SPREAD1 = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(SPREAD1 != 0)
     {
      Print(symbol, " 平均波动与点差之比=",  DoubleToString(iATR1 / SPREAD1, 1));
      Print(Lot, "手 ", symbol, " 日风险金额", DoubleToString(iATR1 / SymbolInfoDouble(symbol, SYMBOL_POINT) * SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE)*Lot, 2), "$");
     }
   symbol = "GBPUSDm";
   iATR1 = iATR(symbol, PERIOD_D1, 60, 1); //平均波幅
   SPREAD1 = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(SPREAD1 != 0)
     {
      Print(symbol, " 平均波动与点差之比=",  DoubleToString(iATR1 / SPREAD1, 1));
      Print(Lot, "手 ", symbol, " 日风险金额", DoubleToString(iATR1 / SymbolInfoDouble(symbol, SYMBOL_POINT) * SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE)*Lot, 2), "$");
     }
   symbol = "XAUUSDm";
   iATR1 = iATR(symbol, PERIOD_D1, 60, 1);
   SPREAD1 = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(SPREAD1 != 0)
     {
      Print(symbol, " 平均波动与点差之比=",  DoubleToString(iATR1 / SPREAD1, 1));
      Print(Lot, "手 ", symbol, " 日风险金额", DoubleToString(iATR1 / SymbolInfoDouble(symbol, SYMBOL_POINT) * SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE)*Lot, 2), "$");
     }
   symbol = "BTCUSDm";
   iATR1 = iATR(symbol, PERIOD_D1, 60, 1);
   SPREAD1 = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(SPREAD1 != 0)
     {
      Print(symbol, " 平均波动与点差之比=",  DoubleToString(iATR1 / SPREAD1, 1));
      Print(Lot, "手 ", symbol, " 日风险金额", DoubleToString(iATR1 / SymbolInfoDouble(symbol, SYMBOL_POINT)*SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE)*Lot, 2), "$");
     }
   symbol = "USOILm";
   iATR1 = iATR(symbol, PERIOD_D1, 60, 1);
   SPREAD1 = SymbolInfoInteger(symbol, SYMBOL_SPREAD) * SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(SPREAD1 != 0)
     {
      Print(symbol, " 平均波动与点差之比=", DoubleToString(iATR1 / SPREAD1, 1));
      Print(Lot, "手 ", symbol, " 日风险金额", DoubleToString(iATR1 / SymbolInfoDouble(symbol, SYMBOL_POINT)*SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE)*Lot, 2), "$");
     }
  }
//+------------------------------------------------------------------+
void 全局变量显示(const bool dell = false)
  {
//GlobalVariablesDeleteAll("G");//删除指定前缀的全局变量
   for(int i = GlobalVariablesTotal() - 1; i >= 0; i--) //循环显示全部全局变量
     {
      Print("全局变量列表 ", i, ".名称:", GlobalVariableName(i), " = ", GlobalVariableGet(GlobalVariableName(i)), " 上次访问时间 ", GlobalVariableTime(GlobalVariableName(i)));
      if(dell)//1为删除
         GlobalVariableDel(GlobalVariableName(i));//删除全局变量
     }
   Print("全局变量总数:", GlobalVariablesTotal());
   GlobalVariableSet("B118", B11[8]); //保存全局变量
   return;
  }
//+------------------------------------------------------------------+
