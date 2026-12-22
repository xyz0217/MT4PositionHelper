//
void  OnTick22()
  {
   int i = 0;
   if(B22a[i] || B22b[i])
      if(K线低点抬高(a22tf[i], i22can[i]))
        {
         s = TFToStr(a22tf[i]) + "连续" + is(i22max[i]) + "根K线上涨";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            menu22();
            kaichang(true, s, d22lot);
           }
        }
   i = 1;
   if(B22a[i] || B22b[i])
     {
      if(K线高点降低(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + "连续" + is(i22max[i]) + "根K线下降";
         if(B22a[i] && TimeLocal() > a22time[i])
           {
            a22发送信息时间(i, s);
           }
         if(B22b[i])
           {
            v22开仓按钮(i);
            menu22();
            kaichang(false, s, d22lot);
           }
        }
     }
   i = 2;
   if(B22a[i] || B22b[i])
      if(xingao(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + is(i22max[i]) + "根K线新高";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            menu22();
            kaichang(true, s, d22lot);
           }
        }
   i = 3;
   if(B22a[i] || B22b[i])
      if(xindi(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + is(i22max[i]) + "根K线新低";
         if(B22a[i] && TimeLocal() > a22time[i])
           {
            a22发送信息时间(i, s);
           }
         if(B22b[i])
           {
            v22开仓按钮(i);
            menu22();
            kaichang(false, s, d22lot);
           }
        }
   i = 4;
   if(B22a[i] || B22b[i])
      if(MAup(a22tf[i], i22can[i], a22maup))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "根K线在" + is(a22maup) + "均线上";
         if(B22a[i] && TimeLocal() > a22time[i])
           {
            Print(4, B22a[i], B22b[i]);
            a22发送信息时间(i, s);
           }
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(true, s, d22lot);
           }
        }
   i = 5;
   if(B22a[i] || B22b[i])
      if(MAdn(a22tf[i], i22can[i], a22madn))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "根K线在" + is(a22madn) + "均线下";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(false, s, d22lot);
           }
        }
   i = 6;
   if(B22a[i] || B22b[i])
      if(连续上分形降低(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "个上分型降低";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(false, s, d22lot);
           }
        }
   i = 7;
   if(B22a[i] || B22b[i])
      if(连续下分形抬高(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "个下分型抬高";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(true, s, d22lot);
           }
        }
   i = 8;
   if(B22a[i] || B22b[i])
      if(连续上zz降低(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "个上ZZ降低";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(false, s, d22lot);
           }
        }
   i = 9;
   if(B22a[i] || B22b[i])
      if(连续下zz上涨(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "个下ZZ抬高";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(true, s, d22lot);
           }
        }
   i = 10;
   if(B22a[i] || B22b[i])
      if(连续阴线(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "个阴线";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(false, s, d22lot);
           }
        }
   i = 11;
   if(B22a[i] || B22b[i])
      if(连续阳线(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "连续" + is(i22max[i]) + "个阳线";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            kaichang(true, s, d22lot);
           }
        }
   i = 12;
   if(B22a[i] || B22b[i])
      if(放量拉伸(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "放量" + ds1(a22flbmax) + "倍";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            b = iClose(NULL, a22tf[i], 0) > iOpen(NULL, a22tf[i], 0);
            kaichang(b, s, d22lot);
           }
        }
   i = 13;
   if(B22a[i] || B22b[i])
      if(点差放大(a22tf[i], i22can[i]))
        {
         s =  TFToStr(a22tf[i]) + " " + "点差异常:" + is(i22max[i]) + "点";
         if(B22a[i] && TimeLocal() > a22time[i])
            a22发送信息时间(i, s);
         if(B22b[i])
           {
            v22开仓按钮(i);
            b = iClose(NULL, a22tf[i], 0) > iOpen(NULL, a22tf[i], 0);
            kaichang(b, s);
           }
        }
   for(int i2 = 0; i2 < zs22; i2++)
     {
      if(i2 != 12)
         otxt(p + "22_" + its(i2) + "max", is(i22max[i2]));
      else
         otxt(p + "22_" + its(i2) + "max", ds1(a22flbmax));
     }
  }
//
void v22开仓按钮(int i)
  {
   B22b[i] = false;
   obg(p + "22_" + its(i) + "kc", (B22b[i]) ? c1 : c0);
  }
//
void a22发送信息时间(int i, string txt)
  {
   a22time[i] = TimeLocal() + i22间隔[i] * 60; //秒
   SendInfo(Symbol() + " " + txt);
  }
//+------------------------------------------------------------------+
