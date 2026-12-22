//趋势方向17
void OCE23(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[23])
      return;
   string p2 = p + "23_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(!f(sparam, p2))
         return;
      bool dk0 = (iClose(NULL, PERIOD_D1, 0) > iOpen(NULL, PERIOD_D1, 0));
      bool dk1 = (iClose(NULL, PERIOD_D1, 1) > iOpen(NULL, PERIOD_D1, 1));
      bool ph1 = (iHigh(NULL, PERIOD_D1, 0) > iHigh(NULL, PERIOD_D1, 1));//破高
      bool pl1 = (iLow(NULL, PERIOD_D1, 0) < iLow(NULL, PERIOD_D1, 1));//破低
      double ih1 = iHigh(NULL, PERIOD_D1, 1);
      double il1 = iLow(NULL, PERIOD_D1, 1);
      if(sparam == p2 + "01")
        {
         if(a23禁止方向(dk0, ih1, il1))
            return;
         kaichang(dk0, "今日" + ((dk0) ? "多" : "空"));
        }
      if(sparam == p2 + "02")
        {
         if(a23禁止方向(dk1, ih1, il1))
            return;
         kaichang(dk1, "昨日" + ((dk1) ? "多" : "空"));
        }
      if(sparam == p2 + "03")
        {
         if(ph1 && !pl1 && !a23禁止方向(true, ih1, il1))
            kaichang(true, "今日已破前高开多");
         else
            if(!ph1 && pl1 && !a23禁止方向(false, ih1, il1))
               kaichang(false, "今日已破前低开空");
            else
               tc("今日还没有破位");
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //编辑框
     {
      if(sparam ==  p2 + "44")
        {
         i23ma = (int)otxt(sparam);
         if(i23ma < 3)
            i23ma = 3;
         otxt(sparam, is(i23ma));
        }
     }
  }
//+------------------------------------------------------------------+
bool a23禁止方向(bool dk0, double ph1, double pl1)
  {
   if(dk0 && Bid < pl1)
     {
      tc("当前价格低于前低,不能开多");
      return(true);
     }
   if(!dk0 && Bid > ph1)
     {
      tc("当前价格高于前高,不能开空");
      return(true);
     }
   return(false);
  }
//+------------------------------------------------------------------+
