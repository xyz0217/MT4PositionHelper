//
void v15列表开仓()
  {
   if(v15结构总数() < 1)
      return;
   double price = 0;
   int 接近点数 = 0;
   for(int i = 0; i < zs15; i++) //查找数组是否存在
     {
      if(OT[i][3] != "待开仓" && StringLen(OT[i][0]) > 7) //定单号与待开单
         continue;//定单号 状态 交易品种 周期 序号id
      if(OT[i][5] != "开多" && OT[i][5] != "开空")
         continue;
      if(si(OO[i][13]) <= 0)//重复次数
         continue;
      if(TimeLocal() < StrToTime(OT[i][12]))
         continue;
      if(StringLen(OT[i][0]) < 8 && OT[i][3] != "" && OT[i][4] != "" && OT[i][5] != "")//再次确认
         if(OO[i][2] != "" && OO[i][4] != "")
           {
            price = v40CalcPrice(OT[i][4], StrToTF(OO[i][2]), (int)OO[i][4], (int)OO[i][11]);
            if(穿越1分钟(OT[i][4], price))
               v15执行开仓(i);
            //if(fabs(bid - price) < 接近点数 * point)//这个以后还能用
            //   v15允许开仓(i);
           }
     }
  }
//+------------------------------------------------------------------+
void v15执行开仓(const int i)
  {
   string symbol = OT[i][4];
   int cmd = 0; //订单类型
   double lot;
   if(OT[i][6] == "")
      lot = G_lot;
   else
      lot = N2(sd(OT[i][6]));
   if(lot < 0.01)
      lot = 0.01;
   double openprice = 0;
   double sl_price = 0;
   double tp_price = 0;
   int slip = G_slip;
   double sl_int = si(OO[i][15]);
   double tp_int = si(OO[i][16]);
   string comment = OT[i][2];
   int  magic = si(OT[i][11]);
   int  diancha = 2 * (int)SymbolInfoInteger(symbol, SYMBOL_SPREAD);
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(OT[i][5] == "开多")
     {
      cmd = OP_BUY;
      openprice = ask;
      if(sl_int > diancha)
         sl_price = openprice - sl_int * point;
      if(tp_int > diancha)
         tp_price = openprice + tp_int * point;
     }
   else
      if(OT[i][5] == "开空")
        {
         cmd = OP_SELL;
         openprice = bid;
         if(sl_int > diancha)
            sl_price = openprice + sl_int * point;
         if(tp_int > diancha)
            tp_price = openprice - tp_int * point;
        }
      else
         tc("开仓类型没有选择!");
   int ticket = OrderSend(symbol, cmd, N2(lot), N(openprice, symbol), slip, N(sl_price, symbol), N(tp_price, symbol), comment, magic);
   error("列表策略开仓 ");//4202对象不存在
   if(ticket > 0)
     {
      v15开仓转平仓(ticket, i);
      OO[i][13] = is(si(OO[i][13]) - 1);
      s15edit2[13] = OO[i][13];
      otxt(p + "15_B13", s15edit2[13]);
      if(si(OO[i][13]) > 0)
        {
         OT[i][12] = TimeToString(TimeLocal() + si(OO[i][14]) * 60); //秒
         s15edit1[12] = OT[i][12];
         otxt(p + "15_A12", s15edit1[12]);
        }
     }
  }
  //没有找到则添加
void v15开仓转平仓(const int ticket, const int inx)
  {
   int i = 0;
   for(; i < zs15; i++) //查找可添加的位置
     {
      if(StringLen(OT[i][0]) < 8 && OT[i][3] != "待开仓") //订单号长度小于8
         break;//结束循环
      if(i >= zs15 - 1)
         tc("订单管理数组已满,无法添加");
     }
   if(StringLen(OT[i][0]) < 8 && OT[i][3] != "待开仓") //订单号长度小于8
      for(int j = 0; j < OrdersTotal(); j++)
        {
         if(!OrderSelect(j, SELECT_BY_POS, MODE_TRADES))
            continue;
         if(OrderTicket() == (int)ticket && OrderSelect(OrderTicket(), SELECT_BY_TICKET))
           {
            OT[i][11] = is(OrderMagicNumber()); //魔术号
            OT[i][0] = (string)OrderTicket(); //订单号
            OT[i][1] = is(i);
            OT[i][2] = OrderComment(); //注释
            OT[i][3] = "待平仓";
            OT[i][4] = OrderSymbol(); //商品名称
            OT[i][5] = outOrderType(OrderType()); //订单类型
            OT[i][6] = (string)OrderLots(); //开仓量
            OT[i][7] = TimeToString(OrderOpenTime(), TIME_DATE); //开仓时间
            OT[i][8] = ds(OrderOpenPrice()); //建仓价
            OT[i][9] = ds(OrderStopLoss()); //止损价
            OT[i][10] = ds(OrderTakeProfit()); //止盈价
            for(int j2 = 1; j2 < zs15c; j2++)//讲开仓条件复制到平仓条件
               OSL[i][j2] =  OSL[inx][j2];
            for(int j2 = 1; j2 < zs15d; j2++)
               OTP[i][j2] = OTP[inx][j2];
           }
        }
   v15清理已止损的结构();
  }
//+------------------------------------------------------------------+
