//+------------------------------------------------------------------+
void OnTick34()
  {
   if(b34移动止损)
      v15结构中订单移动止损();
  }
//
void OnTick17()
  {
   if(b17允许开仓)
      v15列表开仓();
   if(b17允许止损)
      v15判断结构中订单是否止损();
   if(b17允许止盈)
      v15判断结构中订单是否止盈();
  }
//
void v15结构中订单移动止损()
  {
   if(v15结构总数() < 1)//以后再增加前置判断,减少循环次数
      return;
   int 接近点数 = 0;
   for(int i = 0; i < zs15; i++) //查找数组是否存在
     {
      if(StringLen(OT[i][0]) < 7 || OSL[i][2] == "" || OSL[i][4] == "")//订单号 周期 id
         continue;//货币名,周期,id,参数1
      double sl_price = v40CalcPrice(OT[i][4], StrToTF(OSL[i][2]), (int)OSL[i][4], (int)OSL[i][11]);
      movestop15(sl_price, (int)OT[i][0]);//止损价,订单号
     }
  }
//平仓判断
void v15判断结构中订单是否止损()
  {
   if(v15结构总数() < 1)
      return;
   double sl_price = 0, min = 0, max = 0;
   for(int i = 0; i < zs15; i++) //查找数组是否存在
     {
      if(StringLen(OT[i][0]) < 7 || OT[i][4] == "" || OSL[i][2] == "" || OSL[i][4] == "") //订单号,货币名,周期,id
         continue;
      int ticket = (int)OT[i][0];
      sl_price = v40CalcPrice(OT[i][4], StrToTF(OSL[i][2]), (int)OSL[i][4], (int)OSL[i][11]);
      //准备平仓
      for(int pos = OrdersTotal() - 1; pos >= 0 ; pos--)
        {
         if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderType() > 1)//跳过挂单
               continue;
            if(ticket != OrderTicket())//检查订单号
               continue;
            max = fmax(OrderOpenPrice(), OrderClosePrice());
            min = fmin(OrderOpenPrice(), OrderClosePrice());
            if(max > sl_price && min < sl_price)//价格穿越关键点
              {
               b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
               error("止损平仓订单号 ");
              }
           }
        }
      v15清理已止损的结构();//失败没有找到订单号
     }
  }
//平仓判断
void v15判断结构中订单是否止盈()
  {
   if(v15结构总数() < 1)
      return;
   double sl_price = 0, min = 0, max = 0;
   for(int i = 0; i < zs15; i++) //查找数组是否存在
     {
      if(StringLen(OT[i][0]) < 7 || OT[i][4] == "" || OTP[i][2] == "" || OTP[i][4] == "") //订单号,货币名,周期,id
         continue;
      int ticket = (int)OT[i][0];
      sl_price = v40CalcPrice(OT[i][4], StrToTF(OTP[i][2]), (int)OTP[i][4], (int)OTP[i][11]);
      //准备平仓
      for(int pos = OrdersTotal() - 1; pos >= 0 ; pos--)
        {
         if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderType() > 1)//跳过挂单
               continue;
            if(ticket != OrderTicket())//检查订单号
               continue;
            max = fmax(OrderOpenPrice(), OrderClosePrice());
            min = fmin(OrderOpenPrice(), OrderClosePrice());
            if(max > sl_price && min < sl_price)//价格穿越关键点
              {
               b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
               error("止盈平仓订单号 ");
              }
           }
        }
      v15清理已止损的结构();//失败没有找到订单号
     }
  }
//+------------------------------------------------------------------+
