//+------------------------------------------------------------------+
void a07viewline()
  {
   CalcPrice(NULL, TF[tfi], G_keyi);
   HLine(b07viewline, KeyPrice, p + "line01", "关键价格线 ", "关键价格线 ", lc[1], ls[1], lw[1], true);
   ObjectSetString(0, p + "07_p", OBJPROP_TEXT, ds(KeyPrice));//显示价格
  }
string keypoint_txt[zs07] = {"固定幅度",        //0
                             "均线",  "SAR",  //1 2
                             "高均线", "低均线",//3 4
                             "K线前高", "K线前低",//5 6
                             "前开盘价", "前收盘价",//7 8
                             "zz尖尖差", "zz回调幅度",//9 10
                             "上分型", "下分型",//11 12
                             "上分型差", "下分型差",//13 14
                             "前ZZ", "前分型",      //15 16
                             "+ATR", "-ATR",//17 18
                             "趋势线", "0.618", //19
                             "上整数", "下整数", //19
                            };
//CalcPrice(NULL,TF[tfi], G_keyi);, int 参数1 = 0, int 参数2 = 0)
double CalcPrice(const string symbol = NULL, ENUM_TIMEFRAMES timeframe = 0, const int keyi = 0, int 参数1 = 0, int 参数2 = 0)
  {
   int MAHL = 3; //高均线低均线周期
   int digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);//小数点位数
   double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   double piancha = i07bias * point; //偏差
   switch(keyi)
     {
      case 0 ://固定幅度=";
         if(参数1 == 0)
            参数1 = i07fix;
         KeyPrice =  piancha + GetZZ0(1, timeframe, i07ZZdep, symbol) + 参数1 * Point;
         break;
      case 1 ://均线
         if(参数1 == 0)
            参数1 = i07MA;
         KeyPrice = iMA(symbol, timeframe, 参数1, 0, i07METHOD, i07PRICE, 0);
         break;
      case 2 ://当前的SAR会发生变化,所以用前一根
         KeyPrice = piancha + iSAR(symbol, timeframe, 0.02, 0.2, 1);
         break;
      case 3 ://短高均线
         KeyPrice =  piancha + iMA(symbol, timeframe, MAHL, 0, MODE_LWMA, PRICE_HIGH, 1);
         break;
      case 4 ://短低均线
         KeyPrice =  piancha + iMA(symbol, timeframe, MAHL, 0, MODE_LWMA, PRICE_LOW, 1);
         break;
      case 5 ://N根K线高点
         if(参数1 == 0)
            参数1 = i07KN;
         KeyPrice = piancha + iHigh(symbol, timeframe, iHighest(symbol, timeframe, MODE_HIGH, 参数1, 1));
         break;
      case 6 ://多根K线低点
         if(参数1 == 0)
            参数1 = i07KN;
         KeyPrice = piancha + iLow(symbol, timeframe, iLowest(symbol, timeframe, MODE_LOW, 参数1, 1));
         break;
      case 7 ://"前根K线开盘价=" ;
         KeyPrice = piancha + iOpen(symbol, timeframe, 1);
         break;
      case 8 :// "前根K线收盘价=" ;
         KeyPrice = piancha + iClose(symbol, timeframe, 1);
         break;
      case 9 ://"ZZ尖尖差=" ;
         KeyPrice = piancha + GetZZ0(1, timeframe, i07ZZdep) - GetZZ0(3, timeframe, i07ZZdep) + GetZZ0(1, timeframe, i07ZZdep);
         break;
      case 10 ://"ZZ回调幅度=";
         KeyPrice =   piancha + GetZZ0(2, timeframe, i07ZZdep) - GetZZ0(3, timeframe, i07ZZdep) + GetZZ0(1, timeframe, i07ZZdep);
         break;
      case 11 ://"上分型=" ;
         KeyPrice =  piancha + GetFH(0, symbol, timeframe);
         break;
      case 12 :// "下分型=";
         KeyPrice =  piancha + GetFL(0, symbol, timeframe);
         break;
      case 13 ://"上分型差=";
         KeyPrice = piancha + GetFH(0, symbol, timeframe) - GetFH(1, symbol, timeframe) + GetFH(0, symbol, timeframe);
         break;
      case 14 ://"下分型差=" ;
         KeyPrice =  piancha +  GetFL(0, symbol, timeframe) - GetFL(1, symbol, timeframe) + GetFL(0, symbol, timeframe);
         break;
      case 15 ://"前ZZ=";
         KeyPrice =  piancha + GetZZ0(i07ZZstart, timeframe, i07ZZdep, symbol);
         break;
      case 16 ://"前分型=" ;
         KeyPrice =  piancha + GetFHL(0, symbol, timeframe);
         break;
      case 17 ://"ATR振幅=" ;
         KeyPrice =   piancha + GetFHL(0, symbol, timeframe) + iATR(symbol, timeframe, 12, 1);
         break;
      case 18://"ATR振幅=";
         KeyPrice =   piancha + GetFHL(0, symbol, timeframe) - iATR(symbol, timeframe, 12, 1);
         break;
      case 19://"趋势线=";
         SearchTREND();
         KeyPrice =  piancha + CalcLineValue(SLObjName);
         break;
      case 20://0.618;
         KeyPrice =  piancha + (GetZZ0(2, timeframe, i07ZZdep, symbol) - GetZZ0(1, timeframe, i07ZZdep, symbol)) * 0.618 + GetZZ0(1, timeframe, i07ZZdep, symbol);
         break;
      case 21://整数位
         KeyPrice =  piancha + FindNextLevel((int)pow(10, a1103指数) * a1103整数, NormalizeDouble(SymbolInfoDouble(symbol, SYMBOL_BID), _Digits), true);
         break;
      case 22:
         KeyPrice =  piancha + FindNextLevel((int)pow(10, a1103指数) * a1103整数, NormalizeDouble(SymbolInfoDouble(symbol, SYMBOL_BID), _Digits), false);
         break;
      default :
         KeyPrice = -1;
     }
   return(N(KeyPrice, symbol));
  }
