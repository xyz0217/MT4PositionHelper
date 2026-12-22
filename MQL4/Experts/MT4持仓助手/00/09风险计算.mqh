//+------------------------------------------------------------------+
double d9risk = 0.05;
//+------------------------------------------------------------------+
void OCE09(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[9])
      return;
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //编辑框
     {
      if(sparam ==  p + "09_01")
        {
         d9risk = StringToDouble(ObjectGetString(0,  p + "09_01", OBJPROP_TEXT));
         if(d9risk < 0.01 || d9risk > 1)
            d9risk = 0.05;
         otxt(p + "09_01", DoubleToStr(d9risk, 2));
         return;
        }
     }
  }
//
string strtem3;
void menu9()
  {
   int inx = 9;
   string p2 = p  + "09_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double h = gh, w = h, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h);
   oft(p2 + "x", "Webdings");
   x = x + d(h);
   w = 14;
   Edit(B[inx], p2 + "m", "风险计算", "可拖动", x, y, w, h); //标题不可编辑,可移动
   obg(p2 + "m", clrm);
   x = x1;
   y = y + d(h);
   w = 6;
   Edit(B[inx], p2 + "00", "风险比", "允许风险,净值的百分比,用于计算最大手数", x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "01", DoubleToStr(d9risk, 2), "允许风险,净值的百分比", x, y, w, h, false);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "02", "持仓风险", "当日持仓风险预估", x, y, w, h);
   x += d(w);
   w = 10;
   RiskCalc();
   Edit(B[inx], p2 + "03", "-" + strtem3, "当日持仓风险预估", x, y, w, h);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "04", "最大手数", "当前货币当日风险允许最大手数", x, y, w, h);
   x += d(w);
   w = 10;
   double doutem1 =   round(iATR(OrderSymbol(), PERIOD_D1, 60, 1) / SymbolInfoDouble(OrderSymbol(), SYMBOL_POINT)) * SymbolInfoDouble(OrderSymbol(),  SYMBOL_TRADE_TICK_VALUE);
   string strtem2;
   if(doutem1 > 0)
      strtem2 = DoubleToStr(AccountInfoDouble(ACCOUNT_EQUITY) * d9risk / doutem1, 2);
   Edit(B[inx], p2 + "05", strtem2, "当前货币当日风险允许最大手数", x, y, w, h);
  }
//+------------------------------------------------------------------+
void RiskCalc()
  {
   double TotalRisk = 0;
   double tem1 = 0;
   int i = 0;
   for(i = 0; i < OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS))
        {
         if(OrderStopLoss() == 0)
           {
            double iATR1 = iATR(OrderSymbol(), PERIOD_D1, 60, 1); //平均波幅
            tem1 = iATR1 / SymbolInfoDouble(OrderSymbol(), SYMBOL_POINT);
           }
         else
            tem1 = fabs(OrderOpenPrice() - OrderStopLoss()) / SymbolInfoDouble(OrderSymbol(), SYMBOL_POINT);
         TotalRisk = TotalRisk + OrderLots() * MathRound(tem1) * SymbolInfoDouble(OrderSymbol(),  SYMBOL_TRADE_TICK_VALUE);
        }
     }
   strtem3 = DoubleToStr(TotalRisk, 2);
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
