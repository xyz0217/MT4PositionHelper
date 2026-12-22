//订单管理
void menu9()
  {
   int inx = 9;
   string G2 = G + "9_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, G2);
      return;
     }
   int w = gw;
   int h = gh;
   int x = 0, y = 0;
   string ostr[12][3] =//对象名,显示txt,悬浮提示
     {
        {"index", "序号", "序号"},//0
        {"symbol", "交易品种", "交易品种"},
        {"operation", "多空方向", "多空方向"},
        {"volume", "手数", "手数"},
        {"openPrice", "开仓价", "开仓价"},
        {"stopLoss", "止损价", "止损价"},
        {"takeProfit", "止盈价", "止盈价"},
        {"slippage", "滑点", "滑点"},
        {"magic", "魔术号", "魔术号"},
        {"comment", "注释", "注释"},//9
        {"expiration ", "有效期", "有效期"},//10
        {"color ", "颜色", "颜色"},//11
     };
   int ow[12] = {1, 4, 4, 3, 3, 3, 3, 1, 3, 40, 4, 1};//宽度
//egEditOut(B[inx], G2 + "m", "单项执行", "可拖动\n" + G2 + "m", X[inx], Y[inx], d(G_zt * 7), Gheight, G_zt, true, false,  clrm); //标题不可编辑,可移动
//egEditOut(B[inx],  G2 + "x", "r", "关闭\n" + G2 + "x", X[inx] + d(G_zt * 7), Y[inx],  Gheight, Gheight, G_zt, true, false,  clrm, "Webdings"); //Wingdings
   for(int i = 0; i < 12 ; i++)
     {
      string name = G2 + IntegerToString(i);
      w = ow[i] * G_zt;//宽度为字体的倍数
      x = x + w;
      Edit(B[inx], name + ostr[i][0], ostr[i][1], ostr[i][2], x, y, w, h, G_zt, clr0);
     }
  }
//+------------------------------------------------------------------+
//int  OrderSend(
//   string   symbol,              // symbol
//   int      cmd,                 // operation
//   double   volume,              // volume
//   double   price,               // price
//   int      slippage,            // slippage
//   double   stoploss,            // stop loss
//   double   takeprofit,          // take profit
//   string   comment=NULL,        // comment
//   int      magic=0,             // magic number
//   datetime expiration=0,        // pending order expiration
//   color
