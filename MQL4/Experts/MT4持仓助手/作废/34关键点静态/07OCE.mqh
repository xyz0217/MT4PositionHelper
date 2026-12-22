
void OCE07(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[7])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p + "07_19")
         SearchTREND();//获取趋势线
      for(int i = 0; i < gjdzs; i++)
        {
         if(sparam == p + "07_" + its(i))
           {
            G_keyi = i;
            otxt(p + "07_序号i", is(G_keyi));
            otxt(p + "08_03", keypoint_txt[i]);
            GlobalVariableSet("G_Keyi", i);
            clr7();
            CalcPrice();
            otxt(p + "08_14", (string)CalcPrice());
            if(b15开仓依据)
              {
               i15开仓依据i = i;
               s15edit2[1] = TFToStr(G_TF);
               s15edit2[3] = keypoint_txt[i];
               s15edit2[4] = is(i);
               otxt(p + "15_开仓周期", s15edit2[1]);
               otxt(p + "15_开仓依据名称", keypoint_txt[i15开仓依据i]);
               otxt(p + "15_开仓keyi", (string)i);
               v15保存();
              }
            if(b15止损依据)
              {
               i15止损依据i = i;
               s15edit3[1] = TFToStr(G_TF);
               s15edit3[3] = keypoint_txt[i];
               s15edit3[4] = is(i);
               otxt(p + "15_止损周期", s15edit3[1]);
               otxt(p + "15_止损依据名称", keypoint_txt[i15止损依据i]);
               otxt(p + "15_止损keyi", (string)i);
               if(i == 0)
                 {
                  s15edit3[9] = is(i07fix);
                  otxt(p + "15_止损参数1", s15edit3[9]);
                 }
               if(i == 1)
                 {
                  s15edit3[9] = is(i07MA);
                  otxt(p + "15_止损参数1", s15edit3[9]);
                 }
               if(i == 5 || i == 6)
                 {
                  s15edit3[9] = is(i07KN);
                  otxt(p + "15_止损参数1", s15edit3[9]);
                 }
               v15保存();
              }
            return;
           }
        }
      if(sparam == p + "07_clr")
        {
         li = 1;
         s19状态栏 = "选择依据价格线颜色";
         线型选择状态 = "依据价格线";
         B[19] = true;
         menu19();
         B[21] = true;
         menu21();
        }
      if(sparam == p + "07_tf")
        {
         B[2] = !B[2];
         obg(sparam, (B[2]) ? c1 : c0);
         menu02();
        }
      if(sparam == p + "07_view")//显示隐藏
        {
         b08viewline = !b08viewline;
         B[20] = b08viewline;
         menu20();//显示状态栏
         obg(sparam, (b08viewline) ? c1 : c0);
         if(!b08viewline)
            ObjectDelete(0, p + "line01");//删除
         else
            CalcPrice();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam ==  p + "07_接近点数")
        {
         i07接近点数 = si(otxt(sparam));
         otxt(sparam, is(i07接近点数));
        }
      if(sparam ==  p + "07_bias")
        {
         i07bias = si(otxt(sparam));
         otxt(sparam, is(i07bias));
        }
      if(sparam ==  p + "07_fix")
        {
         i07fix = si(otxt(sparam));
         otxt(sparam, is(i07fix));
        }
      if(sparam ==  p + "07_MA")
        {
         i07MA = si(otxt(sparam));
         otxt(sparam, is(i07MA));
        }
      if(sparam ==  p + "07_KN")
        {
         i07KN = si(otxt(sparam));
         otxt(sparam, is(i07KN));
        }
      if(sparam ==  p + "07_ZZdep")
        {
         i07ZZdep = si(otxt(sparam));
         otxt(sparam, is(i07ZZdep));
        }
      if(sparam ==  p + "07_ZZstart")
        {
         i07ZZstart = si(otxt(sparam));
         otxt(sparam, is(i07ZZstart));
        }
     }
  }