//+------------------------------------------------------------------+
void OCE04(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[4])
      return;
   string p2 = p  + "04_";
   if(id == CHARTEVENT_OBJECT_CLICK)
     {

      if(sparam == p2 + "b04阴阳")
        {
         b04阴阳 = !b04阴阳;
         otxt(sparam, (b04阴阳) ? "阴线||" : "阳线||");
         return;
        }
      if(sparam == p2 + "b04启用收线平仓")
        {
         b04启用收线平仓 = !b04启用收线平仓;
         d04收线时间 = iTime(NULL, 0, 0) + (int)Period() * 60;//??
         obg(sparam, (b04启用收线平仓) ? cr : c0);
         otxt(sparam, (b04启用收线平仓) ? "启用√" : "停止×");
         otxt(p2 + "收线时间", TimeToString(d04收线时间));
         otxt(p2 + "收线倒计时", TimeToString(d04收线时间));
         i04收线周期 = (ENUM_TIMEFRAMES)Symbol();
         s04收线周期 = TFToStr(i04收线周期, false);
         otxt(p2 + "收线周期", s04收线周期);
         return;
        }
      if(sparam == p2 + "启用时间平仓")
        {
         b04启用时间平仓 = !b04启用时间平仓;
         obg(sparam, (b04启用时间平仓) ? cr : c0);
         otxt(sparam, "启用" + bx(b04启用时间平仓));
         if(b04启用时间平仓 && TimeLocal() >= a04平仓时间)
           {
            b04启用时间平仓 = false;
            tc("设置时间小于当前时间,请重新设置时间");
           }
           return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      if(sparam == p2 + "时间")
        {
         a04平仓时间 = StringToTime(otxt(sparam));
         if(TimeLocal() >= a04平仓时间)
           {
            tc("设置时间小于当前时间,请重新设置");
            a04平仓时间 = TimeLocal() + PERIOD_D1;
           }
         otxt(sparam, TimeToString(a04平仓时间));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
