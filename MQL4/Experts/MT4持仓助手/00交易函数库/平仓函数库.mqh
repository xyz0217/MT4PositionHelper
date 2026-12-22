//一键全清仓
void qingchang()
  {
   if(OrdersTotal() == 0)
      return;
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderType() <= OP_SELL)
            b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
         if(OrderType() > OP_SELL)
            b = OrderDelete(OrderTicket());
         error("全部清仓");
        }
     }
  }


//1一键全平仓
void key_Close(const bool dq = true)
  {
   bool closeok = false;
   if(OrdersTotal() == 0)
     {
      tc("没有订单!");
      return;
     }//注意程序化平仓不能用弹窗确认
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(dq && OrderSymbol() != Symbol())
            continue;//只处理当前图表对应货币
         if(OrderType() > OP_SELL)
            continue;//只处理当前图表对应货币
         b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
         error("全部平仓");
        }
     }
  }
//批量平仓
void Closedkyk(const bool dq = true, const int i_dk = 0, const int i_yk = 0)
  {
   if(OrdersTotal() == 0)
     {
      tc("没有订单!");
      return;
     }
   string title = "确定要全部平仓吗?";
   string txt = "平仓全部" + ((dq) ? Symbol() : "") + "订单.";
   switch(i_yk)
     {
      case  -1:
         txt += "亏损的";
         break;
      case  0:
         txt += "";
         break;
      case  1:
         txt += "盈利的";
     }
   switch(i_dk)
     {
      case  -1:
         txt += "空单";
         break;
      case  0:
         txt += "订单";
         break;
      case  1:
         txt += "多单";
     }
   if(box(b06平仓确认, title, txt))
      for(int i = OrdersTotal() - 1; i >= 0; i--)
        {
         if(!OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
            continue;
         if(OrderType() > OP_SELL)//跳过挂单
            continue;
         if(dq && OrderSymbol() != Symbol())
            continue;
         if(i_dk != 0)//如果多空为0,则不执行跳过
           {
            if(i_dk == 1 && OrderType() != OP_BUY)//要求多单,但是不是多,则跳过
               continue;
            if(i_dk == -1 && OrderType() != OP_SELL)//要求空,但是不是空,则跳过
               continue;
           }
         if(i_yk != 0)//如果不按盈亏,则不执行跳过
           {
            if(i_yk == 1 && OrderProfit() < 0)
               continue;
            if(i_yk == -1 && OrderProfit() >= 0)
               continue;
           }
         b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
         error("平仓");
        }
  }
//closeN(OP_BUY, 1/2);//平多单总数的N分之一
void closeN(const int op_typef, const double N1)//N1为小数 0.1为10%
  {
//G_slip = 3;外部变量
   if(OrdersTotal() <= 0 || N1 <= 0)
     {
      tc("没有定单,或者参数为0分一");
      return;
     }
   string title = "确定要平仓N分之一吗?";
   string txt = Symbol() + " ";
   switch(op_typef)
     {
      case  0:
         txt += "多单 N分之一";
         break;
      case  1:
         txt += "空单 N分之一";
         break;
      default:
         txt += "某挂单 N分之一";
         break;
     }
   if(!box(b06平仓确认, title, txt))
      return;
   double lotleiji = Calot(op_typef) * N1; //外部函数 订单总数
   lotleiji = NormalizeDouble(lotleiji, 2);
   double lots = 0.01;
   for(int pos =  OrdersTotal() - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(!OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
         continue;//下一个
      if(OrderSymbol() != Symbol())//如果是杂合,会比较乱.
         continue;//下一个
      if(OrderType() == op_typef)
        {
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
         if(!OrderClose(OrderTicket(), lots, OrderClosePrice(), G_slip))
            error("平仓N/1时");
         else
           {
            error("平仓N/1时");
            if(lotleiji <= 0) //如果平仓的总数满足
               return;
           }
        }
     }
  }
//计算多空手数
double Calot(const int op_typef)
  {
   double buys = 0, sells = 0;
   for(int pos = OrdersTotal() - 1; pos >= 0 ; pos--)
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderSymbol() != Symbol())
            continue;
         if(OrderType() == OP_BUY)
            buys += OrderLots();
         if(OrderType() == OP_SELL)
            sells += OrderLots();
        }
     }
   if(op_typef == OP_BUY)
      return(buys);
   else
      if(op_typef == OP_SELL)
         return(sells);
   return(0);
  }
//短线平仓操作 不带确认
void Closedk(const bool dq = true, const int i_dk = 0, const int i_yk = 0, const string txt = "平仓")
  {
   if(OrdersTotal() == 0)
     {
      tc("没有订单!");
      return;
     }
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      if(!OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
         continue;
      if(OrderType() > OP_SELL)//跳过挂单
         continue;
      if(dq && OrderSymbol() != Symbol())
         continue;
      if(i_dk != 0)//如果多空为0,则不执行跳过
        {
         if(i_dk == 1 && OrderType() != OP_BUY)//要求多单,但是不是多,则跳过
            continue;
         if(i_dk == -1 && OrderType() != OP_SELL)//要求空,但是不是空,则跳过
            continue;
        }
      if(i_yk != 0)//如果不按盈亏,则不执行跳过
        {
         if(i_yk == 1 && OrderProfit() < 0)
            continue;
         if(i_yk == -1 && OrderProfit() >= 0)
            continue;
        }
      b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
      error(txt);
     }
  }
//23关键列表平仓
void v23close(const int i, const string err = "关键列表平仓")
  {
   bool closeok = false;
   if(OrdersTotal() == 0)
     {
      tc("没有订单!");
      return;
     }//注意程序化平仓不能用弹窗确认
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         订单排除jg(i);
         b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
         error(err);
        }
     }
  }
//39 商品名合计平仓
void v39symclose(const string symbol = "", const string errinfo = "商品名合计平仓")
  {
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)//平仓必须用倒序
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderType() > OP_SELL)
            continue;
         if(OrderSymbol() == symbol)
           {
            b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
            error(errinfo);
           }
        }
     }
  }
//+------------------------------------------------------------------+
