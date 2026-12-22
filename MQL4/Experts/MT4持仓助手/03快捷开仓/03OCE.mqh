//图表事件
void OCE03(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[3])
      return;
   string p2 = p  + "03_";
   if(!f(sparam, p2))//如果有鼠标移动不可这样
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam ==  p2 + "DrawOrdHistory")
        {
         b03History[0] = !b03History[0];
         DrawOrdHistory(b03History[0]);
         obb(p2 + "DrawOrdHistory", b03History[0]);
         return;
        }
      if(sparam ==  p2 + "DrawOrdHistory2")
        {
         b03History[1] = !b03History[1];
         DrawOrdHistory2(b03History[1]);
         obb(p2 + "DrawOrdHistory2", b03History[1]);
         return;
        }
      if(sparam ==  p2 + "00")
        {
         Closedkyk(false);
         delgua(false);
         return;
        }
      if(sparam ==  p2 + "01")
         Closedkyk(true, 1, 0);
      if(sparam ==  p2 + "02")
         Closedkyk(true, -1, 0);
      if(sparam ==  p2 + "03") //
         Closedkyk(true, 0, 1);
      if(sparam ==  p2 + "04") //
         Closedkyk(true, 0, -1);
      if(sparam == p  + "03_持仓单")
        {
         b03挂单 = false;
         obg(p  + "03_持仓单", (b03挂单) ? c0 : c1);
         obg(p  + "03_挂单", (b03挂单) ? c1 : c0);
         return;
        }
      if(sparam == p  + "03_挂单")
        {
         b03挂单 = true;
         obg(p  + "03_持仓单", (b03挂单) ? c0 : c1);
         obg(p  + "03_挂单", (b03挂单) ? c1 : c0);
         return;
        }
      if(sparam == p  + "03_删除挂单")
         v03删除批量挂单(false);
      if(sparam == p  + "03_批量删除")
         v03删除批量挂单(true);
      if(sparam == p  + "03_上下")
        {
         b03上下 = !b03上下;
         otxt(p  + "03_上下", (b03上下) ? "向上↑" : "向下↓");
         return;
        }
      s = Symbol() + ((b03挂单) ? " 挂单 " : " 持仓单 ");
      if(sparam == p  + "03_DelTP")
         DelTP2(b03挂单);
      if(sparam == p  + "03_DelSL")
         DelSL2(b03挂单);
      if(sparam == p  + "03_SetSL")
         SetSL2(b03挂单);
      if(sparam == p  + "03_SetTP")
         SetTP2(b03挂单);
      if(sparam == p  + "03_sell")
         onekeyOpen(false);
      if(sparam == p  + "03_buy")
         onekeyOpen(true);
      if(sparam == p  + "03_protectSL")
         protectSL(true);
      if(sparam == p  + "03_protectTP")
         protectTP(true);
      if(sparam == p  + "03_sym+")
        {
         isym++;
         if(isym > SymbolsTotal(true) - 1)
            isym = 0;
         if(SymbolName(isym, true) == "USXUSD")//排除此隐藏商品
            isym++;
         ChartSetSymbolPeriod(0, SymbolName(isym, true), 0); //改变当前图表货币
         return;
        }
      if(sparam == p  + "03_sym-")
        {
         isym--;
         if(isym < 0)
            isym = SymbolsTotal(true) - 1;
         if(SymbolName(isym, true) == "USXUSD")
            isym--;
         ChartSetSymbolPeriod(0, SymbolName(isym, true), 0); //改变当前图表货币
         return;
        }
      if(sparam == p  + "03_sym")//显示货币列表
        {
         B[1] = !B[1];
         menu01();
         return;
        }
      if(sparam == p  + "03_+1")
        {
         G_lot += 1;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_+0.1")
        {
         G_lot += 0.1;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_+0.01")
        {
         G_lot += 0.01;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_-1")
        {
         if(G_lot - 1 < 0)
            G_lot = 0.01;
         else
            G_lot -= 1;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_-0.1")
        {
         if(G_lot - 0.1 < 0)
            G_lot = 0.01;
         else
            G_lot -= 0.1;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_-0.01")
        {
         if(G_lot - 0.01 < 0)
            G_lot = 0.01;
         else
            G_lot -= 0.01;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_×")
        {
         G_lot *= StringToDouble(otxt(p + "03_倍"));
         if(G_lot < 0)
            G_lot = 0.01;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_÷")
        {
         G_lot /= StringToDouble(otxt(p + "03_倍"));
         if(G_lot < 0)
            G_lot = 0.01;
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "6_0", DoubleToStr(G_lot, 2));
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      if(sparam == p  + "03_数量")
        {
         i03挂单数量 = (int)otxt(sparam);
         otxt(sparam, (string)i03挂单数量);
         return;
        }
      if(sparam == p  + "03_间隔")
        {
         i03挂单间隔 = (int)otxt(sparam);
         otxt(sparam, (string)i03挂单间隔);
         return;
        }
      if(sparam == p  + "03_增量")
        {
         d03挂单增量 = NormalizeDouble(StrToDouble(otxt(sparam)), 2);
         otxt(sparam, DoubleToStr(d03挂单增量, 2));
         return;
        }
      if(sparam == p  + "03_手")
        {
         G_lot = StringToDouble(ObjectGetString(0,  p  + "03_手", OBJPROP_TEXT));
         if(G_lot < 0)
            G_lot = 0.01;
         G_lot = NormalizeDouble(G_lot, 2);
         otxt(p + "03_手", DoubleToStr(G_lot, 2));
         otxt(p + "06_00", DoubleToStr(G_lot, 2));
         otxt(p + "08_12", DoubleToStr(G_lot, 2));
         return;
        }
      if(sparam == p  + "03_倍")
        {
         d03倍数 = StringToDouble(ObjectGetString(0,  p  + "03_倍", OBJPROP_TEXT));
         if(d03倍数 <= 0 || d03倍数 == 1)
            d03倍数 = 2;
         otxt(p + "03_倍", DoubleToStr(d03倍数, 1));
         return;
        }
      if(sparam == p  + "03_G_SL")//止损点
        {
         int  spread = 2 * (int)SymbolInfoInteger(NULL, SYMBOL_SPREAD) + 1; //点差
         G_SL = si(otxt(p + "03_G_SL"));
         if(G_SL != 0 && G_SL < spread)
           {
            G_SL = spread;
            tc(Symbol() + " 止损最小距离:", is(spread), "点");
           }
         otxt(p + "03_G_SL", is(G_SL));
         return;
        }
      if(sparam == p  + "03_G_TP") //止盈点
        {
         int  spread = 2 * (int)SymbolInfoInteger(NULL, SYMBOL_SPREAD) + 1; //点差
         G_TP = si(otxt(p + "03_G_TP"));
         if(G_TP != 0 && G_TP < spread)
           {
            G_TP = spread;
            tc(Symbol() + " 止盈最小距离:", is(spread), "点");
           }
         otxt(p + "03_G_TP", is(G_TP));
         return;
        }
      if(sparam == p  + "03_" + "protect_point") //保本附加盈利点数
        {
         G_protect_int = StrToInteger(otxt(sparam));
         otxt(sparam, is(G_protect_int));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
