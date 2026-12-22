//
#define zs37 10
string S37[zs37] = {"当前", "M1", "M5", "M15", "M30", "H1", "H4", "D1", "W1", "MN"};
int i37N = 1;
int i37sele;
int i37atr;
bool b37point;
bool B37[zs37];
////
//void OnInit37()
//  {
//   if(!B[37])
//      return;
//  }
////
//void  OnTick37()
//  {
//  }
//
void OCE37(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[37])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      string p2 = p + "37_";
      if(f(sparam, p2 + "00"))
        {
         i37sele = si(sub(sparam, l(p2 + "00"), 2));
         a37clr();
         if(i37atr == 1)
           {
            i36止损点数 = (int)(iATR(NULL, TF[i37sele], i37N, 0) / Point);
            otxt(p + "36_d41", is(i36止损点数));
            return;
           }
         if(i37atr == 2)
           {
            i36止盈点数 = (int)(iATR(NULL, TF[i37sele], i37N, 0) / Point);
            otxt(p + "36_d51", is(i36止盈点数));
            return;
           }
        }
      if(sparam == p2 + "point")
        {
         b37point = !b37point;
         menu37();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p + "37_N")
        {
         i37N = si(otxt(sparam));
         menu37();
         return;
        }
      if(f(sparam, p + "37_01"))
        {
         i37sele = si(sub(sparam, l(p + "37_00"), 2));
         a37clr();
         if(i37atr == 1)
           {
            i36止损点数 = (int)(iATR(NULL, TF[i37sele], i37N, 0) / Point);
            otxt(p + "36_d41", is(i36止损点数));
            return;
           }
         if(i37atr == 2)
           {
            i36止盈点数 = (int)(iATR(NULL, TF[i37sele], i37N, 0) / Point);
            otxt(p + "36_d51", is(i36止盈点数));
            return;
           }
        }
     }
  }
//
void  a37clr()
  {
   for(int i = 0; i < zs37; i++)
     {
      obg(p + "37_00" + its(i), c0);
     }
   obg(p + "37_00" + its(i37sele), c1);
  }
//系统显示37
void menu37()
  {
   int inx = 37;
   string p2 = p + "37_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   if(i37N < 1)
      i37N = 1;
   double h = gh, w = h,  x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y, w, h);  //Wingdings
   x += d(h);
   w = 3.5;
   Edit(B[inx], p2 + "point", (b37point) ? "小数" : "整数", "整数/小数切换", x, y, w, h);
   x += d(w);
   w = 8.5;
   Edit(B[inx], p2 + "m", "37 ATR振幅", "各周期振幅点数", x, y, w, h);
   y += d(h);
   x = x1;
   w = 3.5;
   Edit(B[inx], p2 + "N", is(i37N), "N根K线平均振幅", x, y, w, h, false);
   x += d(w);
   w = 10.5;
   Edit(B[inx], p2 + "pj", "根K线平均振幅", "N根K线平均振幅", x, y, w, h);
   xm(37);
   w = 7;
   for(int i = 0; i < zs37; i++)
     {
      x = x1;
      y += d(h);
      Edit(B[inx], p2 + "00" + its(i), TF_view[i] + " ATR ", "", x, y, w, h);
      ObjectSetInteger(0, p2 + "00" + its(i), OBJPROP_ALIGN, ALIGN_RIGHT);
      x += d(w);
      Edit(B[inx], p2 + "01" + its(i), (b37point) ? ds(iATR(NULL, TF[i], i37N, 0)) : is((int)(iATR(NULL, TF[i], i37N, 0) / Point)), "", x, y, w, h, false);
     }
   a37clr();
  }
//
