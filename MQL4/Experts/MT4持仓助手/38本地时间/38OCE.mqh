//+------------------------------------------------------------------+
void OCE38(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   string p2 = p + "38_";
   if(id == CHARTEVENT_MOUSE_MOVE)
     {
      if(!b38启用)
         return;
      if(sparam == "1")
        {
         ObjectDelete(0, p + "38_movetime"); //删除指定对象
         b16mousegetvstart = false;
        }
      datetime dt = timecha() + i38偏移H * 3600;
      if(b16mousegetvstart)
        {
         int      mousex     = (int)lparam;
         int      mousey     = 0;
         int window;
         datetime timecurrent;
         double price;
         if(ChartXYToTimePrice(0, mousex, mousey, window, timecurrent, price))
           {
            a38Edit(true, p + "38_movetime", "" + TimeToString(timecurrent + dt, TIME_MINUTES), "", mousex - dp(3 * i38zt), dp(1.2 * i38zt), 6 * i38zt, 1.2 * i38zt, clrWhite);
           }
        }
     }
   if(!B[38])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      if(sparam == p2 + "00")
        {
         b38启用 = !b38启用;
         obg(sparam, (b38启用) ? cr : c0);
         return;
        }
      if(sparam == p2 + "01")
        {
         b38底标开关 = !b38底标开关;
         obg(sparam, (b38底标开关) ? c1 : c0);
         a38显示下标(b38底标开关);
         return;
        }
      if(sparam == p2 + "22")
        {
         b38自定间隔 = !b38自定间隔;
         obg(sparam, (b38自定间隔) ? c1 : c0);
         a38显示下标(b38底标开关);
         return;
        }
      if(sparam == p2 + "30")
        {
         b隐藏原标尺 = !b隐藏原标尺;
         obg(sparam, (b隐藏原标尺) ? cr : c0);
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2 + "13")
        {
         i38偏移H = si(otxt(sparam));
         GlobalVariableSet("GV38time_cha_pianyi",i38偏移H);
         return;
        }
      if(sparam == p2 + "21")
        {
         i38自定间隔H = si(otxt(sparam));
         if(i38自定间隔H < 1)
            i38自定间隔H = 1;
         otxt(sparam, is(i38自定间隔H));
         a38显示下标(b38底标开关);//显示
         return;
        }
     }
  }
//+------------------------------------------------------------------+
