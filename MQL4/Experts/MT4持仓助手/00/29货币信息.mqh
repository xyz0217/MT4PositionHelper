//
bool B29[10];
//
//void OnInit29()
//  {
//   if(!B[29])
//      return;
//
//  }
////+------------------------------------------------------------------+
//void  OnTick29()
//  {
//
//  }
////+------------------------------------------------------------------+
//void OCE29(const int id, const long & lparam, const double & dparam, const string & sparam)
//  {
//   if(!B[29])
//      return;
//   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
//     {
//      string p2 = p + "29_";
//      if(sparam == p2 + "00")
//        {
//
//        }
//     }
//  }
//系统显示29
void menu29()
  {
   int inx = 29;
   string p2 = p + "29_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 9, h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", X[inx], Y[inx],  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "29开仓依据", "29开仓依据", X[inx] + d(h), Y[inx], w - h, h);
   y += d(h);
   xm(29);
   Edit(B[inx], p2 + "00", "现阴阳", "根据前一根K线是阴线或者阳线来开仓", x, y, w, h);
   obg(p2 + "00", (B29[0] ? c1 : c0));
   x += d(w);
//w = 6;
   Edit(B[inx], p2 + "01", "前阴阳", "根据当前K线是阴线或者阳线来开仓", x, y, w, h);
   x = x1;
   y += d(h);
   Edit(B[inx], p2 + "02", "破前K高多", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "03", "破前K低空", "", x, y, w, h);
   x = x1;
   y += d(h);
   Edit(B[inx], p2 + "10", "均线上多下空", "", x, y, w, h);
   y += d(h);//位置不佳,但是胜率应该高.
   Edit(B[inx], p2 + "30", "历史重现", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "40", "分型", "回调0.618开仓", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "50", "震荡", "低多高空", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "60", "一线开", "一线开", x, y, w, h);
  }
//+------------------------------------------------------------------+
