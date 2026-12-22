//
void 昨日四价(const bool view)
  {
   string p2 = p + "4j_";
   if(view)
     {
      HLine(view, iOpen(NULL, PERIOD_D1, 1), p2 + "O", "昨日开盘价", "", lc[2], ls[2], lw[2]);
      HLine(view, iClose(NULL, PERIOD_D1, 1), p2 + "C", "昨日收盘价", "", lc[2], ls[2], lw[2]);
      HLine(view, iHigh(NULL, PERIOD_D1, 1), p2 + "H", "昨日最高价", "", lc[2], ls[2], lw[2]);
      HLine(view, iLow(NULL, PERIOD_D1, 1), p2 + "L", "昨日最低价", "", lc[2], ls[2], lw[2]);
      VLine(view, iTime(NULL, PERIOD_D1, 0),  p2 + "time0", "今日K线开盘时间", "", lc[3], ls[3], lw[3]);
      VLine(view, iTime(NULL, PERIOD_D1, 1),  p2 + "time1", "昨日K线开盘时间", "", lc[3], ls[3], lw[3]);
      return;
     }
   else
      del(p + "4j_");
   return;
  }
//整点竖线
void obj_vline(const bool view)
  {
   if(!view)
     {
      del(p + "line04");//删除指定对象
      return;
     }
   int limit = (int)ChartGetInteger(0, CHART_VISIBLE_BARS);
   for(int i = 0; i < limit; i++)//NumberOfDays为总数量10
     {
      if(TimeMinute(iTime(NULL, 0, i)) == 0)
        {
         if(MathMod(TimeHour(iTime(NULL, 0, i)), i11h) != 0)
            continue;
         VLine(true, iTime(NULL, 0, i),  p + "line04" + TimeToString(iTime(NULL, 0, i), TIME_DATE | TIME_MINUTES), "整点竖线", "", lc[4], ls[4], lw[4]);
        }
     }
  }
//+------------------------------------------------------------------+
void a11整数线()
  {
   string p2 = p + "整数线";
   if(!B11[03])
     {
      del(p2);
      return;
     }
   del(p2);
   int inx = 9; //线号
   int  Interval = (int)pow(10, a1103指数) * a1103整数; //整数
   double starting_price = NormalizeDouble(SymbolInfoDouble(_Symbol, SYMBOL_BID), _Digits);
   for(int i = 0; i < a1103Levels; i++)
     {
      double lvl_down = FindNextLevel(Interval, NormalizeDouble(starting_price - i * Interval * _Point, _Digits), false);
      double lvl_up = FindNextLevel(Interval, NormalizeDouble(starting_price + i * Interval * _Point, _Digits), true);
      string name = p2 + "D" + IntegerToString(i);
      HLine(B11[03], lvl_down, name, "整数线", "整数线", lc[inx], ls[inx], lw[inx]);
      name = p2 + "U" + IntegerToString(i);
      HLine(B11[03], lvl_up, name, "整数线", "整数线", lc[inx], ls[inx], lw[inx]);
     }
  }
//下一个整数线
double FindNextLevel(int Interval, const double sp, const bool dir = true)
  {
   double multiplier = MathPow(10, _Digits);
   int integer_price = (int)MathRound(sp * MathPow(10, _Digits));
   if(Interval < 1)
      Interval = 1;
   if(multiplier < 1)
      multiplier = 1;
   int distance = integer_price % Interval;
   if(dir)
      return(NormalizeDouble((integer_price + (Interval - distance)) / multiplier, _Digits));
   else
      return(NormalizeDouble(MathRound(integer_price - distance) / multiplier, _Digits));
   return(EMPTY_VALUE);
  }
//+------------------------------------------------------------------+
