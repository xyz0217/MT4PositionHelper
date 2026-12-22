//数据集群获取 用于多个模块的共用
//double MA[2];//
//double Z[5];//zigzag
//double HM1[2], LM1[2], HH1[2], LH1[2], HD1[2], LD1[2];
//double gask;
//double gbid;
//double ontk;
//
void  OCE00(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(id == CHARTEVENT_CLICK) //任意点击
      if(b隐藏原标尺 && ChartShowDateScaleGet()) //隐藏原时间标尺
         ChartSetInteger(0, CHART_SHOW_DATE_SCALE, 0, false);
      else
         if(!b隐藏原标尺 && !ChartShowDateScaleGet()) //隐藏原时间标尺
            ChartSetInteger(0, CHART_SHOW_DATE_SCALE, 0, true);
   if(id == CHARTEVENT_MOUSE_MOVE)
     {
      if(sparam == "16")
        {
         if(b隐藏原标尺 && ChartShowDateScaleGet())
            ChartSetInteger(0, CHART_SHOW_DATE_SCALE, 0, false);
        }
     }
   if(id == CHARTEVENT_CHART_CHANGE) //图表改变
     {
      if(b隐藏原标尺 && ChartShowDateScaleGet()) //隐藏原时间标尺
         ChartSetInteger(0, CHART_SHOW_DATE_SCALE, 0, false);
      else
         if(!b隐藏原标尺 && !ChartShowDateScaleGet()) //隐藏原时间标尺
            ChartSetInteger(0, CHART_SHOW_DATE_SCALE, 0, true);
      if(b38底标开关)
         a38显示下标();
     }
  }
//
void  OnTimer00()
  {}
//
void  OnTick00()
  {
//HM1[0] = iHigh(NULL, PERIOD_M1, 0);
//LM1[1] = iHigh(NULL, PERIOD_M1, 1);
//HH1[0] = iHigh(NULL, PERIOD_H1, 0);
//LH1[1] = iLow(NULL, PERIOD_H1, 1);
//HD1[0] = iHigh(NULL, PERIOD_D1, 0);
//LD1[1] = iLow(NULL, PERIOD_D1, 1);
//gask = SymbolInfoDouble(Symbol(), SYMBOL_ASK);
//gbid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
  }
//获取时间标尺属性
bool ChartShowDateScaleGet()
  {
   long value;
   ChartGetInteger(0, CHART_SHOW_DATE_SCALE, 0, value);
   return((bool)value);
  }
//+------------------------------------------------------------------+