//KeyPrice =  piancha + FindNextLevel((int)pow(10, a1103指数) * a1103整数, NormalizeDouble(SymbolInfoDouble(symbol, SYMBOL_BID) - i * (int)pow(10, a1103指数) * a1103整数 * _Point, _Digits), false);
//KeyPrice =  piancha + FindNextLevel((int)pow(10, a1103指数) * a1103整数, NormalizeDouble(SymbolInfoDouble(symbol, SYMBOL_BID) + i * (int)pow(10, a1103指数) * a1103整数 * _Point, _Digits), true);

// === 寻找止损趋势线对象名 ===
void  SearchTREND()
  {
   int    i, iSL = 0;
   double y1 = 0;
   string ObjName = "", name;
   double Min2 = 999999;//最小值
   double bid = SymbolInfoDouble(NULL, SYMBOL_BID);
   for(i = 0; i < ObjectsTotal(0, 0, -1); i++)
     {
      name = ObjectName(i);
      if(ObjectType(name) != OBJ_TREND)
         continue;
      if(StringFind(name, p, 0) > -1) //从起始位置搜索子串.返回位置0.
         continue;
      ObjName = ObjectName(i);
      y1 = ObjectGetValueByTime(0, ObjName, TimeCurrent());
      if((y1 > 0) && fabs(y1 - bid) <  fabs(Min2 - bid))   //如果有线在当前价下方,并且高于之前下方最大值
        {
         Min2 = y1;//移动到最小距离
         iSL   = i;//对象id
        }
     }
   if(ObjectType(ObjName) == OBJ_TREND)
      SLObjName = ObjectName(iSL);
  }
// === 计算直线在当前时间的值 ===
double CalcLineValue(string ObjName)
  {
   double ret;
   if(ObjectType(ObjName) == OBJ_TREND)
      ret = ObjectGetValueByTime(0, ObjName, TimeCurrent());
   else
      ret = -1;
   return(ret);
  }
//
