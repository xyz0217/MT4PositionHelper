//
void OCE24(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[24])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      string p2 = p + "24_";
      if(f(sparam, p2 + "line")) //点击线色
        {
         lli = (int)sub(sparam, l(p2 + "line"), 2);
         otxt(p2 + "状态栏", "选择" + ltxt[lli] + "颜色与线形"); //修改状态栏
         b线型 = true;
         B[19] = true;
         menu19();
         otxt(p + "19_状态栏", "选择" + ltxt[lli] + "颜色"); //修改状态栏
         B[21] = true;
         menu21();
         otxt(p + "21_状态栏", "[" + ltxt[lli] + "]"); //修改状态栏
         ObjectSetInteger(0, p + "21_样线", OBJPROP_STYLE, ls[lli]);
         return;
        }
     }
  }
//+------------------------------------------------------------------+
