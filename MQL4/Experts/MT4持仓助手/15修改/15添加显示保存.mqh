//点击订单号后判断结构中是否存在这个订单号
void v15读取或添加(string ticket)
  {
   int i = 0; //定义到循环外,后续才能用
   bool b14存在 = false;
   for(i = 0; i < zs15; i++) //查找数组是否存在
     {
      if(OT[i][0] == ticket)
        {
         b14存在 = true;
         i15i = i;
         break;//结束循环
        }
     }
   if(b14存在)//如果存在则显示获取数据
      v15显示(i);
   else
      v15添加(ticket);
  }
//没有找到则添加
void v15添加(const string ticket)
  {
   int i = 0;
   for(; i < zs15; i++) //查找可添加的位置
     {
      if(StringLen(OT[i][0]) < 8 && OT[i][3] != "待开仓") //订单号长度小于8
        {
         i15i = i;
         新添加订单号到结构(ticket, i);
         OT[i][3] = "待平仓";//主要添加其他内容
         break;//结束循环
        }
      if(i >= zs15 - 1)
         Alert("订单管理数组已满,无法添加");
     }
   v15显示(i);
  }
//+------------------------------------------------------------------+
void 新添加订单号到结构(string ticket, int i)
  {
   for(int j = 0; j < OrdersTotal(); j++)
     {
      if(OrderSelect(j, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderTicket() == (int)ticket && OrderSelect(OrderTicket(), SELECT_BY_TICKET))
           {
            OT[i][0] = (string)OrderTicket(); //订单号
            OT[i][1] = is(i);
            OT[i][2] = OrderComment(); //注释
            OT[i][4] = OrderSymbol(); //商品名称
            OT[i][5] = outOrderType(OrderType()); //订单类型
            OT[i][6] = (string)OrderLots(); //开仓量
            //7类别
            OT[i][8] = TimeToString(OrderOpenTime(), TIME_DATE); //开仓时间
            OT[i][9] = ds(OrderOpenPrice()); //建仓价
            OT[i][10] = ds(OrderStopLoss()); //止损价
            OT[i][11] = ds(OrderTakeProfit()); //止盈价
            OT[i][12] = is(OrderMagicNumber()); //魔术号
           }
        }
     }
   v15清理已止损的结构();
  }
//读取或添加
//选中列表17进行修改时
//读取并显示选取的内容
void v15显示(const int i)
  {
   i15i = i;
   s15edit1[0] = OT[i][0]; //tickct
   s15edit1[1] = is(i); //序号id
   for(int j = 2; j < zs15a; j++)//通用
      s15edit1[j] = OT[i][j];
   for(int j = 1; j < zs15b; j++)//开仓
      s15edit2[j] = OO[i][j];
   for(int j = 1; j < zs15c; j++)//止损
      s15edit3[j] = OSL[i][j];
   for(int j = 1; j < zs15d; j++)//止盈
      s15edit4[j] = OTP[i][j];
   B[15] = true;
   menu15();//显示
  }
//保存到结构中根据订单号与序号i
//编辑后执行,或者修改选项后执行
void v15保存()
  {
   if(s15edit1[1] == "")
     {
      tc("没有选定id，不能编辑");
      return;
     }
   int i = i15i; //选中的id
   OTP[i][0] = OSL[i][0] = OO[i][0] =  OT[i][0] = s15edit1[0];//tickct
   OT[i][1] = s15edit1[1];//id无用
   for(int j = 2; j < zs15a; j++)
      OT[i][j] = s15edit1[j];
   for(int j = 1; j < zs15b; j++)
      OO[i][j] = s15edit2[j];
   for(int j = 1; j < zs15c; j++)
      OSL[i][j] = s15edit3[j];
   for(int j = 1; j < zs15d; j++)
      OTP[i][j] = s15edit4[j];
  }
//+------------------------------------------------------------------+
