//+------------------------------------------------------------------+
//|                                                   挂单脚本.mq4 |
//|                        Copyright 2016, MetaQuotes Software Corp. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "xyz"
#property link      "xyz0217@live.cn"
#property version   "1.00"
#property strict
#property show_inputs
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
extern string message="自适应挂单类型 默认参数可以在脚本中修改";//默认以最小的小数点委基准
extern double a=0.0;//挂买单价格
extern double b=0.0;//挂卖单价格
extern int c=5;//挂单个数
extern int d=3;//挂单间距
extern int e=0;//止盈点数 0即为不设置
extern int f=0;//止损点数 0即为不设置
extern double g=0.2;//交易手数
//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {
   double tpbuy,slbuy,tpsell,slsell;
   int ticket;
//   if(Digits==5 || Digits==3) { d*=10;e*=10;f*=10;}//默认以最小的小数点委基准，如果想使用通常的点数为基准，可以把前面的两杠去掉。
   for(int i=c;i>0;i--)
     {
      tpbuy=a+e*Point;
      slbuy=a-f*Point;
      tpsell=b-e*Point;
      slsell=b+f*Point;
      if(e==0)  tpbuy=0;
      if(f==0)  slbuy=0;
      if(e==0)  tpsell=0;
      if(f==0)  slsell=0;
      if(a>Ask)
        {
         ticket=OrderSend(Symbol(),OP_BUYSTOP,g,a,3,slbuy,tpbuy,NULL,0,0,CLR_NONE);
         if(ticket>0) PlaySound("ok.wav");
         else PlaySound("timeout.wav");
         a+=d*Point;
        }
      else
        {
         if(a==0.0)
           {   }
         else
           {
            ticket=OrderSend(Symbol(),OP_BUYLIMIT,g,a,3,slbuy,tpbuy,NULL,0,0,CLR_NONE);
            if(ticket>0) PlaySound("ok.wav");
            else PlaySound("timeout.wav");
            a-=d*Point;
           }
        }
      if(b>Bid)
        {
         ticket=OrderSend(Symbol(),OP_SELLLIMIT,g,b,3,slsell,tpsell,NULL,0,0,CLR_NONE);
         if(ticket>0) PlaySound("ok.wav");
         else PlaySound("timeout.wav");
         b+=d*Point;
        }
      else
        {
         if(b==0.0)
           {   }
         else
           {
            ticket=OrderSend(Symbol(),OP_SELLSTOP,g,b,3,slsell,tpsell,NULL,0,0,CLR_NONE);
            if(ticket>0) PlaySound("ok.wav");
            else PlaySound("timeout.wav");
            b-=d*Point;
           }
        }

     }
  }
//+------------------------------------------------------------------+
