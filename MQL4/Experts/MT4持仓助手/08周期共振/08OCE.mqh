//关键点
void OCE08(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[8])
      return;
   string p2 = p  + "08_";
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2 + "jg")
        {
         i08jg = si(otxt(sparam));
         t08limit = 0;
         return;
        }
      if(sparam == p2 + "lot")
        {
         d08lot = sd(otxt(sparam));
         if(d08lot < 0.01)
            d08lot = 0.01;
         otxt(sparam, ds2(d08lot));
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "提醒")
        {
         b08tx = !b08tx;
         otxt(sparam, (b08tx) ? "提醒√" : "提醒×");
         obg(sparam, (b08tx) ? c1 : c0);
         return;
        }
      if(sparam == p2 + "开仓")
        {
         b08kc = !b08kc;
         otxt(sparam, (b08kc) ? "开仓√" : "开仓×");
         obg(sparam, (b08kc) ? c1 : c0);
         return;
        }
      for(int i = 0; i < zs08; i++)
        {
         if(sparam == p2 + its(i) + "fx")
           {
            b08fx[i] = !b08fx[i];
            obg(sparam, (b08fx[i]) ? c1 : c0);
            otxt(sparam, (b08fx[i]) ? "√" : "×");
            otxt(p2 + "N", is(a08fxzs()));
            return;
           }
        }
     }
  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
