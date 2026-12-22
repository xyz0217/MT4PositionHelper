//新报价
void OnTick10()
  {
   if(b10启动单盈利大于)
      a10单大于执行();
   if(b10启动单盈利小于)
      a10单小于执行();
   if(b10启动净值大于)
      b10净值大于ok = (AccountInfoDouble(ACCOUNT_EQUITY) > d10净值大于) ? true : false;
   if(b10启动净值小于)
      b10净值小于ok = (AccountInfoDouble(ACCOUNT_EQUITY) < d10净值小于) ? true : false;
   if(b10启用盈利大于)
      b10盈利大于ok = (AccountInfoDouble(ACCOUNT_PROFIT) > d10盈利大于) ? true : false;
   if(b10启用盈利小于)
      b10盈利小于ok = (AccountInfoDouble(ACCOUNT_PROFIT) < d10盈利小于) ? true : false;
   if(b10启动净值大于 && b10净值大于ok)
     {
      if(b105)
         SendInfo("净值大于 "  + ds2(d10净值大于));
      if(b101)//全平仓
         key_Close(false);//全部平仓
      if(b102)//删挂单
         delgua(false);  //全部平仓
      if(!b103)//完成后停止
        {
         b10启动净值大于 = false;
         obg(p + "10_14", c0);
         otxt(p + "10_14", "已停止×");
        }
     }
   if(b10启动净值小于 && b10净值小于ok)
     {
      if(b105)
         SendInfo("净值小于 "  + ds2(d10净值小于));
      if(b101)//全平仓
         key_Close(false);//全部平仓
      if(b102)//删挂单
         delgua(false);  //全部平仓
      if(!b103)//完成后停止
        {
         b10启动净值小于 = false;
         obg(p + "10_24", c0);
         otxt(p + "10_24", "已停止×");
        }
     }
   if(b10启用盈利大于 && b10盈利大于ok)
     {
      if(b105)
         SendInfo("总盈利大于 "  + ds2(d10盈利大于));
      if(b101)
         key_Close(false);//全部平仓
      if(b102)
         delgua(false);//全部平仓
      if(!b103)//完成后停止
        {
         b10启用盈利大于 = false;
         obg(p + "10_34", c0);
         otxt(p + "10_34", "已停止×");
        }
     }
   if(b10启用盈利小于 && b10盈利小于ok)
     {
      if(b105)
         SendInfo("总盈利小于 " + ds2(d10盈利小于));
      if(b101)
         key_Close(false);//全部平仓
      if(b102)
         delgua(false);//全部平仓
      if(!b103)//完成后停止
        {
         b10启用盈利小于 = false;
         obg(p + "10_44", c0);
         otxt(p + "10_44", "已停止×");
        }
     }
   if(B[10])
     {
      s = ds2(AccountInfoDouble(ACCOUNT_EQUITY));//刷新净值
      otxt(p + "10_11", s);
      otxt(p + "10_21", s);
      s = ds2(AccountInfoDouble(ACCOUNT_PROFIT));//刷新盈亏
      otxt(p + "10_31", s);
      otxt(p + "10_41", s);
     }
  }
//
void a10单大于执行()
  {
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderType() > OP_SELL)
            continue;
         if(b10大于范围 && OrderSymbol() != s10大于范围)
            continue;//跳过
         if(OrderProfit() > d10单大于限额)
           {
            s = Symbol() + " " + ds2(OrderLots()) + "手 盈亏:" + ds2(OrderProfit()) + " 大于限额";
            if(b10单发送提醒)
               SendInfo(s);
            if(b10启动单盈利大于 && b10单执行平仓)
              {
               b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
               error(s);
               continue;
              }
           }
        }
     }
  }
//
void a10单小于执行()
  {
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
        {
         if(OrderType() > OP_SELL)
            continue;
         if(b10小于范围 && OrderSymbol() != s10小于范围)
            continue;//跳过
         if(OrderProfit() < d10单小于限额)
           {
            s = Symbol() + " " + ds2(OrderLots()) + "手 盈亏:" + ds2(OrderProfit()) + " 小于限额";
            if(b10单发送提醒)
               SendInfo(s);
            if(b10启动单盈利小于 && b10单执行平仓)
              {
               b = OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), G_slip);
               error(s);
              }
           }
        }
     }
  }
//
