//
bool a35止损周期修改;
bool a35止损依据修改;
int a35止损依据i;
//+------------------------------------------------------------------+
void OCE35(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[35])
      return;
   string p2 = p + "35_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "选择条件" || sparam == p2 + "周期" || sparam == p2 + "止损依据" || sparam == p2 + "序号" || sparam == p2 + "参数1")
        {
         a35止损依据修改 = true;
         obg(p2 + "止损依据", (a35止损依据修改) ? c1 : c0);
         B[40] = !B[40];//打开关键点菜单
         menu40();
         return;
        }
      if(f(sparam, p2 + "0"))
        {
         B[34] = !B[34];
         menu34();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2  + "止损注释")
        {
         a35txt[8] = otxt(sparam);
         a35保存();
         return;
        }
      //if(StringFind(sparam, p2, 0) > -1)//如果编辑包含p+15_,则执行保存
     }
  }
//+------------------------------------------------------------------+
