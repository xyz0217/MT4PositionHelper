//+------------------------------------------------------------------+
bool b05dq = true;
int i05dk = 0;//多和空
int i05yk = 0;//盈和亏
double d05lot2 = 0.01;//手数
double d05lot3 = 0.01;//手数
string s0526 = "100";//百分比
bool b05zoon = true;//收缩
bool b0529 = true; //百分比与手切换
string s05tip = "";
//+------------------------------------------------------------------+
void OCE05_2(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[5])
      return;
   string p2 = p  + "05_";
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//
     {
      if(sparam == p2 + "26")
        {
         s0526 = otxt(p2 + "26"); //先读取再写入
         otxt(p2 + "26", s0526);
         b0529 = true;//切换到手
         offlotclr();//改变颜色
         return;
        }
      if(sparam == p2 + "28")
        {
         if(StrToDouble(otxt(p2 + "28")) != 0)//排除0值
            d05lot2 = StrToDouble(otxt(p2 + "28")); //先读取再写入
         otxt(p2 + "28", DoubleToStr(d05lot2, 2));
         b0529 = false;//切换到手
         offlotclr();//改变颜色
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "11")//商品
        {
         b05dq = !b05dq;
         if(!b05dq)//如果是全部
            b05zoon = false;
         else
            b05zoon = true;
         menu05();
         set05tip();
         return;
        }
      if(sparam == p2 + "12")
        {
         switch(i05dk)
           {
            case  0:
               i05dk = 1;
               otxt(sparam, "多单");
               break;
            case  1:
               i05dk = -1;
               otxt(sparam, "空单");
               break;
            case  -1:
               i05dk = 0;
               otxt(sparam, "多和空");
           }
         set05tip();
         return;
        }
      if(sparam == p2 + "13")
        {
         switch(i05yk)
           {
            case  0:
               i05yk = 1;
               otxt(sparam, "盈利单");
               break;
            case  1:
               i05yk = -1;
               otxt(sparam, "亏损单");
               break;
            case  -1:
               i05yk = 0;
               otxt(sparam, "盈和亏");
           }
         set05tip();
         return;
        }
      s05tip = "";
      s05tip += (b05dq) ? Symbol() : "全部商品";
      if(i05yk == 0)
         s05tip += "";
      if(i05yk == 1)
         s05tip += "盈利的";
      if(i05yk == -1)
         s05tip += "亏损的";
      if(i05dk == 0)
         s05tip += "";
      if(i05dk == 1)
         s05tip += "多单";
      if(i05dk == -1)
         s05tip += "空单";
      s05tip += "\n";
      if(sparam == p2 + "15") //执行平仓
        {
         d05lot3 = Calot05(b05dq, i05dk, i05yk) * (StrToDouble(s0526) / 100);//计算百分比手数
         Closedkyklot05(b05dq, i05dk, i05yk, d05lot3);
         return;
        }
      if(sparam == p2 + "21")
        {
         s0526 = "50";
         otxt(p2 + "26", s0526);
         offlotclr();
         return;
        }
      if(sparam == p2 + "22")
        {
         s0526 = "33";
         otxt(p2 + "26", s0526);
         offlotclr();
         return;
        }
      if(sparam == p2 + "23")
        {
         s0526 = "25";
         otxt(p2 + "26", s0526);
         offlotclr();
         return;
        }
      if(sparam == p2 + "24") //2/3
        {
         s0526 = "67";
         otxt(p2 + "26", s0526);
         offlotclr();
         return;
        }
      if(sparam == p2 + "27") //%
        {
         b0529 = true;
         offlotclr();
         return;
        }
      if(sparam == p2 + "29") //手
        {
         otxt(p2 + "28", DoubleToStr(d05lot2, 2));
         b0529 = false;
         offlotclr();
         return;
        }
      p2 = p  + "05_" + p3s05;
      if(sparam == p2 + "31") //最早
        {
         closefirst(b05dq, i05dk, i05yk);
         return;
        }
      if(sparam == p2 + "32") //最后
        {
         closelast(b05dq, i05dk, i05yk);
         return;
        }
      if(sparam == p2 + "33") //最大盈亏
        {
         closemaxminyk(b05dq, i05dk, i05yk, true);
         return;
        }
      if(sparam == p2 + "34") //最小盈亏
        {
         closemaxminyk(b05dq, i05dk, i05yk, false);
         return;
        }
      if(sparam == p2 + "35") //价最高
        {
         closemaxmindk(b05dq, i05dk, i05yk, true);
         return;
        }
      if(sparam == p2 + "36") //价最低
        {
         closemaxmindk(b05dq, i05dk, i05yk, false);
         return;
        }
     }
  }
