//
void OCE47(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[47])
      return;
   string p2 = p + "47_";
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      if(sparam == p2 +  "b47off")
        {
         b47off = !b47off;
         otxt(sparam, (b47off) ? "启用" : "停用");
        }
      if(sparam == p2 +  "dk")
        {
         dk47 = !dk47;
         otxt(sparam, (dk47) ? "开多单" : "开空单");
        }
      for(int i = 0; i < 4; i++)
        {
         if(sparam == p2 +  its(i))
           {
            off47[i] = !off47[i];
            if(off47[i])
              {
               //显示位置修正
               double min_price = ChartGetDouble(0, CHART_PRICE_MIN);
               double max_price = ChartGetDouble(0, CHART_PRICE_MAX);
               double max_min = ChartGetDouble(0, CHART_PRICE_MAX) - ChartGetDouble(0, CHART_PRICE_MIN);
               if(jia47[0] < min_price || jia47[0] > max_price)
                  jia47[0] = min_price + max_min * 1 / 5;
               if(jia47[1] < min_price || jia47[1] > max_price)
                  jia47[1] = min_price + max_min * 2 / 5;
               if(jia47[2] < min_price || jia47[2] > max_price)
                  jia47[2] = min_price + max_min * 3 / 5;
               if(jia47[3] < min_price || jia47[3] > max_price)
                  jia47[3] = min_price + max_min * 4 / 5;
               if(Bid > jia47[i])//大小于刷新
                  b47dxy[i] = false;
               else
                  b47dxy[i] = true;
               menu47();
              }
            if(i == 0)
               HLine(off47[i], jia47[i], p + "line15", "平仓线1", "价格穿越当前货币全平仓", lc[15], ls[15], lw[15], false, true);
            if(i == 1)
               HLine(off47[i], jia47[i], p + "line15b", "平仓线2", "价格穿越当前货币全平仓", lc[15], ls[15], lw[15], false, true);
            if(i == 2)
               HLine(off47[i], jia47[i], p + "line16", "开仓线1", "价格穿越开仓", lc[16], ls[16], lw[16], false, true);
            if(i == 3)
               HLine(off47[i], jia47[i], p + "line16b", "开仓线2", "价格穿越开仓", lc[16], ls[16], lw[16], false, true);
            obb(sparam, off47[i]);
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2 + "lot")
        {
         lot47 = sd(otxt(sparam));
         if(lot47 == 0 || lot47 > 20)
            lot47 = 0.01;
         otxt(sparam, ds2(lot47));
        }
     }
   if(id == CHARTEVENT_OBJECT_DRAG)
     {
      if(sparam == p + "line15")
         jia47[0] =   ObjectGetDouble(0, sparam, OBJPROP_PRICE);
      if(sparam == p + "line15b")
         jia47[1] =   ObjectGetDouble(0, sparam, OBJPROP_PRICE);
      if(sparam == p + "line16")
         jia47[2] =   ObjectGetDouble(0, sparam, OBJPROP_PRICE);
      if(sparam == p + "line16b")
         jia47[3] =   ObjectGetDouble(0, sparam, OBJPROP_PRICE);
      if(f(sparam, p + "line"))//刷新大小于
        {
         for(int i = 0; i < 4; i++)
           {
            if(Bid > jia47[i])
               b47dxy[i] = false;
            else
               b47dxy[i] = true;
           }
         menu47();
        }
     }
  }
//
