//+------------------------------------------------------------------+
double d23zz数组[6];
int i23zz数量 = 3;//数量
bool b23回调方向;
//GetZZ数组(d23zz数组, i23zz数量);
double GetZZ数组(double &myarr[], int ne = 0,  string symbol_tmp = NULL, int tf = PERIOD_CURRENT, int zzdep = 12)
  {
   double zz0;//价格
   ArrayResize(myarr, ne + 1);
   for(int i = 0, j = 0 ; i < iBars(symbol_tmp, tf); i++)
     {
      zz0 =   iCustom(symbol_tmp, tf, "ZigZag", zzdep, 5, 3, 0, i);
      if(zz0 != 0)
        {
         myarr[j] = zz0;
         j ++;
         if(j > ne)
            return(zz0);
        }
     }
   Print("ZZ没有找到");
   return(0);
  }
//+------------------------------------------------------------------+
void v23回调进场计算()//方向另外定
  {
   double key;
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   if(d23zz数组[1] > d23zz数组[2])//多
     {
      key = d23zz数组[1] - (d23zz数组[1] - d23zz数组[2]) * 0.618;
      if(bid < key)//如果允许开多
         Print("开多");
     }
   else//空
     {
      key = d23zz数组[1] + (d23zz数组[2] - d23zz数组[1]) * 0.618;
      if(bid > key)
         Print("开空");
     }
  }
//+------------------------------------------------------------------+
void 回调()
  {
//t23time = TimeLocal() + 60 * 5; //5分钟
   int total = OrdersTotal();     //当前订单总数
   if(total < 1)
      return;
   double minsl = minstoplevel();
   double sl = 0;
   bool b23存在订单 = false;
  
   double ask = SymbolInfoDouble(Symbol(), SYMBOL_ASK);
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   //string zf;
   //zf= DoubleToStr(d23zz数组[1],Digits());
   //  StringLen("");//获取字符的长度
   //   string st1sub =  StringSubstr(txt1, 2, StringLen(zf)); //从指定位置提取指定长度字符串 从位置2提取4个字符
     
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