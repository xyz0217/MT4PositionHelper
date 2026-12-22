//1新添加订号后清理
//2执行平仓后清理
//3刷新时清理
void v15清理已止损的结构()
  {
   if(v15结构总数() == 0)//至少2个才开始清理
      return;
   int total = OrdersTotal();
   bool b15存在 = false;
   int i = 0;
   for(i = 0; i < zs15; i++)//查找数组是否存在
     {
      b15存在 = false;
      if(StringLen(OT[i][0]) > 7) //订单号为9位数
        {
         for(int cnt = total - 1; cnt >= 0; cnt--)
           {
            if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))
              {
               if(OrderTicket() == StrToInteger(OT[i][0]))
                 {
                  b15存在 = true;
                  break;//结束循环
                 }
              }
           }
         if(!b15存在) //如果不存在
           {
            v15保存历史订单(i);//
            OT[i][0] = ""; //清空结构的订单号
            OT[i][3] = "不管理";
           }
        }
     }
  }

//返回待管理的结构总数 待开仓与待平仓
int v15结构总数()
  {
   int total = 0;
   for(int i = 0; i < zs15; i++)//查找数组是否存在
     {
      if(StringLen(OT[i][0]) > 7 || OT[i][3] == "待开仓")
        {
         total++;
        }
     }
   if(total >= zs15 - 2)
      tc("订单策略管理结构总数上限已满 ", is(total), "请联系作者,或者删除一些订单.");
   return(total);
  }

//+------------------------------------------------------------------+
