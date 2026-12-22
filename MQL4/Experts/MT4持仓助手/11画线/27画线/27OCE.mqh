//+------------------------------------------------------------------+
void OCE27(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[27])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      string p2 = p + "27_";
      for(int i = 0; i < 5; i++)
        {
         if(sparam == p2  + "fibogd" + its(i))
           {
            fiboguadan(i);
            return;
           }
        }
      int inx = 0;
      datetime t1, t2, t3;
      double j1, j2, j3;
      if(f(sparam, p2))
         GetZZsut(zz27, 5, NULL, PERIOD_CURRENT, a27dep);
      //if(sparam == p2 + "f00")//k线
      //  {
      //   B27[00] = ! B27[00];
      //   GetFFsut(FF, 5, NULL, PERIOD_CURRENT);
      //   t1 = FF[1].t;
      //   j1 = FF[1].p;
      //   t2 = FF[0].t;
      //   j2 = FF[0].p;
      //   Fibo(B27[0], p2 + "FiboLevels", t1, j1, t2, j2);
      //  }
      if(sparam == p2 + "f01")//分型
        {
         B27[13] = ! B27[13];
         obb(sparam, B27[13]);
         GetFFsut(FF, 5, NULL, PERIOD_CURRENT);
         t1 = FF[1].t;
         j1 = FF[1].p;
         t2 = FF[0].t;
         j2 = FF[0].p;
         Fibo(B27[13], p2 + "FiboLevels", t1, j1, t2, j2);
        }
      if(sparam == p2 + "f02")
        {
         B27[14] = ! B27[14];
         obb(sparam, B27[14]);
         t1 = zz27[2].t;
         j1 = zz27[2].p;
         t2 = zz27[1].t;
         j2 = zz27[1].p;
         Fibo(B27[14], p2 + "FiboLevels", t1, j1, t2, j2);
        }
      if(sparam == p2  + "f03")
        {
         B27[15] = ! B27[15];
         obb(sparam, B27[15]);
         viewfeibo();
        }
      if(sparam == p2  + "01")//扩展线
        {
         B27[1] = ! B27[1];
         obg(sparam, (B27[1] ? c1 : c0));
         t1 = zz27[3].t;
         j1 = zz27[3].p;
         t2 = zz27[2].t;
         j2 = zz27[2].p;
         t3 = zz27[1].t;
         j3 = zz27[1].p;
         Expansion(B27[1], p2 + "扩展线", t1, j1, t2, j2, t3, j3);
        }
      if(sparam == p2  + "02")
        {
         B27[2] = ! B27[2];
         t1 = zz27[3].t;
         j1 = zz27[3].p;
         t2 = zz27[1].t;
         j2 = zz27[1].p;
         Trend(B27[2], p2 + "趋势线1", "", "", t1, j1, t2, j2, lc[10], ls[10], lw[10], true, true);
        }
      if(sparam == p2  + "03")
        {
         B27[3] = ! B27[3];
         t1 = zz27[4].t;
         j1 = zz27[4].p;
         t2 = zz27[2].t;
         j2 = zz27[2].p;
         Trend(B27[3], p2 + "趋势线2", "", "", t1, j1, t2, j2, lc[11], ls[11], lw[11], true, true);
        }
      if(sparam == p2  + "04")
        {
         B27[4] = ! B27[4];
         t1 = zz27[3].t;
         j1 = zz27[3].p;
         t2 = zz27[1].t;
         j2 = zz27[1].p;
         t3 = zz27[2].t;
         j3 = zz27[2].p;
         Channel(B27[4], p2 + "平行线1", "", "", t1, j1, t2, j2, t3, j3, lc[10], ls[10], lw[10]);
         ObjectSetInteger(0, p2 + "平行线1", OBJPROP_RAY_RIGHT, true);
        }
      if(sparam == p2  + "05")
        {
         B27[5] = ! B27[5];
         t1 = zz27[4].t;
         j1 = zz27[4].p;
         t2 = zz27[2].t;
         j2 = zz27[2].p;
         t3 = zz27[3].t;
         j3 = zz27[3].p;
         Channel(B27[5], p2 + "平行线2", "", "", t1, j1, t2, j2, t3, j3, lc[11], ls[11], lw[11]);
         ObjectSetInteger(0, p2 + "平行线2", OBJPROP_RAY_RIGHT, true);
        }
      if(sparam == p2  + "06")
        {
         B27[6] = !B27[6];
         t1 = zz27[3].t;
         t2 = zz27[1].t;
         StdDevChannel(B27[6], p2 + "StdDevChannel1", t1, t2, 1.0, lc[10], ls[10], lw[10]);
        }
      if(sparam == p2  + "07")
        {
         B27[7] = !B27[7];
         t1 = zz27[4].t;
         t2 = zz27[2].t;
         StdDevChannel(B27[7], p2 + "StdDevChannel2", t1, t2, 1.0, lc[11], ls[11], lw[11]);
        }
      if(sparam == p2  + "08")
        {
         B27[8] = !B27[8];
         t1 = zz27[3].t;
         t2 = zz27[1].t;
         Regression(B27[8], p2 + "Regression1", t1, t2, lc[10], ls[10], lw[10]);
        }
      if(sparam == p2  + "09")
        {
         B27[9] = !B27[9];
         t1 = zz27[4].t;
         t2 = zz27[2].t;
         Regression(B27[9], p2 + "Regression2", t1, t2, lc[11], ls[11], lw[11]);
        }
      if(sparam == p2  + "10")//预测
        {
         B27[10] = !B27[10];
         t1 = zz27[1].t;
         j1 = zz27[1].p;
         t2 = (int)((zz27[3].i - zz27[2].i + 1) * (int)Period() * 60) + t1;
         j2 = zz27[1].p + (zz27[2].p - zz27[3].p);
         Trend(B27[10], p2 + "预测11", "", "", t1, j1, t2, j2, clrYellow, 0, 3);
         t1 = t2;
         j1 = j2;
         t2 = t1 + (int)((zz27[2].i - zz27[1].i + 1) * (int)Period() * 60);
         j2 = j1 + (zz27[1].p - zz27[2].p);
         Trend(B27[10], p2 + "预测12", "", "", t1, j1, t2, j2, clrYellow, 0, 3);
        }
      if(sparam == p2  + "12")//预测画线2
        {
         B27[12] = !B27[12];
         //obg(sparam, (B27[12]) ? c1 : c0);
         //if(!B27[12])
         //  {
         //   del(p2 + "预测2");
         //   return;
         //  }
         GetFFsut(FF, 4, NULL, TF[tfi]);
         t1 = FF[0].t;
         j1 = FF[0].p;
         t2 = (int)((FF[2].i - FF[1].i + 1) * (int)Period() * 60) + t1;
         j2 = FF[0].p + (FF[1].p - FF[2].p);
         Trend(B27[12], p2 + "预测21", "", "", t1, j1, t2, j2, clrGreenYellow, 0, 3);
         t1 = t2;
         j1 = j2;
         t2 = t1 + (int)((FF[1].i - FF[0].i + 1) * (int)Period() * 60);
         j2 = j1 + (FF[0].p - FF[1].p);
         Trend(B27[12], p2 + "预测22", "", "", t1, j1, t2, j2, clrGreenYellow, 0, 3);
        }
      if(f(sparam, p2))
         a27颜色();
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p  + "27_dep")
        {
         a27dep = (int)otxt(sparam);
         otxt(sparam, is(a27dep));
        }
      if(sparam == p  + "27_fiboop")
        {
         fibo_op = sd(otxt(sparam));
         otxt(sparam, DoubleToString(fibo_op, 3));
        }
      if(sparam == p  + "27_fibosl")
        {
         fibo_sl = sd(otxt(sparam));
         otxt(sparam, DoubleToString(fibo_sl, 3));
        }
      if(sparam == p  + "27_fibotp")
        {
         fibo_tp = sd(otxt(sparam));
         otxt(sparam, DoubleToString(fibo_tp, 3));
        }
     }
  }
//+------------------------------------------------------------------+
void a27颜色()
  {
   for(int i = 0; i < zs27; i++)
     {
      obg(p + "27_" + its(i), (B27[i]) ? c1 : c0);
     }
  }
//+------------------------------------------------------------------+
