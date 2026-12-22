//
//#define zs25 10
//bool B25[zs25];
int i25ws = 5;
int i25hs = 10;
int tickbid[15];
int tickask[15];
double d25tick;
double d25tick2;
void  OnTick25()
  {
   if(!B[25])
      return;
   for(int i = 0; i < i25hs - 1; i++)
     {
      tickbid[i] = tickbid[i + 1];
      tickask[i] = tickask[i + 1];
     }
   tickbid[i25hs - 1] = (int)round((Bid - d25tick) / Point());
   tickask[i25hs - 1] = (int)round((Ask - d25tick2) / Point());
   if(d25tick == 0)
      tickbid[i25hs - 1] = 0;
   if(d25tick2 == 0)
      tickask[i25hs - 1] = 0;
   d25tick = Bid;
   d25tick2 = Ask;
   for(int i = 0; i < i25hs; i++)
     {
      otxt(p + "25_" + "ask" + is(i), is(tickask[i]));
      otxt(p + "25_" + "bid" + is(i), is(tickbid[i]));
     }
  }
//
void OCE25(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[25])
      return;
   string p2 = p + "25_";
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      //if(sparam == p2 + "00")
      //  {
      //  }
      //for(int i = 0; i < 15; i++)
      //  {
      //   if(sparam == p + "25_" + its(i)) //如果是菜单项
      //     {
      //      view_bool(i, B25, sparam);
      //      if(i == 1)
      //         Print("");
      //     }
      //  }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2 + "w")
        {
         i25ws = StrToInteger(otxt(sparam));
         if(i25ws < 2)
            i25ws = 2;
         menu25();
         return;
        }
      if(sparam == p2 + "h")
        {
         i25hs = StrToInteger(otxt(sparam));
         if(i25hs < 1)
            i25hs = 1;
         ArrayResize(tickbid, i25hs);
         ArrayResize(tickask, i25hs);
         ObjectsDeleteAll(0, p2);
         menu25();
         return;
        }
     }
  }
//列表拖动时刷新数据需要优化
void menu25()
  {
   int inx = 25;
   string p2 = p  + "25_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6,h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   w = i25ws * 2 - 2;
   Edit(B[inx], p2 + "m", "增减点数", "", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   w = i25ws;
   x = x1;
   y += d(h);
   Edit(B[inx], p2 + "h", is(i25hs), "行数", x, y, w, h, false);
   x += d(w);
   Edit(B[inx], p2 + "w", is(i25ws), "宽度", x, y, w, h, false);
   x = x1;
   y += d(h);
   Edit(B[inx], p2 + "Ask", "Ask", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "Bid", "Bid", "", x, y, w, h);
   x = x1;
   y += d(h);
   for(int i = 0; i < i25hs; i++)
     {
      Edit(B[inx], p2 + "ask" + is(i), is(tickask[i]), "Ask", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "bid" + is(i), is(tickbid[i]), "Bid", x, y, w, h);
      x = x1;
      y += d(h);
     }
  }

//+------------------------------------------------------------------+
