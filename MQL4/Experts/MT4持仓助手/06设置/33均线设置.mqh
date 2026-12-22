//
bool B33[10];
//
void OnInit33()
  {
   if(!B[33])
      return;
  }
//+------------------------------------------------------------------+
void  OnTick33()
  {
  }
//+------------------------------------------------------------------+
void OCE33(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[33])
      return;
   string p2 = p + "33_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(!f(sparam, p2))
         return;
      if(sparam == p2 + "applied" + "0")
         i40PRICE = PRICE_CLOSE;
      if(sparam == p2 + "applied" + "1")
         i40PRICE = 1;
      if(sparam == p2 + "applied" + "2")
         i40PRICE = 2;
      if(sparam == p2 + "applied" + "3")
         i40PRICE = 3;
      if(sparam == p2 + "applied" + "4")
         i40PRICE = 4;
      if(sparam == p2 + "applied" + "5")
         i40PRICE = 5;
      if(sparam == p2 + "applied" + "6")
         i40PRICE = 6;
      if(sparam == p2 + "method" + "0")
         i40METHOD = 0;
      if(sparam == p2 + "method" + "1")
         i40METHOD = 1;
      if(sparam == p2 + "method" + "2")
         i40METHOD = 2;
      if(sparam == p2 + "method" + "3")
         i40METHOD = 3;
      GlobalVariableSet(p + "i40METHOD", i40METHOD);
      GlobalVariableSet(p + "i40PRICE", i40PRICE);
      if(StringFind(sparam, p2, 0) > -1) //从起始位置搜索子串.返回位置0.)
         a33改变颜色();
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam ==  p2 + "周期")
        {
         i40MA = si(otxt(sparam));
         otxt(sparam, is(i40MA));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
void a33改变颜色()
  {
   for(int i = 0; i < 4; i++)
     {
      s = p + "33_" + "method" + is(i);
      obg(s, c0);
     }
   s = p + "33_" + "method" + is(i40METHOD);
   obg(s, c1);
   for(int i = 0; i < 8; i++)
     {
      s = p + "33_" + "applied" + is(i);
      obg(s, c0);
     }
   s = p + "33_" + "applied" + is(i40PRICE);
   obg(s, c1);
  }
//系统显示33
void menu33()
  {
   int inx = 33;
   string p2 = p + "33_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 12, h = gh, x = X[inx], y = Y[inx],  x1 = x, y1, x2;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h); //Wingdings
   Edit(B[inx], p2 + "m", "均线设置", " ", x + d(h), y, w - h, h);
   xm(33);
   x = x1;
   y += d(h);
   w = 6;
   x2 = x + d(w);
   y1 = y;
   Edit(B[inx], p2 + "applied" + "0", "收盘价", "选择均线应用价格", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "applied" + "1", "开盘价", "选择均线应用价格", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "applied" + "2", "最高价", "选择均线应用价格", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "applied" + "3", "最低价", "选择均线应用价格", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "applied" + "4", "中间值", "选择均线应用价格\n中间值（高+低）/2", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "applied" + "5", "3价平均", "选择均线应用价格\n高低收3价平均\n典型价格（高+低+收盘价）/3", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "applied" + "6", "4价平均", "选择均线应用价格\n高低开收4价平均\n平均价格（高+低+收盘价格+开盘价格）/4", x, y, w, h);
   y += d(h);
   w += 6;
   Edit(B[inx], p2 + "28", "关键点均线参数", "状态栏", x, y, w, h);
   y = y1;;
   x = x2;
   w = 6;
//平滑类型
   Edit(B[inx], p2 + "method" + "0", "简单平均", "选择均线平滑方式", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "method" + "1", "指数平均", "选择均线平滑方式", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "method" + "2", "平滑平均", "选择均线平滑方式", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "method" + "3", "线性平均", "选择均线平滑方式", x, y, w, h);
   y += d(h);
   w = 3;
   Edit(B[inx], p2 + "11", "周期", "均线周期值", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "周期", is(i40MA), "均线周期值", x, y, w, h, false);
   y += d(h);
   x = x2;
   Edit(B[inx], p2 + "13", " ", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "14", "", "", x, y, w, h);
   y += d(h);
   x = x2;
   Edit(B[inx], p2 + "clr0", " ", " ", x, y, w, h);//颜色修改暂时不用
   x += d(w);
   Edit(B[inx], p2 + "clr", " ", " ", x, y, w, h);
//obg(p2 + "clr", lc[1]);
   a33改变颜色();
  }
//+------------------------------------------------------------------+
