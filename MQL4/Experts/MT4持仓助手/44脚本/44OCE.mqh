//
void OCE44(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[44])
      return;
   string p2 = p + "44_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "00")
        {
         Print("全局变量总数:", GlobalVariablesTotal());
         for(int i = GlobalVariablesTotal() - 1; i >= 0; i--)
            Print("全局变量列表 ", i, ".名称:", GlobalVariableName(i), " 值:", GlobalVariableGet(GlobalVariableName(i)), " 上次访问时间 ", GlobalVariableTime(GlobalVariableName(i)));
        }
      if(sparam == p2 + "01")
         v44K线回调();
      if(sparam == p2 + "01b")
         GlobalVariablesDeleteAll();
      if(sparam == p2 + "02")
         v44FF多空幅度统计();
      if(sparam == p2 + "03")
         v44ZZ多空幅度统计();
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p2 + "dep")
         i44dep = si(otxt(p2 + "dep"));
     }
  }
//
