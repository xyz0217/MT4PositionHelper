
void OCE16(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(B[15])//关键点
        {
         if(sparam == p  + "16_g")
           {
            rembool = !rembool;
            ObjectsDeleteAll(0, p  + "16_");
            menu16();
            return;
           }
        }
     }
  }

//+------------------------------------------------------------------+
//X[inx]Y[inx]B[inx]//外部变量子菜单开关与子菜单坐标
//G2 + "m"子菜单可拖动标题//G2 + "x"子菜单关闭

bool rembool = 0;
void menu16()
  {
   int inx = 16;
   string G2 = p + "16_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, G2);
      return;
     }
   double w = 6;
   double h = gh;
   int x = X[inx], y = Y[inx];
   double jj = 0.1; //间距
   double zw = w * 3 + jj * 2;
//string name;
   string ostr[12][3] =//对象名,显示txt,悬浮提示
     {
        {"index", " ", "序号"},//0
        {"symbol", "交易品种", "交易品种"},
        {"operation", "多空方向", "多空方向"},
        {"volume", "手数", "手数"},
        {"openPrice", "开仓价", "开仓价"},
        {"stopLoss", "止损价", "止损价"},
        {"takeProfit", "止盈价", "止盈价"},
        {"slippage", "滑", "滑点"},
        {"magic", "魔术号", "魔术号"},
        {"expiration", "有效期", "有效期"},//10
        {"color", "色", "颜色"},//11
        {"comment", "注释", "注释"},//9
     };
   int i;
//int ow[12] = {1, 6, 6, 4, 6, 6, 6, 3, 6, 6, 2, 18}; //宽度
   w = zw  - h; //宽度为字体的倍数
   Edit(B[inx], G2 + "m", "平仓条件", "标题可拖动", x, y, w, h); //标题不可编辑,可移动
      Edit(B[inx],  G2 + "g", "3", "显示隐藏标题", x + d(zw - h * 2), y,  h, h); 
   oft(G2 + "g", "Wingdings");
   Edit(B[inx],  G2 + "x", "r", "关闭", x + d(zw - h), y,  h, h); //
   oft(G2 + "x", "Webdings");
   y = y + d(h + jj);
   w = (zw - jj* 2)  / 3 ;
   if(rembool)
     {
      i = 1;
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      i = 2;
      x = x + d(w + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      i = 3;
      x = x + d(w + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      y = y + d(h + jj);
     }
   x = X[inx];
   i = 1;
//w = 6 ;
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   i = 2;
   x = x + d(w + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   i = 3;
   x = x + d(w + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   y = y + d(h + jj);
   x = X[inx];
   if(rembool)
     {
      i = 4;
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      i = 5;
      x = x + d(w + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      i = 6;
      x = x + d(w + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      y = y + d(h + jj);
     }
   x = X[inx];
   i = 4;
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   i = 5;
   x = x + d(w + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   i = 6;
   x = x + d(w + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
//
   y = y + d(h + jj);
   x = X[inx];
   w = (zw - jj* 3)  / 3;
   if(rembool)
     {
      i = 7;
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w / 2, h);
      i = 8;
      x = x + d(w - w / 2 + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      i = 9;
      x = x + d(w + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      i = 10;
      x = x + d(w + jj);
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w / 2, h);
      y = y + d(h + jj);
     }
   x = X[inx];
   i = 7;
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w / 2, h);
   i = 8;
   x = x + d(w - w / 2 + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   i = 9;
   x = x + d(w + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
   i = 10;
   x = x + d(w + jj);
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w / 2, h);
   y = y + d(h + jj);
   x = X[inx];
   i = 11;
   w = zw;
   if(rembool)
     {
      Edit(B[inx], G2 + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h);
      y = y + d(h + jj);
     }
   Edit(B[inx], G2 + ostr[i][0] + "edit", "", ostr[i][2], x, y, w, h);
  }
//+------------------------------------------------------------------+
