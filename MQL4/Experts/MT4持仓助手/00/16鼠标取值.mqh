//
bool b16点切换 = true;
int b16鼠标平均周期 = 20;
bool b16mousegetvstart;
string s16[15];
int ibar = -1;
//待增加内容,zz与分型中间取值
//加减计算器 小数点换算
void OCE16(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[16])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p + "16_s")
         b16mousegetvstart = true;
      if(sparam == p + "16_atr1b")
        {
         b16点切换 = !b16点切换;
         obg(sparam, (b16点切换) ? c0 : c1);
         otxt(sparam, (b16点切换) ? "小数" : "整数");
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//
     {
      if(sparam == p + "16_atr4n")
        {
         b16鼠标平均周期 = StrToInteger(otxt(sparam));
         otxt(sparam, IntegerToString(b16鼠标平均周期));
         return;
        }
      if(sparam == p + "16_js02" || sparam == p + "16_js04")
        {
         s16[11] = otxt(p + "16_js02");
         s16[12] = otxt(p + "16_js04");
         double var = StrToDouble(s16[11]) + StrToDouble(s16[12]);
         s16[13] = DoubleToString(var, Digits());
         s16[14] = DoubleToString(var / 2, Digits());
         otxt(p + "16_js06", s16[13]);
         otxt(p + "16_js07", s16[14]);
         return;
        }
     }
   if(id == CHARTEVENT_MOUSE_MOVE)//移动事件
     {
      if(sparam == "16")
         b16mousegetvstart = true;
      if(sparam == "1")
        {
         b16mousegetvstart = false;
         bars = (int)ChartGetInteger(0, CHART_VISIBLE_BARS);
         if(ibar > 0)
           {
            GetZZsut(ZZ, 30);
            int i = 0;
            for(i = 0; i < 30 - 1; i++)
              {
               if(ibar > ZZ[i].i && ZZ[i + 1].i > ibar)
                 {
                  s = DoubleToString(ZZ[i].p - ZZ[i + 1].p, Digits);
                  otxt(p + "16_zz01", s);
                  s16[9] = s;
                  break;
                 }
              }
            if(i >= 28)
              {
               otxt(p + "16_zz01", "超过30个");
               s16[9] = "超过30个";
              }
            i = 0;
            GetFFsut(FF, 50);
            for(i = 0; i < 50 - 1; i++)
              {
               if(ibar > FF[i].i && FF[i + 1].i > ibar)
                 {
                  s = DoubleToString(FF[i].p - FF[i + 1].p, Digits);
                  otxt(p + "16_ff01", s);
                  s16[10] = s;
                  return;
                 }
              }
            if(i >= 50 - 2)
              {
               otxt(p + "16_ff01", is(i) +  "超过50个");
               s16[10] = is(i) + "超过50个";
              }
           }
        }
      if(b16mousegetvstart)
        {
         obg(p + "16_s", c1);
         int      mx     = (int)lparam;
         int      my     = (int)dparam;
         datetime dt    = 0;
         double   price = 0;
         int window = 0;
         if(ChartXYToTimePrice(0, mx, my, window, dt, price))
           {
            string p2 = p + "16_";
            string txt;
            int bar_index = iBarShift(NULL, 0, dt, false);
            ibar = bar_index;
            MqlDateTime time1, time2;//计算时差示例
            TimeToStruct(TimeCurrent(), time1);//当前服务器时间
            TimeToStruct(TimeLocal(), time2);  //当前本地时间
            if(fabs(time2.min -  time1.min) <= 1) //1分钟误差
              {
               txt =  TimeToStr(iTime(NULL, 0, bar_index) + (TimeLocal() - TimeCurrent())) ;  //自动计算时间差 本地电脑时间-MT4服务器当前时间
               s16[1] = txt;
               otxt(p2 + "time2", txt);
              }
            else
               otxt(p2 + "time2", "");
            txt = TimeToStr(iTime(NULL, 0, bar_index));
            s16[0] = txt;
            otxt(p2 + "time1", txt);
            txt = DoubleToString(iOpen(NULL, 0, bar_index), Digits);
            s16[2] = txt;
            otxt(p2 + "open", txt);
            txt = DoubleToString(iHigh(NULL, 0, bar_index), Digits);
            s16[3] = txt;
            otxt(p2 + "high", txt);
            txt = DoubleToString(iLow(NULL, 0, bar_index), Digits);
            s16[4] = txt;
            otxt(p2 + "low", txt);
            txt = DoubleToString(iClose(NULL, 0, bar_index), Digits);
            s16[5] = txt;
            otxt(p2 + "close", txt);
            if(b16点切换)
               txt = DoubleToString(iClose(NULL, 0, bar_index) - iOpen(NULL, 0, bar_index), Digits);
            else
               txt = DoubleToStr((iClose(NULL, 0, bar_index) - iOpen(NULL, 0, bar_index)) / Point(), 0);
            s16[6] = txt;
            otxt(p + "16_atr1", txt);
            if(b16点切换)
               txt = DoubleToString(iHigh(NULL, 0, bar_index) - iLow(NULL, 0, bar_index), Digits);
            else
               txt = DoubleToString((iHigh(NULL, 0, bar_index) - iLow(NULL, 0, bar_index)) / Point(), 0);
            s16[7] = txt;
            otxt(p + "16_atr3", txt);
            if(b16点切换)
               txt = DoubleToStr(iATR(NULL, 0, b16鼠标平均周期, bar_index), Digits);
            else
               txt = DoubleToStr((iATR(NULL, 0, b16鼠标平均周期, bar_index)) / Point(), 0);
            s16[8] = txt;
            otxt(p + "16_atr5", txt);
           }
        }
      else
         obg(p + "16_s", c0);
     }
  }
