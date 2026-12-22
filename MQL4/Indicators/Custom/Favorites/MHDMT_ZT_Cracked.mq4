//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2018, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#property indicator_chart_window
#property indicator_buffers 6
#property indicator_color1 C'140,140,140'
#property indicator_color2 C'140,140,140'
#property indicator_color3 Red
#property indicator_color4 Lime
#property indicator_color5 C'166,166,0'
#property indicator_color6 C'166,166,0'
#define PREFIX "MHDMT_ZT_"
//屏蔽了一部分代码 方便EA读取 指标值 xyz0217 2024.07.13
// 这个指标 需要 根目录有 另外两个 辅助指标   MHDMT_XMA.ex4 MHDMT_GRAY_BELT.ex4 不能改名字 和位置
extern color duo_color =C'100,0,0';
extern color kong_color =C'0,80,0';
extern color zhendang_color  = C'64,64,64';
extern bool  SL_TXT     =false;
extern bool  TXT        = false;
extern bool  windowFirstVisibleBar    = true;
extern int   HistoryBar = 500;

int Gi_unused_80 = -1;
int G_width_84 = 0;
double G_ibuf_88[];
double G_ibuf_92[];
double G_ibuf_96[];
double G_ibuf_100[];
double G_ibuf_104[];
double G_ibuf_108[];
int Gi_unused_112 = 0;
int Gi_unused_116 = 0;
string Gs_120 = "MHDMT_XMA";
string Gs_128 = "MHDMT_GRAY_BELT";

// E37F0136AA3FFAF149B351F6A4C948E9
int init()
  {
//   string Ls_unused_0;
   IndicatorBuffers(6);
   SetIndexStyle(0, DRAW_LINE);
   SetIndexBuffer(0, G_ibuf_88);
   SetIndexStyle(1, DRAW_LINE);
   SetIndexBuffer(1, G_ibuf_92);
   SetIndexStyle(2, DRAW_LINE, STYLE_DOT);
   SetIndexBuffer(2, G_ibuf_96);
   SetIndexStyle(3, DRAW_LINE, STYLE_DOT);
   SetIndexBuffer(3, G_ibuf_100);
   SetIndexStyle(4, DRAW_LINE);
   SetIndexBuffer(4, G_ibuf_104);
   SetIndexStyle(5, DRAW_LINE);
   SetIndexBuffer(5, G_ibuf_108);
   IndicatorShortName("MHDMT_ZT");
   SetIndexLabel(0, "ZD");
   SetIndexLabel(1, "ZK");
   SetIndexLabel(2, "KS");
   SetIndexLabel(3, "DS");
   SetIndexLabel(4, "GBH");
   SetIndexLabel(5, "GBL");
   return (0);
  }

// 52D46093050F38C27267BCE42543EF60
int deinit()
  {
   for(int i = ObjectsTotal()-1; i >= 0; i--)
      if(StringSubstr(ObjectName(i), 0, StringLen(PREFIX)) == PREFIX)
         ObjectDelete(ObjectName(i));
   return(0);
  }
