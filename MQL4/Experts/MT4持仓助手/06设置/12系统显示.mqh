//
#define zs12 9
bool B12[zs12]; //常用与系统显示
//+------------------------------------------------------------------+
void OCE12(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[12])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      for(int i = 0; i < zs12; i++)
        {
         if(sparam == p + "12_" + its(i)) //如果是菜单项
           {
            view_bool(i, B12, sparam);
            if(i == 0)
              {
               ChartSetInteger(0, CHART_SHOW_PERIOD_SEP, 0, B12[i]);
               return;
              }
            if(i == 1)
              {
               Print(B12[i]);
               ChartSetInteger(0, CHART_SHOW_TRADE_LEVELS, 0, B12[i]);
               return;
              }
            if(i == 2)
              {
               ChartSetInteger(0, CHART_SHOW_OHLC, 0, B12[i]);
               return;
              }
            if(i == 3)
              {
               ChartSetInteger(0, CHART_SHOW_PRICE_SCALE, 0, !B12[i]);
               return;
              }
            if(i == 4)
              {
               b隐藏原标尺 = !b隐藏原标尺;
               ChartSetInteger(0, CHART_SHOW_DATE_SCALE, 0, b隐藏原标尺);
               return;
              }
            if(i == 5)
              {
               ChartSetInteger(0, CHART_SHOW_ASK_LINE, 0, B12[i]);
               return;
              }
            if(i == 6)
              {
               ChartSetInteger(0, CHART_SHOW_GRID, 0, B12[i]);
               return;
              }
            return;
           }
        }
     }
  }
//开关状态与改变颜色
void view_bool(const int i, bool &myArray[], const  string sparam)
  {
   myArray[i] = !myArray[i];
   if(!myArray[i])
      ObjectSetInteger(0, sparam, OBJPROP_BGCOLOR, c0);//离开颜色
   else
      ObjectSetInteger(0, sparam, OBJPROP_BGCOLOR, c1);//内颜色
   return;
  }
//系统显示12
void menu12()
  {
   int inx = 12;
   string p2 = p + "12_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 10;
   double h = gh;
   string txt[10][3] =//数组不要超过2维
     {
        {"", "时段间隔竖线", "时段间隔竖线"},//0
        {"", "交易单横线", "持仓单在图表上的横线"},
        {"", "左上开高低收", "左上角开高低收价"},
        {"", "隐藏价格标尺", "打印机在纸上打印K线时用\n如果显示不正常\n多切换几次图表周期即可恢复"},
        {"", "隐藏时间标尺", "如果显示不正常\n多切换几次图表周期即可恢复"},
        {"", "ask卖价线", "ask卖价线"},
        {"", "网格", "网格"},
        {"", "", ""},
        {"", "", ""},
        {"", "", ""},//9
     };
   Edit(B[inx],  p2 + "x", "r",  "关闭", X[inx], Y[inx],  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "12系统显示", "标题可拖动", X[inx] + d(h), Y[inx], w - h, h); //标题不可编辑,可移动
   xm(12);
   for(int i = 0; i < zs12 ; i++)
     {
      string name = p2 + its(i);
      Edit(B[inx], name, txt[i][1], txt[i][2], X[inx], Y[inx] + d(h) * (i + 1), w, h);
     }
   view_clr(12, B12, zs12);
  }

//显示颜色
void view_clr(const int inx, bool &myArray[], const int zs)
  {
   for(int i = 0; i < zs; i++)
     {
      string   name = p  + is(inx) + "_" + its(i);
      if(!myArray[i])
         ObjectSetInteger(0, p  + is(inx) + "_" + its(i), OBJPROP_BGCOLOR, c0); //离开颜色
      else
         ObjectSetInteger(0, p  + is(inx) + "_" + its(i), OBJPROP_BGCOLOR, c1); //内颜色
     }
  }
//+------------------------------------------------------------------+
