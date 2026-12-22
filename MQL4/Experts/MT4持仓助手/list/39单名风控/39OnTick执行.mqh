//+------------------------------------------------------------------+
void  OnTick39()
  {
   double profit = 0;
   for(int i = 0; i < zs39; i++)
     {
      if(D39[i][1] || D39[i][2] || D39[i][4] || D39[i][5])
        {
         if(l(S39[i]) < 3)
            S39[i] = Symbol();
         profit = v39symprofit(S39[i]);
         if(TimeLocal() > a39time)
           {
            if(D39[i][1] && profit > D39[i][0])
               a39发送信息时间(S39[i] + "获利大于" + ds2(D39[i][0]));
            if(D39[i][4] && profit < D39[i][3])
               a39发送信息时间(S39[i] + "获利小于" + ds2(D39[i][3]));
           }
         if(D39[i][2] && profit > D39[i][0])
            v39symclose(S39[i], S39[i] +"获利大于" + ds2(D39[i][0])+"平仓");
         if(D39[i][5] && profit < D39[i][3])
            v39symclose(S39[i], S39[i] +"获利小于" + ds2(D39[i][3])+"平仓");
        }
     }
  }
//+------------------------------------------------------------------+
void a39发送信息时间(const string txt)
  {
   SendInfo(txt);
   a39time = TimeLocal() + i39间隔 * 60; //秒
  }
//订单名获利汇总
double v39symprofit(const string symbol)
  {
   double profit = 0;
   for(int i = 0; i < OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS))
        {
         if(OrderSymbol() == symbol) //只处理多空
            profit += OrderProfit() + OrderCommission() + OrderSwap(); //盈亏+手续费+库存费
        }
     }
   return(profit);
  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