//+------------------------------------------------------------------+
//当前 多空 盈亏  0表示全部
void Closedkyklot05(const bool dq = true, const int dk = 0, const int yk = 0, double alot = 0.01)
  {
   Print(dq);
   if(dq && alot < 0.01)
     {
      Alert("仓位手数不正确,请检查");
      return;
     }
   double lotleiji = alot; //待平仓的手数
   double lots = 0.01;
   lotleiji = NormalizeDouble(lotleiji, 2);
   int iOrders = OrdersTotal();//订单序号是从0开始，订单总数是1开始。所以要减1
   if(iOrders <= 0)
      return;
   for(int i = iOrders - 1; i >= 0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(dq && OrderSymbol() != Symbol())
            continue;
         if(OrderType() > 1)//跳过挂单
            continue;
         if(dk != 0) //如果多空为0,则不执行跳过
           {
            if(dk == 1 && OrderType() != OP_BUY)//要求多单,但是不是多,则跳过
               continue;
            if(dk == -1 && OrderType() != OP_SELL)//要求空,但是不是空,则跳过
               continue;
           }
         if(yk != 0)//如果不按盈亏,则不执行跳过
           {
            if(yk == 1 && OrderProfit() < 0)
               continue;
            if(yk == -1 && OrderProfit() >= 0)
               continue;
           }
         if(OrderLots() < lotleiji)
           {
            lots = OrderLots();
            lotleiji = lotleiji - lots;
           }
         if(OrderLots() >= lotleiji)
           {
            lots = lotleiji;
            lotleiji = 0;
           }
         if(!OrderClose(OrderTicket(), (dq) ? lots : OrderLots(), OrderClosePrice(), G_slip))
            error("平仓失败");
        }
      else
        {
         error("订单选择错误");
         if(dq && lotleiji <= 0) //如果是当前货币 并且 平仓的总数满足
            return;
        }
     }
  }


//计算满足条件的手数
double Calot05(const bool dq = true, const int dk = 0, const int yk = 0)
  {
   double alots = 0;
   for(int pos = OrdersTotal() - 1; pos >= 0 ; pos--)
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(dq && OrderSymbol() != Symbol())
            continue;
         if(dk != 0)//如果多空为0,则不执行跳过
           {
            if(dk == 1 && OrderType() != OP_BUY)//要求多单,但是不是多,则跳过
               continue;
            if(dk == -1 && OrderType() != OP_SELL)//要求空,但是不是空,则跳过
               continue;
           }
         if(yk != 0)//如果不按盈亏,则不执行跳过
           {
            if(yk == 1 && OrderProfit() < 0)
               continue;
            if(yk == -1 && OrderProfit() >= 0)
               continue;
           }
         alots += OrderLots();
        }
     }
   return(alots);
  }
//+------------------------------------------------------------------+
void offlotclr()
  {
   if(b0529)//如果选百分比
     {
      obg(p + "05_27", c1);
      obg(p + "05_29", c0);
      obk(p + "05_26", clrRed);
      obk(p + "05_28", clrNONE);
      d05lot3 = NormalizeDouble(Calot05(b05dq, i05dk, i05yk) * (StrToDouble(s0526) / 100), 2);
      otxt(p + "05_28", DoubleToStr(d05lot3, 2));
     }
   else//如果选手
     {
      obg(p + "05_27", c0);
      obg(p + "05_29", c1);
      obk(p + "05_26", clrNONE);
      obk(p + "05_28", clrRed);
      d05lot3 = d05lot2;
     }
  }
//修改悬浮提示
void set05tip()
  {
   string p2 = p  + "05_" + p3s05;
   string s05tip1, s05tip2, s05tip3;
   s05tip1 = (b05dq) ? "平仓一单\n" : "平仓" + Symbol() + "\n";
   if(i05yk == 0)
      s05tip2 = "";
   if(i05yk == 1)
      s05tip2 = "盈利";
   if(i05yk == -1)
      s05tip2 = "亏损";
   if(i05dk == 0)
      s05tip3 = "的一个订单\n";
   if(i05dk == 1)
      s05tip3 = "的一个多单\n";
   if(i05dk == -1)
      s05tip3 = "的一个空单\n";
   otip(p2 + "31", s05tip1 + "最早建仓的\n"   + s05tip2 + s05tip3 + p2 + "31");
   otip(p2 + "32", s05tip1 + "最后建仓的\n"   + s05tip2 + s05tip3 + p2 + "32");
   otip(p2 + "33", s05tip1 + "最大" + s05tip2 +  s05tip3 + p2 + "33");
   otip(p2 + "34", s05tip1 + "最小" + s05tip2 +  s05tip3 + p2 + "34");
   if(i05yk == 0)
     {
      otip(p2 + "33", s05tip1 + "盈亏值最大\n" +  s05tip3 + p2 + "33");
      otip(p2 + "34", s05tip1 + "盈亏值最小\n" +  s05tip3 + p2 + "34");
     }
   otip(p2 + "35", s05tip1 + "最上面价格最高的\n" +  s05tip2 + s05tip3 + p2 + "35");
   otip(p2 + "36", s05tip1 + "最下面价格最低的\n" +  s05tip2 + s05tip3 + p2 + "36");
  }
//+------------------------------------------------------------------+
