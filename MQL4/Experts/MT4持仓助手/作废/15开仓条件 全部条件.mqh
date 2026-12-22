//+------------------------------------------------------------------+
//X[inx]Y[inx]B[inx]//外部变量子菜单开关与子菜单坐标
//G2 + "m"子菜单可拖动标题//G2 + "x"子菜单关闭
//+------------------------------------------------------------------+
bool rembool2 = 0;
//+------------------------------------------------------------------+
void OCE15(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(B[15])//关键点
        {
         if(sparam == p  + "15_g")
           {
            rembool2 = !rembool2;
            ObjectsDeleteAll(0, p  + "15_");
            menu15();
            return;
           }
        }
     }
  }
//+------------------------------------------------------------------+
#define zs15a 13 //通用条件
#define zs15b 11 //主菜单数量
#define zs15c 15 //主菜单数量
void menu15()
  {
   int inx = 15;
   string G2 = p  + "15_";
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
   bool kg[zs15a] = {true, true, true, true, true, true, true, true, true, true, true, true, true};
   bool kg2[zs15a] = {true, true, true, true, true, true, true, true, true, true, true};
   bool kg3[zs15c] = {true, true, true, true, true, true, true, true, true, true, true, false, true, true, true};
   int ow[zs15a] = {10, 1, 6, 6, 6, 4, 6, 6, 6, 3, 6, 6, 2}; //宽度
   int ow2[zs15b] = {10, 3,//注释,周期
                     3, 5, 4, //相对于 关键点
                     3, 3, 3, 3,//参数
                     5, 4
                    }; //宽度
   int ow3[zs15c] = {10, 3, 5, 4, 4,
                     3, 3, 3, 3, 4, 4, 4, 4, 4, 4
                    }; //宽度
   string ostr[zs15a][3] =//通用条件 对象名,显示txt,悬浮提示
     {
        {"comment", "注释", "注释"},//11
        {"index", "1", "序号"},
        {"ticket", "订单号", "订单号"},
        {"symbol", "交易品种", "交易品种"},
        {"operation", "多空方向", "多空方向"},
        {"volume", "手数", "手数"},
        {"openPrice", "开仓价", "开仓价"},
        {"stopLoss", "止损价", "止损价"},
        {"takeProfit", "止盈价", "止盈价"},
        {"slippage", "滑", "滑点"},
        {"magic", "魔术号", "魔术号"},
        {"expiration", "有效期", "有效期"},
        {"color", "色", "颜色"},

     };
   string ostr2[zs15b][3] =//开仓条件
     {
        {"开仓注释", "开仓注释", "开仓注释"},
        {"开仓周期", "周期", "开仓周期"},
        {"开仓相对于", "相对于", "相对于"},
        {"开仓关键价格", "关键价格", "关键价格"},
        {"开仓关键点", "关键点", "关键点"},
        {"开仓参数1", "参数1", "参数1"},
        {"开仓参数2", "参数2", "参数2"},
        {"开仓参数3", "参数3", "参数3"},
        {"开仓参数4", "参数4", "参数4"},
        {"开仓重复次数", "重复次数", "开仓周期"},
        {"开仓接近点数", "接近点数", "接近点数"},

     };
   string ostr3[zs15c][3] =//第2行 开平条件 对象名,显示txt,悬浮提示
     {
        {"平仓注释", "平仓注释", "平仓注释"},//0
        {"平仓周期", "周期", "平仓周期"},
        {"平仓相对于", "相对于", "平仓相对于"},
        {"平仓关键价格", "关键价格", "平仓关键价格"},
        {"平仓关键点", "关键点", "平仓关键点"},
        {"平仓参数1", "参数1", "平仓参数1"},
        {"平仓参数2", "参数2", "平仓参数2"},
        {"平仓参数3", "参数3", "平仓参数3"},
        {"平仓参数4", "参数4", "平仓参数4"},
        {"平仓重复次数", "重复次数", "平仓重复次数"},
        {"平仓接近点数", "接近点数", "平仓接近点数"},
        {"保本止损", "关键价格", "保本止损"},
        {"保本止损附加点数", "关键价格", "保本止损附加点数"},
        {"保本止盈开关", "保本止盈", "保本止盈开关"},
        {"保本止盈点数", "保本止盈", "保本止盈点数"},

     };
   int xi;
   w = zw  - h; //宽度为字体的倍数
   Edit(B[inx], G2 + "m", "开仓条件", "可拖动", x, y, w, h); //标题不可编辑,可移动
   Edit(B[inx],  G2 + "g", "3", "显示隐藏标题", x + d(zw - h * 2), y,  h, h);
   oft(G2 + "g", "Wingdings");
   Edit(B[inx],  G2 + "x", "r", "关闭", x + d(zw - h), y,  h, h);
   oft(G2 + "x", "Webdings");
   x = X[inx];
   y = y + d(h + jj);
   if(rembool2)
      for(int i = 0; i < zs15a; i++)
        {
         if(kg[i])
           {
            xi = i;
            Edit(B[inx], G2 + ostr[xi][0], ostr[xi][1], ostr[xi][2], x, y, ow[xi], h);
            x = x + d(ow[xi] + jj);
           }
        }
   if(rembool2)
      y = y + d(h + jj);
   x = X[inx];
   for(int i = 0; i < zs15a; i++)
     {
      if(kg[i])
        {
         xi = i;
         Edit(B[inx], G2 + ostr[xi][0] + "edit", "", ostr[xi][2], x, y, ow[xi], h);
         x = x + d(ow[xi] + jj);
        }
     }
   x = X[inx];
   y = y + d(h + jj);
      if(rembool2)
   for(int i = 0; i < zs15b; i++)
     {
      if(kg2[i])
        {
         xi = i;
         Edit(B[inx], G2 + ostr2[xi][0], ostr2[xi][1], ostr2[xi][2], x, y, ow2[xi], h);
         x = x + d(ow2[xi] + jj);
        }
     }
   x = X[inx];
      if(rembool2)
   y = y + d(h + jj);
   for(int i = 0; i < zs15b; i++)
     {
      if(kg2[i])
        {
         xi = i;
         Edit(B[inx], G2 + ostr2[xi][0] + "edit", "", ostr2[xi][2], x, y, ow2[xi], h);
         x = x + d(ow2[xi] + jj);
        }
     }
   x = X[inx];
   y = y + d(h + jj);
      if(rembool2)
   for(int i = 0; i < zs15c; i++)
     {
      if(kg3[i])
        {
         xi = i;
         Edit(B[inx], G2 + ostr3[xi][0], ostr3[xi][1], ostr3[xi][2], x, y, ow3[xi], h);
         x = x + d(ow3[xi] + jj);
        }
     }
   x = X[inx];
      if(rembool2)
   y = y + d(h + jj);
   for(int i = 0; i < zs15c; i++)
     {
      if(kg3[i])
        {
         xi = i;
         Edit(B[inx], G2 + ostr3[xi][0] + "edit", "", ostr3[xi][2], x, y, ow3[xi], h);
         x = x + d(ow3[xi] + jj);
        }
     }
  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
