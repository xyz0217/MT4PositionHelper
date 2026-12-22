//+------------------------------------------------------------------+
void OCE40(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[40])
      return;
   string p2 = p + "40_";
   if(!f(sparam, p2))
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      for(int i = 0; i < zs40; i++)
        {
         if(sparam == p2 + "" + its(i))
           {
            I23[i23选中][2] = i;//23关键列表
            otxt(p + "23_" + its(i23选中) + "02", T40[i][0]);
            i40key = i;
            clr40();
            v40viewline();
            otxt(p + "41_keyname", T40[i40key][0]);
            otxt(p + "41_keyprice", ds(d40KeyPrice));
            
            
            GlobalVariableSet(p + "i40key", i40key);//用于配套指标
            //otxt(p + "08_14", (string)v40CalcPrice(NULL, TF[tfi], i40key));
            return;
           }
        }
      if(sparam == p2 + "挂多")
         mouseguadan(true, d40KeyPrice, TFToStr(TF[tfi], false) + " " + T40[i40key][0] + " 挂多"); //挂多单
      if(sparam == p2 + "挂空")
         mouseguadan(false, d40KeyPrice, TFToStr(TF[tfi], false) + " " + T40[i40key][0] + " 挂空"); //挂多单
      if(sparam == p2 + "追单")
         guadanzj(true, d40KeyPrice, TFToStr(TF[tfi], false) + " " + T40[i40key][0] + " 挂追单"); //挂多单
      if(sparam == p2 + "截单")
         guadanzj(false, d40KeyPrice, TFToStr(TF[tfi], false) + " " + T40[i40key][0] + " 挂截单"); //挂多单
      if(sparam == p2 + "tf")
        {
         B[2] = !B[2];
         obg(sparam, (B[2]) ? c1 : c0);
         menu02();
         return;
        }
      if(sparam == p2 + "qb") //前景背景
        {
         b40bg = !b40bg;
         obb(sparam, b40bg);
         otxt(p2 + "qb", (b40bg) ? "背" : "前");
         ObjectSetInteger(0,  p + "line01", OBJPROP_BACK, b40bg);
         return;
        }
      if(sparam == p2 + "view") //显示隐藏
        {
         b40view = !b40view;
         GlobalVariableSet(p + "b40view", b40view);//用于配套指标
         otxt(sparam, (b40view) ? "显示" : "隐藏");
         obg(sparam, (b40view) ? c1 : c0);
         if(!b40view)
            del(p + "line01");//删除
         else
            v40viewline();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam ==  p2 + "bias")
        {
         i40bias = si(otxt(sparam));
         otxt(sparam, is(i40bias));
         return;
        }
      if(sparam ==  p2 + "MA")
        {
         i40MA = si(otxt(sparam));
         otxt(sparam, is(i40MA));
         GlobalVariableSet(p + "i40MA", i40MA);
         return;
        }
      if(sparam ==  p2 + "KN")
        {
         i40KN = si(otxt(sparam));
         otxt(sparam, is(i40KN));
         return;
        }
      if(sparam ==  p2 + "HT")
        {
         d40HT = sd(otxt(sparam));
         otxt(sparam, ds3(d40HT));
         return;
        }
      if(sparam ==  p2 + "ZZdep")
        {
         i40ZZdep = si(otxt(sparam));
         otxt(sparam, is(i40ZZdep));
         return;
        }
      if(sparam == p2 + "整数")
        {
         a1103整数 = si(otxt(sparam));
         otxt(sparam, is(a1103整数));
         return;
        }
      if(sparam == p2 + "指数")
        {
         a1103指数 = si(otxt(sparam));
         otxt(sparam, is(a1103指数));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
