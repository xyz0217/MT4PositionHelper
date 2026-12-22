//+------------------------------------------------------------------+
bool bview1[zs15a] = {true, true, true, true,
                      true, true, true, true,
                      false,false, false, false, true, true
                     };
bool bview2[zs15b] = {false, true,
                      false, true, false,
                      false, true, false,
                      false, true, false,
                      false, false, true, true, false, false
                     };
bool bview3[zs15c] = {false, true,
                      false, true, false,
                      false, true, false,
                      false, true, false,
                      false, false
                     };
bool bview4[zs15d] = {false, true,
                      false, true, false,
                      false, true, false,
                      false, true, false,
                      false, false
                     };
string ostr1[zs15a][3] =//通用条件 对象名,显示txt,悬浮提示
  {
     {"A00", "订单号", "订单号"},
     {"A01", "id", "序号"},
     {"A02", "注释", "注释"},
     {"A03", "状态", "持仓状态"},
     {"A04", "交易品种", "交易品种"},
     {"A05", "类型", "订单类型"},
     {"A06", "手数", "手数"},
     {"A07", "类别", "长线,短线,趋势,震荡"},
     {"A08", "开仓时间", "开仓时间"},
     {"A09", "开仓价", "开仓价"},
     {"A10", "止损价", "止损价"},
     {"A11", "止盈价", "止盈价"},
     {"A12", "魔术号", "魔术号"},//11
     {"A13", "重复时间限制", "重复开仓时间限制\n下次开仓允许时间\n点击后取消限制"},//12
//{"止损距离", "止损距离", "止损距离"},//临时计算,不保存
//{"止盈距离", "止盈距离", "止盈距离"},//临时计算,不保存
  };
string ostr2[zs15b][3] =//开仓条件
  {
     {"B00", "", "订单号"},
     {"B01", "开仓注释", "开仓注释"},

     {"B02", "TF1", "开仓周期1"},
     {"B03", "条件1", "条件1"},
     {"B04", "id", "条件序号1"},

     {"B05", "TF2", "开仓周期2"},
     {"B06", "条件2", "条件2"},
     {"B07", "id", "条件序号2"},

     {"B08", "TF3", "开仓周期3"},
     {"B09", "条件3", "条件3"},
     {"B10", "id", "条件序号3"},

     {"B11", "C1", "参数1"},
     {"B12", "C2", "参数2"},//12
     {"B13", "次数", "开仓重复次数"},//8
     {"B14", "间隔", "重复开仓间隔分钟数"},//12
     {"B15", "止损点", "初始止损点数"},
     {"B16", "止盈点", "初始止盈点数"},//14
  };
string ostr3[zs15c][3] =
  {
     {"C00", "", "订单号"},
     {"C01", "止损注释", "止损注释"},

     {"C02", "TF1", "止损周期1"},
     {"C03", "条件1", "止损条件1"},
     {"C04", "id", "序号1"},

     {"C05", "TF2", "止损周期2"},
     {"C06", "条件2", "条件2"},
     {"C07", "id", "序号2"},

     {"C08", "TF3", "止损周期3"},
     {"C09", "条件3", "条件3"},
     {"C10", "id", "序号3"},

     {"C11", "C1", "止损参数1"},
     {"C12", "C2", "止损参数2"},
  };
string ostr4[zs15d][3] =
  {
     {"D00", "", "订单号"},
     {"D01", "止盈注释", "止盈注释"},

     {"D02", "TF1", "止盈周期1"},
     {"D03", "条件1", "止盈条件1"},
     {"D04", "id", "序号1"},

     {"D05", "TF2", "止盈周期2"},
     {"D06", "条件2", "条件2"},
     {"D07", "id", "序号"},

     {"D08", "TF3", "止盈周期3"},
     {"D09", "条件3", "条件3"},
     {"D10", "id", "序号3"},

     {"D11", "C1", "止盈参数1"},
     {"D12", "C2", "止盈参数2"},//12
  };
