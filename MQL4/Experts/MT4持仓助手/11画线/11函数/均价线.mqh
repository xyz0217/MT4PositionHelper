//
double buyAvgPrice()//多单平均价
  {
   double Tmp = 0;
   double TotalLots = 0;
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      bool os = OrderSelect(i, SELECT_BY_POS, MODE_TRADES) == true;
      if(OrderSymbol() == Symbol() && OrderType() == OP_BUY)
        {
         Tmp += OrderOpenPrice() * OrderLots();
         TotalLots += OrderLots();
        }
     }
   if(TotalLots == 0)
      return(0);
   else
      return(Tmp / TotalLots);
  }
//
double sellAvgPrice()//空单平均价
  {
   double Tmp = 0;
   double TotalLots = 0;
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      bool os = OrderSelect(i, SELECT_BY_POS, MODE_TRADES) == true;
      if(OrderSymbol() == Symbol() && OrderType() == OP_SELL)
        {
         Tmp += OrderOpenPrice() * OrderLots();
         TotalLots += OrderLots();
        }
     }
   if(TotalLots == 0)
      return(0);
   else
      return(Tmp / TotalLots);
  }
//+------------------------------------------------------------------+
void v1104多单均价线()
  {
   string p2 = p + "11_";
   if(!B11[04])
     {
      del(p + "line12");
      return;
     }
   int inx = 12;
   a11多单均价 = buyAvgPrice();
   otxt(p+ "11_04edit", ds(a11多单均价));
   HLine(true, a11多单均价, p + "line" + its(inx), "多单均价线", "多单均价线", lc[inx], ls[inx], lw[inx]);
  }
//+------------------------------------------------------------------+
void v1105空单均价线()
  {
   if(!B11[05])
     {
      del(p + "line13");
      return;
     }
   int inx = 13;
   a11空单均价 = sellAvgPrice();
   otxt(p + "11_05edit", ds(a11空单均价));
   HLine(true, a11空单均价, p + "line" + its(inx), "空单均价线", "空单均价线", lc[inx], ls[inx], lw[inx]);
  }
//+------------------------------------------------------------------+
