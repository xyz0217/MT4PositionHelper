//阴线空影线ChartSetInteger(0, CHART_COLOR_CHART_DOWN, clr);
color ChartDownColorGet()
  {
   long result = clrNONE;
   ChartGetInteger(0, CHART_COLOR_CHART_DOWN, 0, result);
   return((color)result);
  }
//阳线多影线ChartSetInteger(0, CHART_COLOR_CHART_UP, clr);
color ChartUPColorGet()
  {
   long result = clrNONE;
   ChartGetInteger(0, CHART_COLOR_CHART_UP, 0, result);
   return((color)result);
  }
//阴烛熊市//ChartSetInteger(0, CHART_COLOR_CANDLE_BEAR, clr):
color ChartBearColorGet()
  {
   long result = clrNONE;
   ChartGetInteger(0, CHART_COLOR_CANDLE_BEAR, 0, result);
   return((color)result);
  }
//阳烛牛市ChartSetInteger(0, CHART_COLOR_CANDLE_BULL, clr);
color ChartBullColorGet()
  {
   long result = clrNONE;
   ChartGetInteger(0, CHART_COLOR_CANDLE_BULL, 0, result);
   return((color)result);
  }
//+------------------------------------------------------------------+