//
void menu15()
  {
   int inx = 15;
   string p2 = p + "15_";
   if(!B[inx])// || StringLen(s15edit1[3]) < 7)
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x;
   bool edit1[zs15a] = {true, true, false, true, true, true, false, true,true, true, true, true, false, true};
   bool edit2[zs15b] = {true, false,
                        true, true, true,
                        true, true, true,
                        true, true, true, false, false,
                        false, false, false, false
                       };
   bool edit3[zs15c] = {true, false,
                        true, true, true,
                        true, true, true,
                        true, true, true, false, false
                       };
   bool edit4[zs15d] = {true, false,
                        true, true, true,
                        true, true, true,
                        true, true, true, false, false
                       };
   double ow1[zs15a] = {8, 2, 7, 4.5, 8, 3, 4, 5, 7, 6, 5.5, 5.5, 4.5, 11}; //第一行宽度.
   double ow2[zs15b] = {0, 20,
                        3, 7, 2,
                        3, 7, 2,
                        3, 7, 2,
                        4, 4,
                        3, 3, 5, 5 //参数
                       }; //宽度
   double ow3[zs15c] = {0, 20,
                        3, 7, 2,
                        3, 7, 2,
                        3, 7, 2,
                        4, 4
                       }; //宽度
   double ow4[zs15d] = {0, 20,
                        3, 7, 2,
                        3, 7, 2,
                        3, 7, 2, 4, 4
                       }; //宽度
   Edit(B[inx], p2 + "x", "r", "关闭", x, y, h, h);
   x += d(h);
   w = 4.5;
   Edit(B[inx], p2 + "view", "隐藏列", "隐藏哪些项目不显示\n点击标题可切换是否隐藏", x, y, w, h);
   obg(p2 + "view", (b15view) ? c1 : c0);
   x += d(w);
   w = 34.5; //
   Edit(B[inx], p2 + "m", "15 针对订单号的策略修改", "标题可拖动", x, y, w, h); //标题不可编辑,可移动
   xm(15);
   x = X[inx];
   y += d(h);
   for(int i = 0; i < zs15a; i++)
     {
      if(bview1[i] || b15view)
        {
         Edit(B[inx], p2 + ostr1[i][0] + "txt", ostr1[i][1], its(i) + " " + ostr1[i][2], x, y, ow1[i], h);
         obg(p2 + ostr1[i][0] + "txt", (bview1[i]) ? c1 : c0);
         x += d(ow1[i]);
        }
     }
   x = X[inx];
   y += d(h);
   for(int i = 0; i < zs15a; i++)
     {
      if(bview1[i] || b15view)
        {
         Edit(B[inx], p2 + ostr1[i][0], s15edit1[i], its(i) + " " + ostr1[i][2], x, y, ow1[i], h, edit1[i]);
         x += d(ow1[i]);
        }
     }
   待开仓可编辑();
   x = X[inx];
   y += d(h);
   for(int i = 1; i < zs15b; i++)
     {
      if(bview2[i] || b15view)
        {
         Edit(B[inx], p2 + ostr2[i][0] + "txt", ostr2[i][1], its(i) + " " + ostr2[i][2], x, y, ow2[i], h);
         obg(p2 + ostr2[i][0] + "txt", (bview2[i]) ? c1 : c0);
         x += d(ow2[i]);
        }
     }
   x = X[inx];
   y += d(h);
   for(int i = 1; i < zs15b; i++)
     {
      if(bview2[i] || b15view)
        {
         Edit(B[inx], p2 + ostr2[i][0], s15edit2[i], its(i) + " " + ostr2[i][2], x, y, ow2[i], h, edit2[i]);
         x += d(ow2[i]);
        }
     }
   x = X[inx];
   y += d(h);
   for(int i = 1; i < zs15c; i++)
     {
      if(bview3[i] || b15view)
        {
         Edit(B[inx], p2 + ostr3[i][0] + "txt", ostr3[i][1], its(i) + " " + ostr3[i][2], x, y, ow3[i], h);
         obg(p2 + ostr3[i][0] + "txt", (bview3[i]) ? c1 : c0);
         x += d(ow3[i]);
        }
     }
   x = X[inx];
   y += d(h);
   for(int i = 1; i < zs15c; i++)
     {
      if(bview3[i] || b15view)
        {
         Edit(B[inx], p2 + ostr3[i][0], s15edit3[i], its(i) + " " + ostr3[i][2], x, y, ow3[i], h, edit3[i]);
         x += d(ow3[i]);
        }
     }
   x = X[inx];//止盈
   y += d(h);
   for(int i = 1; i < zs15d; i++)
     {
      if(bview4[i] || b15view)
        {
         Edit(B[inx], p2 + ostr4[i][0] + "txt", ostr4[i][1], its(i) + " " + ostr4[i][2], x, y, ow4[i], h);
         obg(p2 + ostr4[i][0] + "txt", (bview4[i]) ? c1 : c0);
         x += d(ow4[i]);
        }
     }
   x = X[inx];
   y += d(h);
   for(int i = 1; i < zs15d; i++)
     {
      if(bview4[i] || b15view)
        {
         Edit(B[inx], p2 + ostr4[i][0], s15edit4[i], its(i) + " " + ostr4[i][2], x, y, ow4[i], h, edit4[i]);
         x += d(ow4[i]);
        }
     }
//ObjectSetInteger(0, p2 + "comment", OBJPROP_ALIGN, ANCHOR_LEFT); //靠左
//ObjectSetInteger(0, p2 + "开仓注释", OBJPROP_ALIGN, ANCHOR_LEFT);
//ObjectSetInteger(0, p2 + "止损注释", OBJPROP_ALIGN, ANCHOR_LEFT);
//ObjectSetInteger(0, p2 + "止盈注释", OBJPROP_ALIGN, ANCHOR_LEFT);
  }
//输出订单类型
string outOrderType(int ordertype)
  {
   switch(ordertype)
     {
      case 0:
         return("多单");
      case 1:
         return("空单");
      case 2:
         return("截多");
      case 3:
         return("截空");
      case 4:
         return("追多");
      case 5:
         return("追空");
      case 6:
         return("出入金");//注释D开头是入金,W开头是出金
     }
   return((string)OrderType());
  }
//+------------------------------------------------------------------+
