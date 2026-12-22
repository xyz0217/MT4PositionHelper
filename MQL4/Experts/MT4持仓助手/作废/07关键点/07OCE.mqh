//+------------------------------------------------------------------+
void OnTick07()
  {
   if(a07移动止损)
      当前货币移动止损(CalcPrice(NULL, TF[tfi], G_keyi));
  }
//+------------------------------------------------------------------+
void OCE07(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[7])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p + "07_移动止损")
        {
         a07移动止损 = !a07移动止损;
         obg(sparam, (a07移动止损) ? cr : c0);
        }
      if(sparam == p + "07_挂多")
         mouseguadan(true, KeyPrice, TFToStr(TF[tfi],false) +" "+ keypoint_txt[G_keyi] + " 挂多"); //挂多单
      if(sparam == p + "07_挂空")
         mouseguadan(false, KeyPrice, TFToStr(TF[tfi],false) +" "+ keypoint_txt[G_keyi] + " 挂空"); //挂多单
      if(sparam == p + "07_追单")
         guadanzj(true, KeyPrice, TFToStr(TF[tfi],false) +" "+ keypoint_txt[G_keyi] + " 挂追单"); //挂多单
      if(sparam == p + "07_截单")
         guadanzj(false, KeyPrice, TFToStr(TF[tfi],false)+" "+ keypoint_txt[G_keyi] + " 挂截单"); //挂多单
      if(sparam == p + "07_19")
         SearchTREND();//获取趋势线
      for(int i = 0; i < zs07; i++)
        {
         if(sparam == p + "07_" + its(i))
           {
            G_keyi = i;
            otxt(p + "07_序号i", is(G_keyi));
            otxt(p + "08_03", keypoint_txt[i]);
            GlobalVariableSet(p + "G_keyi", G_keyi);
            clr7();
            a07viewline();
            otxt(p + "08_14", (string)CalcPrice(NULL, TF[tfi], G_keyi));
            if(b15开仓依据)
              {
               i15开仓依据i = i;
               s15edit2[2] = TFToStr(TF[tfi]);
               s15edit2[3] = keypoint_txt[i];
               s15edit2[4] = is(i);
               otxt(p + "15_B02", s15edit2[2]);
               otxt(p + "15_B03", s15edit2[3]);
               otxt(p + "15_B04", s15edit2[4]);
               if(i == 0)
                 {
                  s15edit2[11] = is(i07fix);//自动添加参数
                  otxt(p + "15_B11", s15edit2[11]);
                 }
               if(i == 1)
                 {
                  s15edit2[11] = is(i07MA);
                  otxt(p + "15_B11", s15edit2[11]);
                 }
               if(i == 5 || i == 6)
                 {
                  s15edit2[11] = is(i07KN);
                  otxt(p + "15_B11", s15edit2[11]);
                 }
               v15保存();
              }
            if(b15止损依据)//结构列表
              {
               i15止损依据i = i;
               s15edit3[2] = TFToStr(TF[tfi]);
               s15edit3[3] = keypoint_txt[i];
               s15edit3[4] = is(i);
               otxt(p + "15_C02", s15edit3[2]);
               otxt(p + "15_C03", s15edit3[3]);
               otxt(p + "15_C04", s15edit3[4]);
               if(i == 0)
                 {
                  s15edit3[11] = is(i07fix);//自动添加参数
                  otxt(p + "15_C11", s15edit3[11]);
                 }
               if(i == 1)
                 {
                  s15edit3[11] = is(i07MA);
                  otxt(p + "15_C11", s15edit3[11]);
                 }
               if(i == 5 || i == 6)
                 {
                  s15edit3[11] = is(i07KN);
                  otxt(p + "15_C11", s15edit3[11]);
                 }
               v15保存();
              }
            if(b15止盈依据)
              {
               i15止盈依据i = i;
               s15edit4[2] = TFToStr(TF[tfi]);
               s15edit4[3] = keypoint_txt[i];
               s15edit4[4] = is(i);
               otxt(p + "15_D02", s15edit4[2]);
               otxt(p + "15_D03", s15edit4[3]);
               otxt(p + "15_D04", s15edit4[4]);
               if(i == 0)
                 {
                  s15edit4[11] = is(i07fix);
                  otxt(p + "15_D11", s15edit4[11]);
                 }
               if(i == 1)
                 {
                  s15edit4[11] = is(i07MA);
                  otxt(p + "15_D11", s15edit4[11]);
                 }
               if(i == 5 || i == 6)
                 {
                  s15edit4[11] = is(i07KN);
                  otxt(p + "15_D11", s15edit4[11]);
                 }
               //ChartRedraw(0);
               v15保存();
              }
            if(a35止损依据修改)//35单独的止损修改
              {
               a35止损依据i = i;
               a35txt[4] = TFToStr(TF[tfi]);
               a35txt[5] = keypoint_txt[i];
               a35txt[6] = is(i);
               otxt(p + "35_周期", a35txt[4]);
               otxt(p + "35_止损依据", a35txt[5]);
               otxt(p + "35_序号", a35txt[6]);
               if(i == 0)
                  a35txt[7] = is(i07fix);
               if(i == 1)
                  a35txt[7] = is(i07MA);
               if(i == 5 || i == 6)
                  a35txt[7] = is(i07KN);
               otxt(p + "35_参数1", a35txt[7]);
               a35保存();
              }
            return;
           }
        }
      if(sparam == p + "07_clr")
        {
         lli = 1;
         b线型 = true;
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
         b07viewline = !b07viewline;
         GlobalVariableSet(p + "b07viewline", b07viewline);
         obg(sparam, (b07viewline) ? c1 : c0);
         if(!b07viewline)
            ObjectDelete(0, p + "line01");//删除
         else
            a07viewline();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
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
         GlobalVariableSet(p + "MA", i07MA);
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
      if(sparam == p + "07_03整数")
        {
         a1103整数 = si(otxt(sparam));
         otxt(sparam, is(a1103整数));
        }
      if(sparam == p + "07_03指数")
        {
         a1103指数 = si(otxt(sparam));
         otxt(sparam, is(a1103指数));
        }
     }
  }
//+------------------------------------------------------------------+
