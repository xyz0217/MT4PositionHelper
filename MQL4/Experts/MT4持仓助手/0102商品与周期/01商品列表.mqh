//主菜单按钮事件
void OCE01(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[1])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      string p2 = p  + "01_";
      if(StringFind(sparam, p2, 0) > -1) //选中商品名
        {
         if(sparam != p  + "01_m" || sparam != p  + "01_x")
           {
            string sym_tem = otxt(sparam);//获取选中的商品名
            ChartSetSymbolPeriod(0, sym_tem, 0);//改变当前图表货币
            if(sparam != p  + "01_m")//如果不是标题栏都隐藏
               B[1] = false;
            menu01();//隐藏商品菜单
            return;
           }
        }
      else
         if(sparam != p  + "m01")//点击其他退出
           {
            B[1] = false;
            menu01();//隐藏商品菜单
            return;
           }
     }
  }
//商品列表
void menu01()
  {
   int inx = 1;
   string p2 = p  + "01_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double x = X[inx], x1 = x, y = Y[inx], y1 = y;
   double  h = gh, w = h;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h);  //Wingdings
   x += d(w);
   w = 6;
   Edit(B[inx],  p2 + "m", "商品列表", "可移动\n请选择商品名", x, y,  w, h);
   xm(1);
   x = x1;
   w = 8;
   for(int i = 0; i < SymbolsTotal(true) ; i++)
     {
      if(i != 0 && fmod(i, 20) == 0)
        {
         x += d(w);
         y = y1;
        }
      if(StringFind(SymbolName(i, true), "USXUSD", 0) > -1)
         continue;
      y += d(h);
      Edit(B[inx],  p2 + SymbolName(i, true), SymbolName(i, true), SymbolName(i, true), x, y,  w, h);
     }
  }

//+------------------------------------------------------------------+
