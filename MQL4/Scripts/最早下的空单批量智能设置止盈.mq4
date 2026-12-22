//+------------------------------------------------------------------+
//|                                               最早下的空单批量智能设置止盈.mq4 |
//|                        Copyright 2016, MetaQuotes Software Corp. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2016, MetaQuotes Software Corp."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict
#property show_inputs

extern int a=13;//取最近的多少根K线计算止损最低最高值
extern int b=0;//从第几根k线开始计算，默认当前K线
extern int timeframe=0;//K线的时间周期，默认当前图表时间周期
extern int c=5;//止盈间距 以最小的小数点为基础
extern int e=5;//距离现价的最小止盈点数
extern int d=-5;//在计算结果的基础上下移几个点,可以是负整数
extern double TP=0.0;//或直接输入止盈价格
extern int nom=3;//只处理最早下的多少单
int jishu=0;
//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {
   double bid=0,ask=0;
   if(TP==0.0)
     {
      bid=getbuySL(Ask);
      ask=getsellSL(Bid);
     }
   else
     {
      if(TP>Bid)
        {
         ask=TP;
         bid=getbuySL(Ask);
        }
      else
        {
         bid=TP;
         ask=getsellSL(Bid);
        }
     }
// for(int i=OrdersTotal()-1; i>=0;i--)
   for(int i=0;i<OrdersTotal();i++)
     {
      if(jishu>=nom) break;
      if(OrderSelect(i,SELECT_BY_POS,MODE_TRADES)==true)
/*        if(OrderSymbol()==Symbol() && OrderType()==OP_BUY)
           {
            bool a1=OrderModify(OrderTicket(),OrderOpenPrice(),OrderStopLoss(),ask,0);
            ask+=c*Point;
           }*/
         if(OrderSymbol()==Symbol() && OrderType()==OP_SELL)
           {
            bool a1=OrderModify(OrderTicket(),OrderOpenPrice(),OrderStopLoss(),bid,0);
            bid-=c*Point;jishu+=1;
           }
     }
   PlaySound("ok.wav");
  }
//+------------------------------------------------------------------+
double getbuySL(double price) //price 当前的买价
  {
   double ATRSL;
   double LowSL;
   ATRSL=price-(e+d)*Point; //ATRSL 当前的买价减去多少个点再加上点差，固定止损值，如果在一分钟五分钟 短周期图表上下单请修改成适合自己的止损值。
   LowSL=Low[iLowest(NULL,timeframe,MODE_LOW,a,b)]; //LowSL 当前图表时间周期下从最新的一个k线开始往后(也就是往左)数15根k线，取其中的最低点的价格作为止损值，也可以固定时间周期，修改NULL后面的数值0，15，60，240
                                                    //LowSL 如果想修改取最低值的参考K线范围，请修改倒数第二个数字，倒数第一个0就是从最新的k线开始，往左数到多少根k线结束。

//Print("ATRSL=",ATRSL,"LowSL=",LowSL,"price=",price,"Ask=",Ask,"Bid=",Bid,"LowSL-(Ask-Bid)=",LowSL-(Ask-Bid));

//下面是做判断，根据不同的条件返回不同的止损值
   if((ATRSL<LowSL) && (ATRSL<=price)) {return(ATRSL);} //如果市场处于震荡中，ATRSL<LowSL 直接取ATRSL 之前设定的固定止损值。
   else if((ATRSL>LowSL) && (LowSL<=price)) {return(LowSL+(Ask-Bid)-d*Point);} //如果处于单边市场中， ATRSL>LowSL 如果ATRSL预设的止损比较小，使用最频繁的就是这个 取LowSL的值再减个点差 作为止损值
   else if((price<ATRSL) && (price<LowSL)) {return(price-e*Point);} //当前点差过大，当前的买价小于预设的两个止损值，那就直接从当前买价price减去多少点作为新的止损值
   return(price-300*Point);
  }
//+------------------------------------------------------------------+
double getsellSL(double price) //price 当前的卖价
  {
   double ATRSL;
   double HighSL;
   ATRSL=price+(e+d)*Point; //ATRSL 当前的卖价加上多少个点再加个点差，固定止损值，如果在一分钟五分钟 短周期图表上下单请修改成适合自己的止损值。
   HighSL=High[iHighest(NULL,timeframe,MODE_HIGH,a,b)]; //HighSL 当前图表时间周期下从最新的一个k线开始往后(也就是往左)数15根k线，取其中的最高点的价格作为止损值，也可以固定时间周期，修改NULL后面的数值0，15，60，240
                                                        //HighSL 如果想修改取最高值的参考K线范围，请修改倒数第二个数字，倒数第一个0就是从最新的k线开始，往左数到多少根k线结束。

//Print("ATRSL=",ATRSL,"HighSL=",HighSL);

   if((ATRSL>HighSL) && (ATRSL>=price)) {return(ATRSL);} //如果市场处于震荡中，ATRSL>HighSL 直接取ATRSL 之前设定的固定止损值。
   else if((ATRSL<HighSL) && (HighSL>=price)) {return(HighSL-(Ask-Bid)+d*Point);} //如果处于单边市场中， ATRSL<HighSL 如果ATRSL预设的止损比较小，使用最频繁的就是这个 取HighSL的值再加个点差 作为止损值
   else if((price>ATRSL) && (price>HighSL)) {return(price+e*Point);} //当前点差过大，当前的卖价大于预设的两个止损值，那就直接从当前卖价price加上多少点作为新的止损值
   return(price+300*Point);
  }
//+------------------------------------------------------------------+
