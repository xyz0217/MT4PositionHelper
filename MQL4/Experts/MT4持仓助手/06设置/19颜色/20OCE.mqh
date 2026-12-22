//
void OCE20(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[20])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      string p2 = p + "20_";
      if(f(sparam, p2 + "clr")) //点击线色
        {
         cci = (int)sub(sparam, l(p2 + "clr"), 2);
         otxt(p2 + "状态栏", "选择" + cctxt[cci] + "颜色"); //修改状态栏
         B[19] = true;
         b线型 = false;
         menu19();
         otxt(p + "19_状态栏", "选择" + cctxt[cci] + "颜色"); //修改状态栏
         return;
        }
      if(sparam == p2 + "恢复默认")
        {
         c1 = C'189,189,199';//按下颜色
         c0 = C'229,229,237';//没按下颜色
         clrm = C'200,200,200'; //标题颜色
         clrt = clrBlack;//字色
         clre = clrLightGray;//编辑框
         clrbk = clrNONE;//边框颜色
         redraw_submenu();//
        }
     }
  }
//+------------------------------------------------------------------+
