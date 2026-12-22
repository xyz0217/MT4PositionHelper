//平最早下的一单 当前 多空0 盈亏
//多空0表示全部 1表示多,-1表示空
void closefirst(const bool dq = true, const int dk = 0, const int yk = 0)
  {
//int G_slippage = 3;
   for(int pos = 0; pos < OrdersTotal(); pos++)//正序,因为是基于序号的先后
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
         string title = "确定要平仓一个最早的订单吗?";
         string txt = (dq) ? "当前" : "";
         switch(yk)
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
         switch(dk)
           {
            case  -1:
               txt += "空单\n";
               break;
            case  0:
               txt += "\n";
               break;
            case  1:
               txt += "多单\n";
           }
         txt += is(OrderTicket()) + " " + OrderSymbol() + " " + ds2(OrderLots()) + " 手";
         if(box(b06平仓确认, title, txt))
            if(OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip))
              {
               error();
               return;//平仓成功则退出,失败则继续循环
              }
            else
               error("平最早的一单");
        }
      else
         error("订单选择失败");
     }
  }
//平最近下的一单 当前 多空 盈亏
void closelast(const bool dq = true, const int dk = 0, const int yk = 0)//平最近下的一单
  {
//int slippage = 3;
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)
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
         string title =  "确定要平仓一个最近的订单吗?";
         string txt = (dq) ? "当前" : "";
         switch(yk)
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
         switch(dk)
           {
            case  -1:
               txt += "空单\n";
               break;
            case  0:
               txt += "\n";
               break;
            case  1:
               txt += "多单\n";
           }
         txt += is(OrderTicket()) + " " + OrderSymbol() + " " + ds2(OrderLots()) + " 手";
         if(box(b06平仓确认, title, txt))
            if(OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip))
              {
               error();
               return;
              }
            else
               error("平最早的一单失败");
        }
      else
         error("订单选择失败");
     }
  }
//平最大价格还是最小价格 当前 多空 盈亏 最大/最小
void closemaxmindk(const bool dq = true, const int dk = 0, const int yk = 0, const bool maxminf = true) //平最大价格的一单
  {
//int slippage = 3;
   int ti = 0;//订单号
   int op = 0;//开仓价
   int ticket[200];
   ArrayInitialize(ticket, 0);
   double openprice[200];
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)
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
         ticket[ti] = OrderTicket();
         openprice[op] = OrderOpenPrice();
         ti++;
         op++;
        }
      else
         error("订单选择失败");
     }
   int maxopen = ArrayMaximum(openprice, op, 0); //取最大值的序号
   int minopen = ArrayMinimum(openprice, op, 0);
   int maxticket = ticket[maxopen];//最大值的订单号
   int minticket = ticket[minopen];
//Print(maxticket, "=", minticket);
   if(maxminf && OrderSelect(maxticket, SELECT_BY_TICKET))
     {
      string title =  "确定要平仓一个最高价的订单吗?";
      string txt = (dq) ? "当前" : "";
      txt += (maxminf) ? "最高价的" : "最低价的";
      switch(yk)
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
      switch(dk)
        {
         case  -1:
            txt += "空单\n";
            break;
         case  0:
            txt += "\n";
            break;
         case  1:
            txt += "多单\n";
        }
      txt += is(OrderTicket()) + " " + OrderSymbol() + " " + ds2(OrderLots()) + " 手";
      if(box(b06平仓确认, title, txt))
        {
         b = OrderClose(maxticket, OrderLots(), OrderClosePrice(), G_slip);
         error("平最高价的一单");
         if(!b)
            return;
        }
     }
   if(!maxminf && OrderSelect(minticket, SELECT_BY_TICKET))
     {
      string title =  "确定要平仓一个最低价的订单吗?";
      string txt = (dq) ? "当前" : "";
      txt += (maxminf) ? "最高价的" : "最低价的";
      switch(yk)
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
      switch(dk)
        {
         case  -1:
            txt += "空单\n";
            break;
         case  0:
            txt += "\n";
            break;
         case  1:
            txt += "多单\n";
        }
      txt += is(OrderTicket()) + " " + OrderSymbol() + " " + ds2(OrderLots()) + " 手";
      if(box(b06平仓确认, title, txt))
        {
         b = OrderClose(minticket, OrderLots(), OrderClosePrice(), G_slip);
         error("平最低价的一单");
         if(!b)
            return;
        }
     }
  }
//最大盈亏还是最小盈亏 当前 多空 盈亏 最大/最小
void closemaxminyk(const bool dq = true, const int dk = 0, const int yk = 0, const bool maxminf = true) //平最大价格的一单
  {
   int slippage1 = 3;
   int ti = 0;
   int op = 0;
   int ticket[200];
   ArrayInitialize(ticket, 0);
   double openprice[200];
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)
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
         if(yk == 0)//如果不按盈亏,则全部
           {
            ticket[ti] = OrderTicket();
            openprice[op] = OrderProfit();
            ti++;
            op++;
           }
         else
            if(yk == 1 && OrderProfit() >= 0)
              {
               ticket[ti] = OrderTicket();
               openprice[op] = OrderProfit();
               ti++;
               op++;
              }
            else
               if(yk == -1 && OrderProfit() < 0)
                 {
                  ticket[ti] = OrderTicket();
                  openprice[op] = OrderProfit();
                  ti++;
                  op++;
                 }
        }
      else
         error("选择订单失败");
     }
   int maxopen = ArrayMaximum(openprice, op);//取最大值的序号
   int minopen = ArrayMinimum(openprice, op);
   int maxticket = ticket[maxopen];//最大值的订单号
   int minticket = ticket[minopen];
   if(maxminf && yk == -1) //如果是最大亏损,那么取最大盈亏为最小盈亏
      maxticket = minticket;
   if(!maxminf && yk == -1) //如果是最大亏损,那么取最大盈亏为最小盈亏
      minticket = maxticket;
   if(maxminf && OrderSelect(maxticket, SELECT_BY_TICKET))
     {
      string title =  "确定要平仓一个最大盈利的订单吗?";
      string txt = (dq) ? "当前" : "";
      txt += (maxminf) ? "最大盈利的" : "最多亏损的";
      switch(yk)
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
      switch(dk)
        {
         case  -1:
            txt += "空单\n";
            break;
         case  0:
            txt += "\n";
            break;
         case  1:
            txt += "多单\n";
        }
      txt += is(OrderTicket()) + " " + OrderSymbol() + " " + ds2(OrderLots()) + " 手";
      if(box(b06平仓确认, title, txt))
        {
         b = OrderClose(maxticket, OrderLots(), OrderClosePrice(), slippage);
         error("平最大盈利的一单");
        }
     }
   if(!maxminf && OrderSelect(minticket, SELECT_BY_TICKET) == true)
     {
      string title =  "确定要平仓一个最大盈利的订单吗?";
      string txt = (dq) ? "当前" : "";
      txt += (maxminf) ? "最大盈利的" : "最多亏损的";
      switch(yk)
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
      switch(dk)
        {
         case  -1:
            txt += "空单\n";
            break;
         case  0:
            txt += "\n";
            break;
         case  1:
            txt += "多单\n";
        }
      txt += is(OrderTicket()) + " " + OrderSymbol() + " " + ds2(OrderLots()) + " 手";
      if(box(b06平仓确认, title, txt))
        {
         b = OrderClose(minticket, OrderLots(), OrderClosePrice(), slippage1);
         error("平最多亏损一单");
        }
     }
  }
//+------------------------------------------------------------------+
