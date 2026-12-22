//+------------------------------------------------------------------+
void OCE36(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[36])
      return;
   string p2 = p + "36_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "00" || sparam == p2 + "01")
        {
         B[42] = !B[42];
         menu42();
         return;
        }
      if(sparam == p2 + "10")
        {
         i36type = 0;
         del(p2);
         menu(36);
         return;
        }
      if(sparam == p2 + "11")
        {
         i36type = 1;
         del(p2);
         menu(36);
         return;
        }
      if(sparam == p2 + "12")
        {
         i36type = 2;
         del(p2);
         menu(36);
         return;
        }
      //SetTP36()
      if(sparam == p2 + "p43")//键
        {
         v40viewline();
         i36止损价格 = d40KeyPrice;
         otxt(p2 + "p41", ds(d40KeyPrice));
         return;
        }
      if(sparam == p2 + "p53")//键
        {
         v40viewline();
         i36止盈价格 = d40KeyPrice;
         otxt(p2 + "p51", ds(d40KeyPrice));
         return;
        }
      if(sparam == p2 + "d42")
        {
         B[37] = !B[37];
         if(i37atr == 2)
            B[37] = true;
         i37atr = 1;
         menu37();
         return;
        }
      if(sparam == p2 + "d52")
        {
         B[37] = !B[37];
         if(i37atr == 1)
            B[37] = true;
         i37atr = 2;
         menu37();
         return;
        }
      if(sparam == p2 + "d43")
         SetSL36d();
      if(sparam == p2 + "d53")
         SetTP36d();
      if(sparam == p2 + "p44")
         SetSL36p();
      if(sparam == p2 + "p54")
         SetTP36p();
      if(sparam == p2 + "e43")
         SetSL36e();
      if(sparam == p2 + "e53")
         SetTP36e();
      if(sparam == p2 + "自动止损止盈")
        {
         b36自动止损止盈 = !b36自动止损止盈;
         obg(sparam, (b36自动止损止盈) ? cr : c0);
         otxt(sparam, "自动止损止盈" + bx(b36自动止损止盈));
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p2 + "d41")
         i36止损点数 = si(otxt(sparam));
      if(sparam == p2 + "d51")
         i36止盈点数 = si(otxt(sparam));
      if(sparam == p2 + "p41")
         i36止损价格 = sd(otxt(sparam));
      if(sparam == p2 + "p51")
         i36止盈价格 = sd(otxt(sparam));
      if(sparam == p2 + "e41")
         i36止损金额 = sd(otxt(sparam));
      if(sparam == p2 + "e51")
         i36止盈金额 = sd(otxt(sparam));
     }
  }
//+------------------------------------------------------------------+