//
void menu16()
  {
   int inx = 16;
   string p2 = p + "16_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double  x = X[inx], y = Y[inx], x1 = x, y1 = y, h = gh,  w = h, w2 = 7;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(h);
   w = 3;
   Edit(B[inx], p2  + "atr1b", (b16点切换) ? "小数" : "整数", "小数点与整数切换",  x, y, w, h);
   x += d(w);
   Edit(B[inx],  p2 + "s", "8", "点击此按钮后开始鼠标取值\n任意位置单击左键后停止取值", x, y,  h, h); //Wingdings
   oft(p2 + "s", "Wingdings");
   x += d(h);
   w = 17;
   Edit(B[inx], p2  + "m", "16 鼠标取值与计算器", "在屏幕中间多次按鼠标滚轮中键开始取值\n取历史K线中的价格和北京时间\n用于复制粘贴手工设置相应止损止盈",  x, y, w, h);
   xm(16);
   y += d(h);
   x = x1;
   w = 12;
   Edit(B[inx], p2  + "time1", s16[0], "鼠标对应K线的服务器时间",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2  + "time2", s16[1], "鼠标对应K线的北京时间\n可用于对照北京时间对应历史K线的表现\n比如大阴大阳或拐点\n或财经日历的表现",  x, y, w, h);
   y += d(h);
   x = x1;
   w = 5.5;
   Edit(B[inx], p2  + "high0", "最高价H", "最高价",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "high", s16[3], "最高价 用于复制后设置止盈止损",  x, y, w, h, false);
   x += d(w);
   w = 5.5;
   Edit(B[inx], p2  + "low0", "最低价L", "最低价",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "low", s16[4], "最低价 用于复制后设置止盈止损",  x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 5.5;
   Edit(B[inx], p2  + "open0", "开盘价O", "开盘价",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "open", s16[2], "开盘价 用于复制后设置止盈止损",  x, y, w, h, false);
   x += d(w);
   w = 5.5;
   Edit(B[inx], p2  + "close0", "收盘价C", "收盘价",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "close", s16[5], "收盘价 用于复制后设置止盈止损",  x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 5.5;
   Edit(B[inx], p2  + "atr0", "涨跌幅", "涨跌幅",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "atr1", s16[6], "涨跌幅",  x, y, w, h, false);
   x += d(w);
   w = 5.5;
   Edit(B[inx], p2  + "atr2", "振幅", "振幅",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "atr3", s16[7], "振幅",  x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 3;
   Edit(B[inx], p2  + "atr4n", is(b16鼠标平均周期), "N根K线平均数",  x, y, w, h, false);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "atr4", "平均振幅", "鼠标选定的位置\n前N根K线平均振幅",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "atr5", s16[8], "鼠标选定的位置\n前N根K线平均振幅",  x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 5;
   Edit(B[inx], p2  + "zz00", "ZZ幅度", "ZZ幅度",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "zz01", s16[9], "ZZ幅度",  x, y, w, h, false);
   x += d(w);
   w = 5;
   Edit(B[inx], p2  + "ff00", "FF幅度", "FF幅度",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "ff01", s16[10], "FF幅度",  x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 4;
   Edit(B[inx], p2  + "js01", "计算", "计算\n相减可用负数表示",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "js02", s16[11], "相减可用负数表示",  x, y, w, h, false);
   x += d(w);
   w = 1;
   Edit(B[inx], p2  + "js03", "+", "相减可用负数表示",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "js04", s16[12], "相减可用负数表示",  x, y, w, h, false);
   x += d(w);
   w = 1;
   Edit(B[inx], p2  + "js05", "=", "相减可用负数表示",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2  + "js06", s16[13], "相加的结果",  x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2  + "平均中值", "平均中值", "相加的并处以2",  x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx],  p2  + "js07", s16[14], "平均中值,相加的并除以2",  x, y, w, h, false);
  }
//
