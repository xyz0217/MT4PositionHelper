//
#include "08GlobalVariable.mqh"
#include "menu08.mqh"
#include "OCE08.mqh"
//新报价
datetime TimeLimit;
void OnTick08()
  {
   if(b08start || b08viewline || b17执行开仓|| b17执行止损)
      CalcPrice(NULL,TF[tfi], G_keyi);//刷新关键点价格
   if(!b08start)//启动
      return;
   if(b08redo && i08redo < 1)
     {
      b08start = false;
      obg(p + "08_16", c0);
      tc("重复次数归零,已停止运行");
      return;
     }
   if(TimeLocal() < TimeLimit)
      return;
   if(KeyPrice > 0)
      switch(i08dayu)
        {
         case 0 :
            if(Bid <= KeyPrice)
               return;
            break;
         case 1 :
            if(Bid >= KeyPrice)
               return;
            break;
         case 2 :
            if(!through(KeyPrice))
               return;
            break;
         case 3 :
            otxt(p + "08_35", DoubleToStr(fabs(Bid - KeyPrice) / Point, 0));
            if(fabs(Bid - KeyPrice) > i08short * Point())
               return;
            break;
        }
   TimeLimit = TimeLocal() + (60 * i08gaptime);//时间限制间隔分钟.
   if(b08lag)
     {
      i08lag--;
      if(i08lag < 0)
         i08lag = 0;
      otxt(p  + "08_21", IntegerToString(i08lag));
      if(i08lag > 0)//滞后次数大于0不执行
         return;
     }
   if(b08redo)//启用重复
     {
      if(i08lag <= 0)//小于等于0停止
         return;
      i08redo--;
      otxt(p + "08_23", IntegerToString(i08redo));
     }
   if(b08oc)//开仓止损
      Open_Order(b08bs);
   else
      Close_Order(b08bs);
  }

//穿越关键点在1分钟图上
bool through(double key_temp)
  {
   if(iHigh(NULL, PERIOD_M1, iHighest(NULL, PERIOD_M1, MODE_HIGH, 2, 0)) > key_temp && iLow(NULL, PERIOD_M1, iLowest(NULL, PERIOD_M1, MODE_LOW, 2, 0)) < key_temp) //,视为穿越
      return(true);
   else
      return(false);
  }

//+------------------------------------------------------------------+
