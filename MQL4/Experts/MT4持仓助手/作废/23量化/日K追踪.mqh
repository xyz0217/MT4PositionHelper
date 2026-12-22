
//排除震荡的K线方向识别
bool v23方向(int K_Period = PERIOD_D1)
  {
   string strOBJ_string;
   for(int i = 0, j = 0 ; i < 12; i++) //(初始变量,条件,执行)  //  i = 0;//初始位置 j = 0;//循环次数计数
     {
      if((iHigh(NULL, K_Period, i) < iHigh(NULL, K_Period, i + 1)) && (iLow(NULL, K_Period, i) > iLow(NULL, K_Period, i + 1)))//如果是收敛三角形，继续循环至下一个
        {
         j++;
         continue;
        }
      if((iHigh(NULL, K_Period, i) > iHigh(NULL, K_Period, i + 1)) && (iLow(NULL, K_Period, i) < iLow(NULL, K_Period, i + 1)))//如果是喇叭口震荡，则继续循环
        {
         j++;
         continue;
        }
      if((iHigh(NULL, K_Period, i) > iHigh(NULL, K_Period, i + 1)) && (iLow(NULL, K_Period, i) > iLow(NULL, K_Period, i + 1)))
        {
         if(j != 0)
           {
            strOBJ_string = "当前K线趋势三角型震荡" + IntegerToString(j) + "根 震荡偏多";
            Print(strOBJ_string);
           }
         else
           {
            //strOBJ_string = "当前K线趋势为多";
            //Print(strOBJ_string);
            return(true);
            break;
           }
        }
      if((iLow(NULL, K_Period, i) < iLow(NULL, K_Period, i + 1)) && (iHigh(NULL, K_Period, i) < iHigh(NULL, K_Period, i + 1)))
        {
         if(j != 0)
           {
            strOBJ_string = "当前K线趋势三角型震荡" + IntegerToString(j) + "根 震荡偏空";
            Print(strOBJ_string);
           }
         else
           {
            //strOBJ_string = "当前K线趋势为空";
            //Print(strOBJ_string);
            return(false);
            break;
           }
        }
     }
   return(true);
  }
//移动止损
void 移动止损()
  {
//t23time = TimeLocal() + 60 * 5;//5分钟
   int total = OrdersTotal(); //当前订单总数
   if(total < 1)
      return;
   double minsl = minstoplevel();
   double sl = 0;
   bool b23存在订单 = false;
   double ask = SymbolInfoDouble(Symbol(), SYMBOL_ASK);
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   for(int cnt = 0; cnt < total; cnt++)   //总数
     {
      if(!OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES))//如果没找到订单,则继续.
         error("选择订单");
      if(OrderComment() != "日K追踪") //如果没找到订单,则继续.
         continue;
      else
         b23存在订单 = true;
      if(OrderType() == OP_SELL) //检查货币符号
        {
         double spread = ask - bid;
         sl = iHigh(OrderSymbol(), PERIOD_D1, 1) + SymbolInfoDouble(Symbol(), SYMBOL_TRADE_TICK_SIZE) + spread;
         if(sl - bid  < minsl)
            sl = bid + minsl;
         if(NormalizeDouble(sl, Digits()) == OrderStopLoss())
            return;
         if(sl != OrderStopLoss())
            if(!OrderModify(OrderTicket(), OrderOpenPrice(), NormalizeDouble(sl, Digits()), OrderTakeProfit(), 0))   //修改止损位并退出
               error("空单移动止损出错");
        }
      else  //购买订单
         if(OrderType() == OP_BUY) //检查货币符号
           {
            sl = iLow(OrderSymbol(), PERIOD_D1, 1) - SymbolInfoDouble(Symbol(), SYMBOL_TRADE_TICK_SIZE);
            if(ask - sl  < minsl)
               sl = ask - minsl;
            if(NormalizeDouble(sl, Digits()) == OrderStopLoss())
               return;
            if(sl != OrderStopLoss())
               if(!OrderModify(OrderTicket(), OrderOpenPrice(), NormalizeDouble(sl, Digits()), OrderTakeProfit(), 0))   //修改止损位并退出
                  error("多单移动止损出错");
           }
     }
   if(!b23存在订单)//不存在订单,准备开单
      v23开仓();
  }
//+------------------------------------------------------------------+
void v23开仓()
  {
   double minsl = minstoplevel();
   double price, sl, tp;
   double atr = iATR(NULL, 0, 60, 1);
   int OP_BUY_SELL;
   double ask = SymbolInfoDouble(Symbol(), SYMBOL_ASK);
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   if(v23方向())
     {
      OP_BUY_SELL = OP_BUY;
      price = ask;
      tp = NormalizeDouble(ask + atr, Digits());
      sl = iLow(OrderSymbol(), PERIOD_D1, 1) - SymbolInfoDouble(Symbol(), SYMBOL_TRADE_TICK_SIZE);
      if(ask - sl  < minsl)
         sl = ask - minsl;
     }
   else
     {
      OP_BUY_SELL = OP_SELL;
      price = bid;
      double spread = ask - bid;
      tp = NormalizeDouble(bid - atr, Digits());
      sl = iHigh(OrderSymbol(), PERIOD_D1, 1) + SymbolInfoDouble(Symbol(), SYMBOL_TRADE_TICK_SIZE) + spread;
      if(sl - bid  < minsl)
         sl = bid + minsl;
     }
   int ticket = OrderSend(Symbol(), OP_BUY_SELL, 0.01, price, G_Slippage, NormalizeDouble(sl, Digits()), tp, "日K追踪");
   if(ticket < 0)//这个与平仓不同,会返回订单号.
     {
      error("开仓失败");
     }
   else
      Print("开仓成功! 订单号:", ticket);
  }
//+------------------------------------------------------------------+
double minstoplevel()
  {
   double stoplevel;
   double minstoplevel = MarketInfo(Symbol(), MODE_STOPLEVEL);
   if(minstoplevel == 0)
      stoplevel = MarketInfo(Symbol(), MODE_SPREAD) * 2 + 1;
   else
      stoplevel = minstoplevel + 1;
   return(stoplevel * SymbolInfoDouble(Symbol(), SYMBOL_POINT));
  }
//+------------------------------------------------------------------+
