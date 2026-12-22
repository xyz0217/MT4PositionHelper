//斐波那契挂单 开仓618 止损81 止盈236
void fiboguadan(const int type = 0, string comm2 = "斐波那契")
  {
   string name;
   double j1 = 0, j2 = 0;
   if(type == 0)//K线
      return;
//if(type == 0)//K线
//  {
//   double dh = iHigh(NULL, PERIOD_CURRENT, 1);
//   double dl = iLow(NULL, PERIOD_CURRENT, 1);
//   double hl = dh - dl;
//   int timeend = iBarShift(NULL, PERIOD_M1, iTime(NULL, PERIOD_CURRENT, 0));
//   datetime L_time = iTime(NULL, PERIOD_M1, iLowest(NULL, PERIOD_M1, MODE_LOW, timeend, 0));
//   datetime H_time = iTime(NULL, PERIOD_M1, iHighest(NULL, PERIOD_M1, MODE_HIGH, timeend, 0));
//   string symbol = Symbol();
//   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
//   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
//   if(H_time > L_time)//多
//     {
//      j1 = dl;
//      j2 = dh;
//     }
//   else//开空
//     {
//      j1 = dh;
//      j2 = dl;
//     }
//  }
   if(type == 1)//FF
     {
      GetFFsut(FF, 5, NULL, PERIOD_CURRENT);
      //t1 = zz27[2].t;
      j1 = FF[1].p;
      //t2 = zz27[1].t;
      j2 = FF[0].p;
      //      if(j2>j1)
      //      {
      //
      //
      //      }
      comm2 = "FF斐波那契";
     }
   if(type == 2)//ZZ  "波段斐波开仓"
     {
      GetZZsut(zz27, 5, NULL, PERIOD_CURRENT, a27dep);
      //t1 = zz27[2].t;
      j1 = zz27[2].p;
      //t2 = zz27[1].t;
      j2 = zz27[1].p;
      comm2 = "ZZ斐波那契";
     }
   if(type == 3)//"日内斐波开仓"
     {
      double dh = iHigh(NULL, PERIOD_D1, 0);
      double dl = iLow(NULL, PERIOD_D1, 0);
      double hl = dh - dl;
      int timeend = iBarShift(NULL, PERIOD_M1, iTime(NULL, PERIOD_D1, 0));
      datetime L_time = iTime(NULL, PERIOD_M1, iLowest(NULL, PERIOD_M1, MODE_LOW, timeend, 0));
      datetime H_time = iTime(NULL, PERIOD_M1, iHighest(NULL, PERIOD_M1, MODE_HIGH, timeend, 0));
      string symbol = Symbol();
      double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
      double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
      if(H_time > L_time)//多
        {
         j1 = dl;
         j2 = dh;
        }
      else//开空
        {
         j1 = dh;
         j2 = dl;
        }
      comm2 = "日内斐波那契";
     }
   if(type == 4)//"自画斐波开仓"
     {
      for(int i = 0; i <= ObjectsTotal(0, 0, -1); i++)
        {
         name = ObjectName(i);
         if(ObjectType(name) != OBJ_FIBO)
            continue;
         if(StringFind(name, "Fibo ", 0) < 0)
            continue;
         else
           {
            name = ObjectName(i);
            break;
           }
        }
      if(StringFind(name, "Fibo ", 0) < 0)
        {
         tc("没有找到手工画的斐波那契线\n请手工画好斐波那契线再开单");
         return;
        }
      j1 = ObjectGetDouble(0, name, OBJPROP_PRICE, 0);
      j2 = ObjectGetDouble(0, name, OBJPROP_PRICE, 1);
      comm2 = "自画斐波那契";
     }
   double op_price = j2 + (j1 - j2) * fibo_op;
   double sl_price = j2 + (j1 - j2) * fibo_sl;
   double tp_price = j2 + (j1 - j2) * fibo_tp;
   int sl_int = G_SL,
       tp_int = G_TP,
       cmd = 0,
       magic = G_magic;
   double lot = G_lot;
   string comm = comm2 + G_comment;
   datetime expiration = TimeCurrent() + i06挂单时效 * 60;
   if(i06挂单时效 == 0)
      expiration = 0;
   string symbol = Symbol();
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   double tick_value = (SymbolInfoDouble(symbol,  SYMBOL_TRADE_TICK_VALUE) * lot);//点值
   string title = "确认斐波那契挂单参数";
   string txt = symbol + " " + (((j2 > j1)) ? " 挂多单" : " 挂空单") + " " + ds2(lot) + " 手"
                + "\n" + DoubleToString(fibo_op, 3) + " 开仓价 " + ds(op_price)
                + "\n" + DoubleToString(fibo_sl, 3) + " 止损价 " + ds(sl_price)
                + "\n" + DoubleToString(fibo_tp, 3) + " 止盈价 " + ds(tp_price);
   if(!box(b06挂单确认, title, txt))
      return;
   if(j2 > j1)
     {
      if(op_price > bid)//挂单是基于开仓价与止损价的相对位置来确定方向
         cmd = OP_BUYSTOP;//追多
      else
         cmd = OP_BUYLIMIT;//截多
     }
   else
     {
      if(op_price > bid)//挂单是基于开仓价与止损价的相对位置来确定方向
         cmd = OP_SELLLIMIT;//截空
      else
         cmd = OP_SELLSTOP;//追空
     }
   int ordersend = OrderSend(symbol, cmd, N2(lot), N(op_price), (int)G_slip, N(sl_price), N(tp_price), comm, magic, expiration);
   error(comm);
  }
//+------------------------------------------------------------------+
