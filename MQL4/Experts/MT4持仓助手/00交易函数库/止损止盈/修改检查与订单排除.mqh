//|最小止损距离.带小数点
double minst(const string symbol = NULL)
  {
   double stoplevel;
   int minstoplevel_int = (int)SymbolInfoInteger(symbol, SYMBOL_TRADE_STOPS_LEVEL);
   if(minstoplevel_int == 0)
      stoplevel = (int)SymbolInfoInteger(symbol, SYMBOL_SPREAD) * 2 + 1;//整数
   else
      stoplevel = minstoplevel_int + 1;
   return(stoplevel * SymbolInfoDouble(symbol, SYMBOL_POINT));//转换成小数
  }
//修改止盈止损 位置检查 同价检查 (含挂单)
void  OM(int ticket, double SL_price, double TP_price, string errinfo = "")
  {
   if(!OrderSelect(ticket, SELECT_BY_TICKET, MODE_TRADES))
      return;
   string symbol = OrderSymbol();
   double ask = SymbolInfoDouble(symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(symbol, SYMBOL_BID);
   if(OrderType() == OP_BUY || OrderType() == OP_BUYLIMIT || OrderType() == OP_BUYSTOP)
     {
      if(OrderType() != OP_BUY)//挂单
         ask = OrderOpenPrice();//以开仓价为准
      if(SL_price != 0 && SL_price > ask - minst(symbol))
        {
         tc("多单的止损价高于当前价,无法设置");//3.距离当前价格太近报错
         return;
        }
      if(TP_price != 0 && TP_price < ask + minst(symbol))
        {
         tc("多单止盈价低于当前价,无法设置");
         return;
        }
     }
   if(OrderType() == OP_SELL || OrderType() ==  OP_SELLLIMIT || OrderType() == OP_SELLSTOP)
     {
      if(OrderType() != OP_SELL)
         bid = OrderOpenPrice();
      if(SL_price != 0 && SL_price < bid + minst(symbol))
        {
         tc("空单的止损价低于当前价,无法设置");
         return;
        }
      if(TP_price != 0 && TP_price > bid - minst(symbol))
        {
         tc("空单的止盈价高于当前价,无法设置");
         return;
        }
     }
   if(SL_price != OrderStopLoss() && SL_price > 0)//修改止损
     {
      b = OrderModify(OrderTicket(), OrderOpenPrice(), N(SL_price, symbol), OrderTakeProfit(),  0);
      error(is(OrderTicket()) + " " + errinfo);
     }
   if(TP_price != OrderTakeProfit() && TP_price > 0)
     {
      b = OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), N(TP_price, symbol),  0);
      error(is(OrderTicket()) + " " + errinfo);
     }
  }
//if(订单排除()
//   continue;
bool 订单排除()
  {
   bool ok = false;
   if(!all_current && OrderSymbol() != Symbol())
      ok = true;
   if(!包含类型())
      ok = true;
   if(d42dy != 0 && OrderProfit() < d42dy)
      ok = true;
   if(d42xy != 0 && OrderProfit() > d42xy)
      ok = true;
   if(b42fuxuan && !a28存在号(OrderTicket()))
      ok = true;
   return(ok);
  }
//+------------------------------------------------------------------+
bool 包含类型()
  {
   int type = OrderType();
   if(b42[0] &&  type == OP_BUY)
      return(true);
   if(b42[1] &&  type == OP_SELL)
      return(true);
   if(b42[2] && (type == OP_BUYLIMIT || type == OP_BUYSTOP))
      return(true);
   if(b42[3] && (type == OP_SELLLIMIT || type == OP_SELLSTOP))
      return(true);
   return(false);
  }

// jg23[i].all = all_current;
//jg23[i].b0 = b42[0];
//jg23[i].b1 = b42[1];
//jg23[i].b2 = b42[2];
//jg23[i].b3 = b42[3];
//jg23[i].b42fuxuan = b42fuxuan;
//jg23[i].b42ziding = b42ziding;
//jg23[i].d42dy = d42dy;
//jg23[i].d42xy = d42xy;
//+------------------------------------------------------------------+
bool 订单排除jg(const int i)
  {
   bool ok = false;
   if(!jg23[i].all && OrderSymbol() != Symbol())
      ok = true;
   if(!包含类型jg(i))
      ok = true;
   if(jg23[i].d42dy != 0 && OrderProfit() < d42dy)
      ok = true;
   if(jg23[i].d42xy != 0 && OrderProfit() > d42xy)
      ok = true;
   if(jg23[i].b42fuxuan && !a28存在号(OrderTicket()))
      ok = true;
   return(ok);
  }
//+------------------------------------------------------------------+
bool 包含类型jg(const int i)
  {
   int type = OrderType();
   if(jg23[i].b0 &&  type == OP_BUY)
      return(true);
   if(jg23[i].b1 &&  type == OP_SELL)
      return(true);
   if(jg23[i].b2 && (type == OP_BUYLIMIT || type == OP_BUYSTOP))
      return(true);
   if(jg23[i].b3 && (type == OP_SELLLIMIT || type == OP_SELLSTOP))
      return(true);
   return(false);
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
