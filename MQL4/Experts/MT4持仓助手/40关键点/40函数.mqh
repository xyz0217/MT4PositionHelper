//选中依据的颜色
void clr40()
  {
   string p2 = p + "40_";
   for(int i = 0; i < zs40; i++)
     {
      obg(p2 + its(i), c0);//全部归零
     }
   obg(p2 + its(i40key), cr);
  }
//+------------------------------------------------------------------+
void v40viewline()
  {
   v40CalcPrice(NULL, TF[tfi], i40key);
   HLine(b40view, d40KeyPrice, p + "line01", "关键价格线 ", "关键价格线 ", lc[1], ls[1], lw[1], b40bg);//前景
  }
//v40CalcPrice(NULL,TF[tfi], i40key);, int 参数1 = 0, int 参数2 = 0)
double v40CalcPrice(const string symbol = NULL, ENUM_TIMEFRAMES timeframe = 0, const int keyi = 0, int 参数1 = 0, int 参数2 = 0)
  {
   int MAHL = 3; //高均线低均线周期
   int digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);//小数点位数
   double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   double piancha = i40bias * point; //偏移
   switch(keyi)
     {
      case 0 ://均线
         if(参数1 == 0)
            参数1 = i40MA;
         d40KeyPrice = iMA(symbol, timeframe, 参数1, 0, i40METHOD, i40PRICE, 0);
         break;
      case 1 ://当前的SAR会发生变化,所以用前一根
         d40KeyPrice = piancha + iSAR(symbol, timeframe, 0.02, 0.2, 1);
         break;
      case 2 ://短高均线
         d40KeyPrice =  piancha + iMA(symbol, timeframe, MAHL, 0, MODE_LWMA, PRICE_HIGH, 1);
         break;
      case 3 ://短低均线
         d40KeyPrice =  piancha + iMA(symbol, timeframe, MAHL, 0, MODE_LWMA, PRICE_LOW, 1);
         break;
      case 4 ://N根K线高点
         if(参数1 == 0)
            参数1 = i40KN;
         d40KeyPrice = piancha + iHigh(symbol, timeframe, iHighest(symbol, timeframe, MODE_HIGH, 参数1, 1));
         break;
      case 5 ://多根K线低点
         if(参数1 == 0)
            参数1 = i40KN;
         d40KeyPrice = piancha + iLow(symbol, timeframe, iLowest(symbol, timeframe, MODE_LOW, 参数1, 1));
         break;
      case 6 ://"前根K线开盘价=" ;
         d40KeyPrice = piancha + iOpen(symbol, timeframe, 1);
         break;
      case 7 :// "前根K线收盘价=" ;
         d40KeyPrice = piancha + iClose(symbol, timeframe, 1);
         break;
      case 8://上整数
         d40KeyPrice =  piancha + FindNextLevel((int)pow(10, a1103指数) * a1103整数, NormalizeDouble(SymbolInfoDouble(symbol, SYMBOL_BID), _Digits), true);
         break;
      case 9://下整数
         d40KeyPrice =  piancha + FindNextLevel((int)pow(10, a1103指数) * a1103整数, NormalizeDouble(SymbolInfoDouble(symbol, SYMBOL_BID), _Digits), false);
         break;
      case 10 ://上ZZ
         d40KeyPrice =  piancha + GetZZH(0, i40ZZdep, symbol, timeframe);
         break;
      case 11 ://下ZZ
         d40KeyPrice =  piancha + GetZZL(0, i40ZZdep, symbol, timeframe);
         break;
      case 12 ://上分型
         d40KeyPrice =  piancha + GetFH(0, symbol, timeframe);
         break;
      case 13 ://下分型
         d40KeyPrice =  piancha + GetFL(0, symbol, timeframe);
         break;
      case 14 ://ZZ上尖差
         d40KeyPrice = piancha + GetZZH(0, i40ZZdep, symbol, timeframe) - GetZZH(1, i40ZZdep, symbol, timeframe) + GetZZH(0, i40ZZdep, symbol, timeframe);
         break;
      case 15://ZZ下尖差
         d40KeyPrice = piancha + GetZZL(0, i40ZZdep, symbol, timeframe) - GetZZL(1, i40ZZdep, symbol, timeframe) + GetZZL(0, i40ZZdep, symbol, timeframe);
         break;
      case 16 ://ZZ涨幅
         GetZZarr(T, 3, symbol, timeframe, i40ZZdep);
         if(T[1] > T[2]) //上涨
            d40KeyPrice = piancha + (T[1] - T[2] + (T[2] - T[3] + T[1]));
         else
            d40KeyPrice = piancha + (T[2] - T[3] + T[1]);
         break;
      case 17://ZZ跌幅
         GetZZarr(T, 3, symbol, timeframe, i40ZZdep);
         if(T[1] < T[2]) //下跌
            d40KeyPrice = piancha + (T[1] - T[2] + (T[2] - T[3] + T[1]));
         else
            d40KeyPrice = piancha + (T[2] - T[3] + T[1]);
         break;
      case 18 ://上分型差
         d40KeyPrice = piancha + GetFH(0, symbol, timeframe) - GetFH(1, symbol, timeframe) + GetFH(0, symbol, timeframe);
         break;
      case 19 ://下分型差
         d40KeyPrice =  piancha +  GetFL(0, symbol, timeframe) - GetFL(1, symbol, timeframe) + GetFL(0, symbol, timeframe);
         break;
      case 20 ://FF涨幅
         GetFFarr(T, 3, symbol, timeframe);
         if(T[0] > T[1]) //上涨
            d40KeyPrice = piancha + (T[2] - T[3] + T[1]);
         else
            d40KeyPrice = piancha + (T[1] - T[2] + T[0]);
         break;
      case 21://FF跌幅
         GetFFarr(T, 3, symbol, timeframe);
         if(T[0] < T[1]) //下跌
            d40KeyPrice = piancha + (T[2] - T[3] + T[1]);
         else
            d40KeyPrice = piancha + (T[1] - T[2] + T[0]);
         break;
      case 22://ZZ回调
         GetZZarr(T, 3, symbol, timeframe, i40ZZdep); //数组名 数量
         d40KeyPrice =   piancha + (T[2] - T[1]) * d40HT + T[1];
         break;
      case 23://FF回调
         GetFFarr(T, 3, symbol, timeframe); //数组名 数量
         d40KeyPrice =   piancha + (T[1] - T[0]) * d40HT + T[0];
         break;
      case 24://K线回调
        {
         double h40 = iHigh(symbol, timeframe, 1);
         double l40 = iLow(symbol, timeframe, 1);
         if(iOpen(symbol, timeframe, 1) > iClose(symbol, timeframe, 1)) //空
            d40KeyPrice = piancha + l40 + (h40 - l40) * d40HT;
         else
            d40KeyPrice = piancha + h40 - (h40 - l40) * d40HT;
         break;
        }
      case 25://K线回调
        {
         d40KeyPrice = SearchTrend();
         if(d40KeyPrice < 0)
            tc("没有找到趋势线,请手工画一条.");
         break;
        }
      case 26://多单均价
        {
         d40KeyPrice = buyAvgPrice();
         break;
        }
      case 27:
        {
         d40KeyPrice = sellAvgPrice();
         break;
        }
      default :
         d40KeyPrice = -1;
     }
   return(N(d40KeyPrice, symbol));
  }
//找出图上趋势线的值
double  SearchTrend()
  {
   string name;
   int mini = -1;
   double getvalue = 0, Min = 999999; //最小值
   double bid = SymbolInfoDouble(NULL, SYMBOL_BID);
   for(int i = 0; i < ObjectsTotal(0, 0, -1); i++)
     {
      name = ObjectName(i);
      if(ObjectType(name) != OBJ_TREND)
         continue;
      //if(StringFind(name, p, 0) > -1) //忽略系统对象
      //   continue;
      getvalue = ObjectGetValueByTime(0, name, TimeCurrent());
      if((getvalue > 0) && fabs(getvalue - bid) <  fabs(Min - bid))
        {
         Min = getvalue;//移动到最小距离
         mini = i;
        }
     }
   if(ObjectType(ObjectName(mini)) == OBJ_TREND && getvalue > 0 && Min < 999999)
      return(N(Min));
   else
      return(-1);
  }

//
