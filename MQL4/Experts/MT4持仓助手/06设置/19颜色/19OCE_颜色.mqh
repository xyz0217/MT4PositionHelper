//
void OCE19(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[19])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      string p2 = p + "19_";
      if(sparam == p2 + "yin")//点击线色
        {
         cci = 5;
         b线型 = false;
         otxt(p2 + "状态栏", cctxt[5]); //修改状态栏
         return;
        }
      if(sparam == p2 + "yang")//点击线色
        {
         cci = 6;
         b线型 = false;
         otxt(p2 + "状态栏", cctxt[6]); //修改状态栏
         return;
        }
      for(int i = 0; i < zsl; i++)
        {
         if(sparam == p2 + its(i))//点击线色
           {
            lli = i;
            b线型 = true;
            otxt(p2 + "状态栏", ltxt[i]); //修改状态栏
            return;
           }
        }
      if(StringFind(sparam, p2 + "clr", 0) > -1) //选中颜色名
        {
         lc[0] = (color)StringSubstr(sparam, StringLen(p2));//选中的颜色方块
         obg(p2 + "vclr", lc[0]);//改变样色
         ObjectSetInteger(0, p + "21_样线", OBJPROP_COLOR, lc[0]);//改变线形颜色
         if(!b线型)
           {
            CC[cci] = lc[0];
            switch(cci)//选中颜色
              {
               case  0:
                  break;
               case  1:
                  clrm =  lc[0];
                  redraw_submenu();//重绘颜色
                  break;
               case  2:
                  c0 = lc[0];
                  redraw_submenu();
                  break;
               case  3:
                  c1 = lc[0];
                  redraw_submenu();
                  break;
               case  4:
                  clre = lc[0];
                  redraw_submenu();
                  break;
               case  5:
                  clrt = lc[0];
                  redraw_submenu();
                  break;
               case  6:
                  clrbk =  lc[0];
                  redraw_submenu();
                  break;
               case  7:
                  cr =  lc[0];
                  redraw_submenu();
                  break;
               case  8:
                  cb =  lc[0];
                  redraw_submenu();
                  break;
               case  9:
                  CC[9] = lc[0];
                  ChartSetInteger(0, CHART_COLOR_CHART_DOWN, CC[9]);
                  menu20();
                  break;
               case  10:
                  CC[10] = lc[0];
                  ChartSetInteger(0, CHART_COLOR_CANDLE_BEAR, CC[10]);
                  menu20();
                  break;
               case  11:
                  CC[11] = lc[0];
                  ChartSetInteger(0, CHART_COLOR_CHART_UP, CC[11]);
                  menu20();
                  break;
               case  12:
                  CC[12] = lc[0];
                  ChartSetInteger(0, CHART_COLOR_CANDLE_BULL, CC[12]);
                  menu20();
                  break;
              }
           }
         if(b线型)
           {
            lc[lli] = lc[0];
            switch(lli)//选中颜色,立刻修改线形颜色
              {
               case  0:
                  break;
               case  1:
                  oclr(p + "line01", lc[0]);//趋势线
                  obg(p + "07_clr", lc[0]);
                  obg(p + "33_clr", lc[0]);
                  break;
               case  2:
                  obg(p + "11_line02", lc[0]);//昨日四价 横线和竖线
                  昨日四价(B11[1]);
                  break;
               case  3:
                  obg(p + "11_line03", lc[0]);
                  昨日四价(B11[1]);
                  break;
               case  4:
                  obg(p + "11_line04", lc[0]);//整点竖线
                  obj_vline(B11[2]);
                  break;
               case  5:
                  DrawOrdHistory(b03History[0]);
                  DrawOrdHistory2(b03History[1]);
                  break;
               case  6:
                  DrawOrdHistory(b03History[0]);
                  DrawOrdHistory2(b03History[1]);
                  break;
               case  7:
                  DrawOrdHistory(b03History[0]);
                  DrawOrdHistory2(b03History[1]);
                  break;
               case  8:
                  DrawOrdHistory(b03History[0]);
                  DrawOrdHistory2(b03History[1]);
                  break;
               case  9:
                  a11整数线();
                  break;
               case  15:
                  ObjectSetInteger(0, p + "line15", OBJPROP_COLOR, lc[0]);
                  ObjectSetInteger(0, p + "line15b", OBJPROP_COLOR, lc[0]);
                  break;
               case  16:
                  ObjectSetInteger(0, p + "line16", OBJPROP_COLOR, lc[0]);
                  ObjectSetInteger(0, p + "line16b", OBJPROP_COLOR, lc[0]);
                  break;
              }
            menu24();
           }
        }
     }
  }
//
