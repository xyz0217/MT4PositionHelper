//+------------------------------------------------------------------+
void OCE22(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[22])
      return;
   string p2 = p + "22_";
   if(id == CHARTEVENT_OBJECT_CLICK)//
     {
      if(sparam == p2 + "周期")
        {
         for(int i = 0; i < zs22; i++)
           {
            a22tf[i] = (ENUM_TIMEFRAMES)Period();
            otxt(p2 + its(i) + "tf", TFToStr(a22tf[i]));
           }
         return;
        }
      if(sparam == p2 + "提醒")
        {
         if(B22a[0])
            for(int i = 0; i < zs22; i++)
              {
               B22a[i] = false;
               obg(p2 + its(i) + "tx", (B22a[i]) ? c1 : c0);
              }
         else
            for(int i = 0; i < zs22; i++)
              {
               B22a[i] = true;
               obg(p2 + its(i) + "tx", (B22a[i]) ? c1 : c0);
              }
         return;
        }
      if(sparam == p2 + "开仓")
        {
         if(B22b[0])
            for(int i = 0; i < zs22; i++)
              {
               B22b[i] = false;
               obg(p2 + its(i) + "kc", (B22b[i]) ? c1 : c0);
              }
         else
            if(box(true, "确定要全选开仓吗?", "全部选择开仓\n满足条件,则立即开仓\n每个条件开 " + ds2(d22lot) + " 手"))
               for(int i = 0; i < zs22; i++)
                 {
                  B22b[i] = true;
                  obg(p2 + its(i) + "kc", (B22b[i]) ? c1 : c0);
                 }
         return;
        }
      if(sparam == p2 + "txjg")
        {
         for(int i = 0; i < zs22; i++)
            a22time[i] = 0;//重置提醒间隔时间
         return;
        }
      for(int i = 0; i < zs22; i++)
        {
         if(sparam == p2 + its(i) + "tf")
           {
            a22tf[i] = (ENUM_TIMEFRAMES)Period();
            otxt(sparam, TFToStr(a22tf[i]));
            return;
           }
         if(sparam == p2 + its(i) + "tx")
           {
            B22a[i] = !B22a[i];
            obg(sparam, (B22a[i]) ? c1 : c0);
            return;
           }
         if(sparam == p2 + its(i) + "kc")
           {
            B22b[i] = !B22b[i];
            obg(sparam, (B22b[i]) ? c1 : c0);
            return;
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//
     {
      for(int i = 0; i < zs22; i++)
        {
         if(sparam == p2 + its(i) + "txjg")
           {
            i22间隔[i] = si(otxt(sparam));
            return;
           }
        }
      if(sparam == p2 + "lot")
        {
         d22lot = sd(otxt(sparam));
         if(d22lot < 0.01)
            d22lot = 0.01;
         otxt(sparam, ds2(d22lot));
         return;
        }
      if(sparam == p2 + "maup")
        {
         a22maup = si(otxt(sparam));
         return;
        }
      if(sparam == p2 + "madn")
        {
         a22madn = si(otxt(sparam));
         return;
        }
      if(sparam == p2 + "madn")
        {
         a22madn = si(otxt(sparam));
         return;
        }
      if(sparam == p2 + "12can")//放量比
        {
         a22flb = sd(otxt(sparam));
         otxt(sparam, ds1(a22flb));
         return;
        }
      for(int i = 0; i < zs22; i++)
        {
         if(i != 12)
            if(sparam == p2 + its(i) + "can")
              {
               i22can[i] = (int)otxt(sparam);
               if(i22can[i] < 2)
                  i22can[i] = 2;
               otxt(sparam, is(i22can[i]));
               return;
              }
        }
     }
  }
//+------------------------------------------------------------------+
