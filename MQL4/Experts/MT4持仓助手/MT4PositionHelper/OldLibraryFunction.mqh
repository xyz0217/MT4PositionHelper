//+------------------------------------------------------------------+
//|                                           OldLibraryFunction.mqh |
//|                                                          xyz0217 |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "xyz0217"
#property link      "https://www.mql5.com"
#property strict
//此文件下的函数 需要依附于主EA使用 可能无法编译 成功
int Find_rsioma()//寻找一个指标 划的线  !!!-MT4 X-XARDg-RSIOMA.mq4 返回0 指标未加载 返回1000以上 上升趋势 零头是距离当前多少根K线 返回2000以上 下跌趋势
  {
   for(int i=ObjectsTotal(); i>=0; i--)
     {
      string name = ObjectName(i);
      if(StringSubstr(name, 0, 12)=="rsioma lines")
        {
         if(ObjectGetInteger(0, name, OBJPROP_COLOR, 0)==1464854)
            return(iBarShift(NULL,0,ObjectGetInteger(0,name,OBJPROP_TIME,0),true)+1000);
         if(ObjectGetInteger(0, name, OBJPROP_COLOR, 0)==100)
            return(iBarShift(NULL,0,ObjectGetInteger(0,name,OBJPROP_TIME,0),true)+2000);
        }
     }
   return(0);
  }
//+------------------------------------------------------------------+
datetime zuizaodingdanTime(int Type=0) // vvv 获取 最早下的一个 订单的 开仓时间  Type 0buy 1sell 2全部
  {
   for(int cnt=0; cnt<OrdersTotal(); cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(Type==0 && OrderType()==OP_BUY && OrderSymbol()==Symbol())
            return(OrderOpenTime());
         if(Type==1 && OrderType()==OP_SELL && OrderSymbol()==Symbol())
            return(OrderOpenTime());
         if(Type==2  && OrderSymbol()==Symbol())
           {
            if(OrderType()==OP_SELL || OrderType()==OP_BUY)
               return(OrderOpenTime());
           }
        }
     }
   return(0);
  }
//+------------------------------------------------------------------+
void Monitor_SL_line(double price,int type)//监控 订单的止损线 如果有止损线超过了 参数 移动这个止损线到参数 以内的不管  type  0 buy 1 Sell vvv
  {
   for(int cnt = 0; cnt < OrdersTotal(); cnt++) //
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES) == true)
        {
         if(OrderSymbol() == Symbol()) //
           {
            double SLp = OrderStopLoss();
            if(OrderType() == OP_BUY && type==0)
              {
               if(SLp<price && price<Bid)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), price, OrderTakeProfit(), 0, CLR_NONE);
              }
            if(OrderType() == OP_SELL&& type==1)
              {
               if(SLp != 0 && SLp>price && price>Ask)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), price, OrderTakeProfit(), 0, CLR_NONE);
               if(SLp == 0 && price>Ask)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), price, OrderTakeProfit(), 0, CLR_NONE);
              }
           }
        }
     }

  }
///////////////////////////////////
void Monitor_SL_line1(double price,int type,int pianyi=0)//监控 订单的止损线  移动订单止损线到参数 可以修改距离参数的偏移量 默认0   type  0 buy 1 Sell vvv
  {
   for(int cnt = 0; cnt < OrdersTotal(); cnt++) //
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES) == true)
        {
         if(OrderSymbol() == Symbol()) //
           {
          //  double SLp = OrderStopLoss();
            if(OrderType() == OP_BUY && type==0)
              {
               if(price<Bid &&  price!=0)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), price-pianyi*_Point, OrderTakeProfit(), 0, CLR_NONE);
              }
            if(OrderType() == OP_SELL&& type==1)
              {
               if(price>Ask)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), price+pianyi*_Point, OrderTakeProfit(), 0, CLR_NONE);
              }
           }
        }
     }
  }
///////////////////////////////////
void Monitor_TP_line(double price,int type)//监控 订单的止盈线 如果有止盈线超过了 参数 移动这个止盈线到参数 以内的不管  type  0 buy 1 Sell
  {
   for(int cnt = 0; cnt < OrdersTotal(); cnt++) //
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES) == true)
        {
         if(OrderSymbol() == Symbol()) //
           {
            double tpp = OrderTakeProfit();
            if(OrderType() == OP_BUY && type==0)
              {
               if(tpp>price && price>Bid)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), price, 0, CLR_NONE);
               if(tpp==0 && price>Bid)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), price, 0, CLR_NONE);
              }
            if(OrderType() == OP_SELL&& type==1)
              {
               if(tpp != 0 && tpp<price && price<Bid)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), price, 0, CLR_NONE);
               if(tpp == 0 && price<Bid)
                  bool a1 = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), price, 0, CLR_NONE);
              }
           }
        }
     }

  }
///////////////////////////////////
//+------------------------------------------------------------------+