// EA2B2676C28C0DB26D39331A336C6B92
int start()
  {
  if(Volume[0]==2)
  ObjectsDeleteAll(ChartID(),PREFIX);

///////////////////
   double Ld_0;
   double Ld_8;
   bool Li_16;
   bool Li_20;
   int ind_counted_28 = IndicatorCounted();
//ObjectsDeleteAll(WindowOnDropped());
   if(windowFirstVisibleBar)
      int Li_32 = WindowFirstVisibleBar();
   else
      Li_32 = HistoryBar;
   int highest_36 = iHighest(NULL, 0, MODE_HIGH, WindowBarsPerChart(), WindowFirstVisibleBar() - WindowBarsPerChart() + 1);
   double Ld_40 = (WindowPriceMax() - WindowPriceMin()) / 15.0;
   int window_48 = WindowOnDropped();

   if(TXT)
     {
      ObjectDelete(PREFIX+"duoqujian");
      ObjectDelete(PREFIX+"kongqujian");
      ObjectDelete(PREFIX+"zhendangqujian");
      ObjectCreate(PREFIX+"duoqujian", OBJ_TEXT, 0, Time[Li_32 / 2], High[highest_36]);
      ObjectSetText(PREFIX+"duoqujian", "[Red BULL range: only BUY, Do not short]", 16, "Arial Bold", Maroon);
      ObjectCreate(PREFIX+"kongqujian", OBJ_TEXT, 0, Time[Li_32 / 2], High[highest_36] - Ld_40);
      ObjectSetText(PREFIX+"kongqujian", "[Green BEAR range: only SHORT, Do not long]", 16, "Arial Bold", DarkGreen);
      ObjectCreate(PREFIX+"zhendangqujian", OBJ_TEXT, 0, Time[Li_32 / 2], High[highest_36] - 2.0 * Ld_40);
      ObjectSetText(PREFIX+"zhendangqujian", "[BIAS interval: long and short two-ways]", 16, "Arial Bold", zhendang_color);
     }
   for(int i = Li_32; i >= 0; i--)
     {
      Li_16 = FALSE;
      Li_20 = FALSE;
      G_ibuf_88[i] = 2.0 * iCustom(NULL, 0, Gs_120, 25, 25, 3, 1, i) - iCustom(NULL, 0, Gs_120, 25, 25, 2, 1, i);
      G_ibuf_92[i] = 2.0 * iCustom(NULL, 0, Gs_120, 25, 25, 2, 1, i) - iCustom(NULL, 0, Gs_120, 25, 25, 3, 1, i);
      G_ibuf_96[i] = 3.0 * (iCustom(NULL, 0, Gs_120, 61, 61, 2, 1, i) - iCustom(NULL, 0, Gs_120, 61, 61, 3, 1, i)) + iCustom(NULL, 0, Gs_120, 61, 61, 2, 1,
                     i);
      G_ibuf_100[i] = iCustom(NULL, 0, Gs_120, 61, 61, 3, 1, i) - 3.0 * (iCustom(NULL, 0, Gs_120, 61, 61, 2, 1, i) - iCustom(NULL, 0, Gs_120, 61, 61, 3, 1,
                      i));
      G_ibuf_104[i] = iCustom(NULL, 0, Gs_128, 2, i);
      G_ibuf_108[i] = iCustom(NULL, 0, Gs_128, 3, i);
      Ld_0 = iCustom(NULL, 0, Gs_128, 2, i) + 2.0 * iCustom(NULL, 0, Gs_128, 4, i);
      Ld_8 = iCustom(NULL, 0, Gs_128, 3, i) - 2.0 * iCustom(NULL, 0, Gs_128, 4, i);
      ObjectCreate(PREFIX+"Graybelt" + DoubleToStr(Time[i], 0), OBJ_TREND, window_48, Time[i], G_ibuf_104[i], Time[i], G_ibuf_108[i]);
      ObjectSet(PREFIX+"Graybelt" + DoubleToStr(Time[i], 0), OBJPROP_COLOR, C'0x01,0x01,0x01');//
      ObjectSet(PREFIX+"Graybelt" + DoubleToStr(Time[i], 0), OBJPROP_RAY, FALSE);
      ObjectSet(PREFIX+"Graybelt" + DoubleToStr(Time[i], 0), OBJPROP_WIDTH, G_width_84);
      ObjectSet(PREFIX+"Graybelt" + DoubleToStr(Time[i], 0), OBJPROP_BACK, TRUE);
      if(G_ibuf_92[i] > Ld_0 && G_ibuf_88[i] > Ld_8)
        {
         ObjectCreate(PREFIX+"duo" + DoubleToStr(Time[i], 0), OBJ_TREND, window_48, Time[i], G_ibuf_88[i], Time[i], G_ibuf_92[i]);
         ObjectSet(PREFIX+"duo" + DoubleToStr(Time[i], 0), OBJPROP_COLOR,duo_color);//C'0x50,0x01,0x01'
         ObjectSet(PREFIX+"duo" + DoubleToStr(Time[i], 0), OBJPROP_RAY, FALSE);
         ObjectSet(PREFIX+"duo" + DoubleToStr(Time[i], 0), OBJPROP_WIDTH, G_width_84);
         ObjectSet(PREFIX+"duo" + DoubleToStr(Time[i], 0), OBJPROP_BACK, TRUE);
        }
      if(G_ibuf_92[i] < Ld_0 && G_ibuf_88[i] < Ld_8)
        {
         ObjectCreate(PREFIX+"kong" + DoubleToStr(Time[i], 0), OBJ_TREND, window_48, Time[i], G_ibuf_92[i], Time[i], G_ibuf_88[i]);
         ObjectSet(PREFIX+"kong" + DoubleToStr(Time[i], 0), OBJPROP_COLOR,kong_color );//C'0x01,0x50,0x01'
         ObjectSet(PREFIX+"kong" + DoubleToStr(Time[i], 0), OBJPROP_RAY, FALSE);
         ObjectSet(PREFIX+"kong" + DoubleToStr(Time[i], 0), OBJPROP_WIDTH, G_width_84);
         ObjectSet(PREFIX+"kong" + DoubleToStr(Time[i], 0), OBJPROP_BACK, TRUE);
        }
      if(G_ibuf_92[i] < Ld_0 && G_ibuf_88[i] > Ld_8)
        {
         ObjectCreate(PREFIX+"zhendang" + DoubleToStr(Time[i], 0), OBJ_TREND, window_48, Time[i], G_ibuf_88[i], Time[i], G_ibuf_92[i]);
         ObjectSet(PREFIX+"zhendang" + DoubleToStr(Time[i], 0), OBJPROP_COLOR, zhendang_color);
         ObjectSet(PREFIX+"zhendang" + DoubleToStr(Time[i], 0), OBJPROP_RAY, FALSE);
         ObjectSet(PREFIX+"zhendang" + DoubleToStr(Time[i], 0), OBJPROP_WIDTH, G_width_84);
         ObjectSet(PREFIX+"zhendang" + DoubleToStr(Time[i], 0), OBJPROP_BACK, TRUE);
        }

      ////////////
      /*
            if((G_ibuf_88[i + 1] < Low[i + 1] && G_ibuf_88[i] > Low[i] && (G_ibuf_92[i] > Ld_0 && G_ibuf_88[i] > Ld_8)) || ((G_ibuf_92[i] < Ld_0 && G_ibuf_88[i] > Ld_8)))
              {
               ObjectCreate(PREFIX+"duosong" + DoubleToStr(Time[i], 0), OBJ_TEXT, 0, Time[i], iCustom(NULL, 0, Gs_120, 25, 25, 3, 1, i) - 3.9 * (iCustom(NULL, 0, Gs_120, 25,
                            25, 2, 1, i) - iCustom(NULL, 0, Gs_120, 25, 25, 3, 1, i)));
               ObjectSetText(PREFIX+"duosong" + DoubleToStr(Time[i], 0), ".", 16, "Arial Bold", Red);
               ObjectCreate(PREFIX+"zuoduo" + DoubleToStr(Time[i], 0), OBJ_TEXT, 0, Time[i], Low[i]);
               ObjectSetText(PREFIX+"zuoduo" + DoubleToStr(Time[i], 0), ".", 16, "Arial Bold", Red);
               Li_16 = TRUE;
              }
            if((High[i + 1] < G_ibuf_92[i + 1] && High[i] > G_ibuf_92[i] && (G_ibuf_92[i] < Ld_0 && G_ibuf_88[i] < Ld_8)) || ((G_ibuf_92[i] < Ld_0 &&
                  G_ibuf_88[i] > Ld_8)))
              {
               ObjectCreate(PREFIX+"kongsong" + DoubleToStr(Time[i], 0), OBJ_TEXT, 0, Time[i], 3.9 * (iCustom(NULL, 0, Gs_120, 25, 25, 2, 1, i) - iCustom(NULL, 0, Gs_120, 25,
                            25, 3, 1, i)) + iCustom(NULL, 0, Gs_120, 25, 25, 2, 1, i));
               ObjectSetText(PREFIX+"kongsong" + DoubleToStr(Time[i], 0), ".", 16, "Arial", Lime);
               ObjectCreate(PREFIX+"zuokong" + DoubleToStr(Time[i], 0), OBJ_TEXT, 0, Time[i], High[i]);
               ObjectSetText(PREFIX+"zuokong" + DoubleToStr(Time[i], 0), ".", 16, "Arial", Lime);
               Li_20 = TRUE;
              }


            if((G_ibuf_88[i + 1] < Low[i + 1] && G_ibuf_88[i] > Low[i] && (G_ibuf_92[i] < Ld_0 && G_ibuf_88[i] < Ld_8)) || ((!G_ibuf_92[i] < Ld_0 && G_ibuf_88[i] > Ld_8) &&
                  Li_16 == FALSE))
              {
               ObjectCreate(PREFIX+"kongping" + DoubleToStr(Time[i], 0), OBJ_TEXT, 0, Time[i], Low[i]);
               ObjectSetText(PREFIX+"kongping" + DoubleToStr(Time[i], 0), ".", 16, "Arial", Yellow);
              }
            if((High[i + 1] < G_ibuf_92[i + 1] && High[i] > G_ibuf_92[i] && (G_ibuf_92[i] > Ld_0 && G_ibuf_88[i] > Ld_8)) || ((!G_ibuf_92[i] < Ld_0 &&
                  G_ibuf_88[i] > Ld_8) && Li_20 == FALSE))
              {
               ObjectCreate(PREFIX+"duoping" + DoubleToStr(Time[i], 0), OBJ_TEXT, 0, Time[i], High[i]);
               ObjectSetText(PREFIX+"duoping" + DoubleToStr(Time[i], 0), ".", 16, "Arial", Yellow);
              }
              */
      //////////////////
     }
   if(SL_TXT)
     {
      ObjectDelete(PREFIX+"zhiying1");
      ObjectCreate(PREFIX+"zhiying1", OBJ_TEXT, 0, Time[0] + (Time[1] - Time[2]) * 2, G_ibuf_88[0]);
      ObjectSetText(PREFIX+"zhiying1", DoubleToStr(G_ibuf_88[0], 4), 8, "Times New Roman", White);
      ObjectDelete(PREFIX+"zhiying2");
      ObjectCreate(PREFIX+"zhiying2", OBJ_TEXT, 0, Time[0] + (Time[1] - Time[2]) * 2, G_ibuf_92[0]);
      ObjectSetText(PREFIX+"zhiying2", DoubleToStr(G_ibuf_92[0], 4), 8, "Times New Roman", White);
      ObjectDelete(PREFIX+"zhisong1");
      double price_56 = 3.0 * (iCustom(NULL, 0, Gs_120, 61, 61, 2, 1, 0) - iCustom(NULL, 0, Gs_120, 61, 61, 3, 1, 0)) + iCustom(NULL, 0, Gs_120, 61, 61, 2, 1, 0);
      ObjectCreate(PREFIX+"zhisong1", OBJ_TEXT, 0, Time[0] + (Time[1] - Time[2]) * 2, price_56);
      ObjectSetText(PREFIX+"zhisong1", DoubleToStr(price_56, 4), 8, "Times New Roman", Red);
      ObjectDelete(PREFIX+"zhisong2");
      double price_64 = iCustom(NULL, 0, Gs_120, 61, 61, 3, 1, 0) - 3.0 * (iCustom(NULL, 0, Gs_120, 61, 61, 2, 1, 0) - iCustom(NULL, 0, Gs_120, 61, 61, 3, 1, 0));
      ObjectCreate(PREFIX+"zhisong2", OBJ_TEXT, 0, Time[0] + (Time[1] - Time[2]) * 2, price_64);
      ObjectSetText(PREFIX+"zhisong2", DoubleToStr(G_ibuf_100[0], 4), 8, "Times New Roman", Lime);
     }
   return (0);
  }
//+------------------------------------------------------------------+
