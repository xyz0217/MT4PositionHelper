//
void OCE10(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[10])
      return;
   string p2 = p  + "10_";
   if(!f(sparam, p2))
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam == p2 + "14")
        {
         b10启动净值大于 = !b10启动净值大于;
         otxt(sparam, (b10启动净值大于) ? "已启动√" : "已停止×");
         obg(sparam, (b10启动净值大于) ? cr : c0);
         return;
        }
      if(sparam == p2 + "24")
        {
         b10启动净值小于 = !b10启动净值小于;
         otxt(sparam, (b10启动净值小于) ? "已启动√" : "已停止×");
         obg(sparam, (b10启动净值小于) ? cr : c0);
         return;
        }
      if(sparam == p2 + "34")
        {
         b10启用盈利大于 = !b10启用盈利大于;
         otxt(sparam, (b10启用盈利大于) ? "已启动√" : "已停止×");
         obg(sparam, (b10启用盈利大于) ? cr : c0);
         return;
        }
      if(sparam == p2 + "44")
        {
         b10启用盈利小于 = !b10启用盈利小于;
         otxt(sparam, (b10启用盈利小于) ? "已启动√" : "已停止×");
         obg(sparam, (b10启用盈利小于) ? cr : c0);
         return;
        }
      //单
      if(sparam == p2 + "54")
        {
         b10启动单盈利大于 = !b10启动单盈利大于;
         otxt(sparam, (b10启动单盈利大于) ? "已启动√" : "已停止×");
         obg(sparam, (b10启动单盈利大于) ? cr : c0);
         if(b10大于范围)
            s10大于范围 = Symbol();
         return;
        }
      if(sparam == p2 + "64")
        {
         b10启动单盈利小于 = !b10启动单盈利小于;
         otxt(sparam, (b10启动单盈利小于) ? "已启动√" : "已停止×");
         obg(sparam, (b10启动单盈利小于) ? cr : c0);
         if(b10大于范围)
            s10大于范围 = Symbol();
         return;
        }
      if(sparam == p2 + "71")
        {
         b10单发送提醒 = !b10单发送提醒;
         otxt(sparam, (b10单发送提醒) ? "发送提醒√" : "发送提醒×");
         obg(sparam, (b10单发送提醒) ? c1 : c0);
         return;
        }
      if(sparam == p2 + "72")
        {
         b10单执行平仓 = !b10单执行平仓;
         otxt(sparam, (b10单执行平仓) ? "执行平仓√" : "执行平仓×");
         obg(sparam, (b10单执行平仓) ? cr : c0);
         return;
        }
      if(sparam == p2 + "大于范围")
        {
         b10大于范围 = !b10大于范围;
         if(b10大于范围)
            s10大于范围 = Symbol();
         otxt(sparam, (b10大于范围) ? s10大于范围 : "全部订单");
         return;
        }
      if(sparam == p2 + "小于范围")
        {
         b10小于范围 = !b10小于范围;
         if(b10小于范围)
            s10小于范围 = Symbol();
         otxt(sparam, (b10小于范围) ? s10小于范围 : "全部订单");
         return;
        }
      for(int i = 1; i <= 7; i++)
        {
         if(sparam == p2 + is(i))
           {
            switch(i)
              {
               case  1:
                  b101 = !b101;
                  obg(sparam, (b101) ? cr : c0);
                  otxt(sparam, (b101) ? "全平仓√" : "全平仓×");
                  break;
               case  2:
                  b102 = !b102;
                  obg(sparam, (b102) ? c1 : c0);
                  otxt(sparam, (b102) ? "删挂单√" : "删挂单×");
                  break;
               case  3:
                  b103 = !b103;
                  obg(sparam, (b103) ? c1 : c0);
                  otxt(sparam, (b103) ? "重复执行√" : "只执行一次");
                  break;
               case  5:
                  b105 = !b105;
                  obg(sparam, (b105) ? c1 : c0);
                  otxt(sparam, (b105) ? "发送提醒√" : "发送提醒×");
                  break;
              }
            return;
           }
        }
     }
   if(B[10] && id == CHARTEVENT_OBJECT_ENDEDIT) //编辑框
     {
      if(sparam == p2 + "13")
         d10净值大于 = sd(otxt(sparam));//读取
      if(sparam == p2 + "23")
         d10净值小于 = sd(otxt(sparam));//读取
      if(sparam == p2 + "33")
         d10盈利大于 = sd(otxt(sparam));//读取
      if(sparam == p2 + "43")
         d10盈利小于 = sd(otxt(sparam));//读取
      if(sparam == p2 + "53")
         d10单大于限额 = sd(otxt(sparam));
      if(sparam == p2 + "63")
         d10单小于限额 = sd(otxt(sparam));
     }
  }
//+------------------------------------------------------------------+
