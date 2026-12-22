//+------------------------------------------------------------------+
bool b13dk;//临时多空
int  i13ma = 4;//短均线周期
//+------------------------------------------------------------------+
void OnTick13()//出新报价刷新
  {
   if(!B[13])
      return;
   string p2 = p  + "13_";
   string s2;
   color a13c = c0;
   b13dk = (iClose(NULL, PERIOD_MN1, 0) >= iOpen(NULL, PERIOD_MN1, 0)) ? true : false;
   oclr(p2 + "00", (b13dk) ? clrGreen : clrRed);
   otxt(p2 + "00", (b13dk) ? "5" : "6");
   otxt(p2 + "03", (b13dk) ? "月线多" : "月线空");
   b13dk = (iClose(NULL, PERIOD_W1, 0) >= iOpen(NULL, PERIOD_W1, 0)) ? true : false;
   oclr(p2 + "02", (b13dk) ? clrGreen : clrRed);
   otxt(p2 + "02", (b13dk) ? "5" : "6");
   otxt(p2 + "03", (b13dk) ? "周线多" : "周线空");
   b13dk = (iClose(NULL, PERIOD_D1, 0) >= iOpen(NULL, PERIOD_D1, 0)) ? true : false;
   oclr(p2 + "04", (b13dk) ? clrGreen : clrRed);
   otxt(p2 + "04", (b13dk) ? "5" : "6");
   otxt(p2 + "05", (b13dk) ? "日线多" : "日线空");
   b13dk = (iClose(NULL, PERIOD_H4, 0) >= iOpen(NULL, PERIOD_H4, 0)) ? true : false;
   oclr(p2 + "06", (b13dk) ? clrGreen : clrRed);
   otxt(p2 + "06", (b13dk) ? "5" : "6");
   otxt(p2 + "07", (b13dk) ? "4小时多" : "4小时空");
   b13dk = (iClose(NULL, PERIOD_H1, 0) >= iOpen(NULL, PERIOD_H1, 0)) ? true : false;
   oclr(p2 + "08", (b13dk) ? clrGreen : clrRed);
   otxt(p2 + "09", (b13dk) ? "1小时多" : "1小时空");
   otxt(p2 + "08", (b13dk) ? "5" : "6");
   b13dk = (iClose(NULL, PERIOD_M15, 0) >= iOpen(NULL, PERIOD_M15, 0)) ? true : false;
   oclr(p2 + "080", (b13dk) ? clrGreen : clrRed);
   otxt(p2 + "090", (b13dk) ? "15分钟多" : "15分钟空");
   otxt(p2 + "080", (b13dk) ? "5" : "6");
   switch(i13dk(PERIOD_M1))
     {
      case  -1:
         s = "1分钟空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1分钟震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1分钟多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "110", a13c);
   otxt(p2 + "110", s2);
   otxt(p2 + "120", s);
   switch(i13dk(PERIOD_H1))
     {
      case  -1:
         s = "1小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "11", a13c);
   otxt(p2 + "11", s2);
   otxt(p2 + "12", s);
   switch(i13dk(PERIOD_H4))
     {
      case  -1:
         s = "4小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "4小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "4小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "13", a13c);
   otxt(p2 + "13", s2);
   otxt(p2 + "14", s);
   switch(i13dk(PERIOD_D1))
     {
      case  -1:
         s = "日线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "日线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "日线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "15", a13c);
   otxt(p2 + "15", s2);
   otxt(p2 + "16", s);
   switch(v13分型计算(PERIOD_M1))
     {
      case  -1:
         s = "1分钟空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1分钟震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1分钟多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "21", a13c);
   otxt(p2 + "21", s2);
   otxt(p2 + "22", s);
   switch(v13分型计算(PERIOD_H1))
     {
      case  -1:
         s = "1小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "23", a13c);
   otxt(p2 + "23", s2);
   otxt(p2 + "24", s);
   switch(v13分型计算(PERIOD_H4))
     {
      case  -1:
         s = "4小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "4小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "4小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   oclr(p2 + "25", a13c);
   otxt(p2 + "25", s2);
   otxt(p2 + "26", s);
  }
//+------------------------------------------------------------------+
void OCE13(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[13])
      return;
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      if(sparam == p  + "13_参数")
        {
         i13ma = (int)otxt(sparam);
         otxt(sparam, is(i13ma));
         menu13();
         return;
        }
     }
  }
//趋势方向13
void menu13()
  {
   int inx = 13;
   string p2 = p  + "13_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   string s2;
   color a13c = c0;
   double w0 = 0.5, w1 = 6.5, w2 = 6.5, wk = 51.5;
   double w = 6;
   double h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   w = wk;
   Edit(B[inx], p2 + "m", "小级别 趋势识别", "标题可拖动\n各周期趋势方向\n绿为多,红为空", x, y, w, h); //标题不可编辑,可移动
   xm(13);
   y = y + d(h);
   x = x1;
   w = w1;
   b13dk = (iClose(NULL, PERIOD_M15, 0) >= iOpen(NULL, PERIOD_M15, 0)) ? true : false;
   Edit(B[inx], p2 + "080", (b13dk) ? "5" : "6", "", x, y, h, h);
   Edit(B[inx], p2 + "090", (b13dk) ? "15分钟多" : "15分钟空", "", x + d(h), y, w, h);
   oclr(p2 + "080", (b13dk) ? clrGreen : clrRed);
   oft(p2 + "080", "Webdings");
   ofs(p2 + "080", G_zt + 3);
   x += d(w + h + w0);
   b13dk = (iClose(NULL, PERIOD_H1, 0) >= iOpen(NULL, PERIOD_H1, 0)) ? true : false;
   Edit(B[inx], p2 + "08", (b13dk) ? "5" : "6", "", x, y, h, h);
   Edit(B[inx], p2 + "09", (b13dk) ? "1小时多" : "1小时空", "", x + d(h), y, w, h);
   oclr(p2 + "08", (b13dk) ? clrGreen : clrRed);
   oft(p2 + "08", "Webdings");
   ofs(p2 + "08", G_zt + 3);
   x += d(w + h + w0);
   b13dk = (iClose(NULL, PERIOD_H4, 0) >= iOpen(NULL, PERIOD_H4, 0)) ? true : false;
   Edit(B[inx], p2 + "06", (b13dk) ? "5" : "6", "", x, y, h, h);
   Edit(B[inx], p2 + "07", (b13dk) ? "4小时多" : "4小时空", "", x + d(h), y, w, h);
   oclr(p2 + "06", (b13dk) ? clrGreen : clrRed);
   oft(p2 + "06", "Webdings");
   ofs(p2 + "06", G_zt + 3);
   x += d(w + h + w0);
   b13dk = (iClose(NULL, PERIOD_D1, 0) >= iOpen(NULL, PERIOD_D1, 0)) ? true : false;
   Edit(B[inx], p2 + "04", (b13dk) ? "5" : "6", "", x, y, h, h);
   Edit(B[inx], p2 + "05", (b13dk) ? "日线多" : "日线空", "", x + d(h), y, w, h);
   oclr(p2 + "04", (b13dk) ? clrGreen : clrRed);
   oft(p2 + "04", "Webdings");
   ofs(p2 + "04", G_zt + 3);
   x += d(w + h + w0);
   b13dk = (iClose(NULL, PERIOD_W1, 0) >= iOpen(NULL, PERIOD_W1, 0)) ? true : false;
   Edit(B[inx], p2 + "02", (b13dk) ? "5" : "6", "", x, y, h, h);
   Edit(B[inx], p2 + "03", (b13dk) ? "周线多" : "周线空", "", x + d(h), y, w, h);
   oclr(p2 + "02", (b13dk) ? clrGreen : clrRed);
   oft(p2 + "02", "Webdings");
   ofs(p2 + "02", G_zt + 3);
   x += d(w + h + w0);
   b13dk = (iClose(NULL, PERIOD_MN1, 0) >= iOpen(NULL, PERIOD_MN1, 0)) ? true : false;
   Edit(B[inx], p2 + "00", (b13dk) ? "5" : "6", "", x, y, h, h);
   Edit(B[inx], p2 + "01", (b13dk) ? "月线多" : "月线空", "", x + d(h), y, w, h);
   oclr(p2 + "00", (b13dk) ? clrGreen : clrRed);
   oft(p2 + "00", "Webdings");
   ofs(p2 + "00", G_zt + 3);
   y = y + d(h);
   x = x1;
   w = wk;
   Edit(B[inx], p2 + "参数", is(i13ma), "此参数最好不要修改\n3,4,5", x, y, h, h, false); //标题不可编辑,可移动
   x += d(h);
   Edit(B[inx], p2 + "标题2", "中级别 趋势识别", "", x, y, w, h); //标题不可编辑,可移动
   y = y + d(h);
   x = x1;
   w = w2;
   switch(i13dk(PERIOD_M1))
     {
      case  -1:
         s = "1分钟空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1分钟震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1分钟多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "110", s2, "", x, y, h, h);
   oft(p2 + "110", "Webdings");
   oclr(p2 + "110", a13c);
   ofs(p2 + "110", G_zt + 3);
   Edit(B[inx], p2 + "120", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(i13dk(PERIOD_H1))
     {
      case  -1:
         s = "1小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "11", s2, "", x, y, h, h);
   oft(p2 + "11", "Webdings");
   oclr(p2 + "11", a13c);
   ofs(p2 + "11", G_zt + 3);
   Edit(B[inx], p2 + "12", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(i13dk(PERIOD_H4))
     {
      case  -1:
         s = "4小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "4小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "4小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "13", s2, "", x, y, h, h);
   oft(p2 + "13", "Webdings");
   oclr(p2 + "13", a13c);
   ofs(p2 + "13", G_zt + 3);
   Edit(B[inx], p2 + "14", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(i13dk(PERIOD_D1))
     {
      case  -1:
         s = "日线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "日线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "日线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "15", s2, "", x, y, h, h);
   oft(p2 + "15", "Webdings");
   oclr(p2 + "15", a13c);
   ofs(p2 + "15", G_zt + 3);
   Edit(B[inx], p2 + "16", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(i13dk(PERIOD_W1))
     {
      case  -1:
         s = "周线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "周线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "周线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "17", s2, "", x, y, h, h);
   oft(p2 + "17", "Webdings");
   oclr(p2 + "17", a13c);
   ofs(p2 + "17", G_zt + 3);
   Edit(B[inx], p2 + "18", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(i13dk(PERIOD_MN1))
     {
      case  -1:
         s = "月线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "月线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "月线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "19", s2, "", x, y, h, h);
   oft(p2 + "19", "Webdings");
   oclr(p2 + "19", a13c);
   ofs(p2 + "19", G_zt + 3);
   Edit(B[inx], p2 + "20", s, s, x + d(h), y, w, h);
   x = x1;
   y += d(h);
   w = wk + 2;
   Edit(B[inx], p2 + "标题3", "大级别 趋势识别", "", x, y, w, h); //标题不可编辑,可移动
   y += d(h);
   switch(v13分型计算(PERIOD_M1))
     {
      case  -1:
         s = "1分钟空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1分钟震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1分钟多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   w = w2;
   Edit(B[inx], p2 + "21", s2, "", x, y, h, h);
   oft(p2 + "21", "Webdings");
   oclr(p2 + "21", a13c);
   ofs(p2 + "21", G_zt + 3);
   Edit(B[inx], p2 + "22", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(v13分型计算(PERIOD_H1))
     {
      case  -1:
         s = "1小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "1小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "1小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "23", s2, "", x, y, h, h);
   oft(p2 + "23", "Webdings");
   oclr(p2 + "23", a13c);
   ofs(p2 + "23", G_zt + 3);
   Edit(B[inx], p2 + "24", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(v13分型计算(PERIOD_H4))
     {
      case  -1:
         s = "4小时空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "4小时震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "4小时多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "25", s2, "", x, y, h, h);
   oft(p2 + "25", "Webdings");
   oclr(p2 + "25", a13c);
   ofs(p2 + "25", G_zt + 3);
   Edit(B[inx], p2 + "26", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(v13分型计算(PERIOD_D1))
     {
      case  -1:
         s = "日线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "日线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "日线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "27", s2, "", x, y, h, h);
   oft(p2 + "27", "Webdings");
   oclr(p2 + "27", a13c);
   ofs(p2 + "27", G_zt + 3);
   Edit(B[inx], p2 + "28", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(v13分型计算(PERIOD_W1))
     {
      case  -1:
         s = "周线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "周线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "周线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "29", s2, "", x, y, h, h);
   oft(p2 + "29", "Webdings");
   oclr(p2 + "29", a13c);
   ofs(p2 + "29", G_zt + 3);
   Edit(B[inx], p2 + "30", s, s, x + d(h), y, w, h);
   x += d(w + h + w0);
   switch(v13分型计算(PERIOD_MN1))
     {
      case  -1:
         s = "月线空";
         s2 = "6";
         a13c = clrRed;
         break;
      case  0:
         s = "月线震荡";
         s2 = "`";
         a13c = clrBlack;
         break;
      case  1:
         s = "月线多";
         s2 = "5";
         a13c = clrGreen;
         break;
     }
   Edit(B[inx], p2 + "31", s2, "", x, y, h, h);
   oft(p2 + "31", "Webdings");
   oclr(p2 + "31", a13c);
   ofs(p2 + "31", G_zt + 3);
   Edit(B[inx], p2 + "32", s, s, x + d(h), y, w, h);
  }
//+------------------------------------------------------------------+
//如果启用依分型的做震荡,那么依分型的惯性距开仓和平仓
int i13dk(const ENUM_TIMEFRAMES period = PERIOD_CURRENT)
  {
   double d13h = iHigh(NULL, period, 0); //K高价
   double d13l = iLow(NULL, period, 0); //k低价
   double d13hma = iMA(NULL, period, i13ma, 0, MODE_LWMA, PRICE_HIGH, 0);
   double d13lma = iMA(NULL, period, i13ma, 0, MODE_LWMA, PRICE_LOW, 0);
   if(d13lma < d13l && d13lma < d13h && d13hma < d13h)
      return(1);
   if(d13hma > d13l && d13hma > d13h &&  d13lma > d13l)
      return(-1);
   return(0);
  }
//+------------------------------------------------------------------+
//返回第一个分型价格
double d13getf(const int ne = 0, const ENUM_TIMEFRAMES tf_tem = PERIOD_CURRENT, const string symbol_tmp = NULL)
  {
   double zzUP, ZZDOWN; //价格
   for(int i = 0, j = 0 ; i < iBars(symbol_tmp, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      ZZDOWN = iFractals(symbol_tmp, tf_tem, MODE_LOWER, i);
      zzUP = iFractals(symbol_tmp, tf_tem, MODE_UPPER, i);
      if(zzUP != 0 || ZZDOWN != 0)
        {
         j ++;
         if(j > ne)
           {
            if(zzUP  != 0)
               return(zzUP);
            if(ZZDOWN  != 0)
               return(ZZDOWN);
           }
        }
     }
   Print("分型没有找到");
   return(-1);
  }
//+------------------------------------------------------------------+
int v13分型计算(const ENUM_TIMEFRAMES period = PERIOD_CURRENT)
  {
   double 分型0 = d13getf(0, period);
   double 分型1 = d13getf(1, period);
   double max = fmax(分型0, 分型1);
   double min = fmin(分型0, 分型1);
   if(Bid > max && Bid > min)
      return(1);
   if(Bid < max && Bid < min)
      return(-1);
   if(Bid < max && Bid > min)
      return(0);
   return(0);
  }

//+------------------------------------------------------------------+
