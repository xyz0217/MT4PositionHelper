//常用与系统显示菜单逻辑函数
void OCE11(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[11])
      return;
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //编辑框
     {
      if(sparam == p + "11_h")
        {
         i11h = (int)StringToInteger(ObjectGetString(0,  p + "11_h", OBJPROP_TEXT));
         if(i11h < 1)
            i11h = 1;
         return;
        }
      if(sparam == p + "11_03数量")
        {
         a1103Levels = si(otxt(sparam));
         otxt(sparam, is(a1103Levels));
         a11整数线();
         return;
        }
      if(sparam == p + "11_03整数")
        {
         a1103整数 = si(otxt(sparam));
         otxt(sparam, is(a1103整数));
         a11整数线();
         return;
        }
      if(sparam == p + "11_03指数")
        {
         a1103指数 = si(otxt(sparam));
         otxt(sparam, is(a1103指数));
         a11整数线();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p + "11_00")//清屏
        {
         ObjectsDeleteAll(0,p);//删除所有包含此物件前缀名的对象 与指标有冲突 临时禁用
         redraw_submenu();
         return;
        }
      for(int i = 1; i < zs11; i++)
        {
         if(sparam == p + "11_" + its(i)) //如果是菜单项
           {
            view_bool(i, B11, sparam);
            if(i == 1)
               昨日四价(B11[i]);
            if(i == 2)//整点竖线
               obj_vline(B11[i]);
            if(i == 3)//整竖线
               a11整数线();
            if(i == 4)
              {
               a11多单均价 = buyAvgPrice();
               v1104多单均价线();
               otxt(sparam + "edit", ds(a11多单均价));
               return;
              }
            if(i == 5)
              {
               a11空单均价 = sellAvgPrice();
               v1105空单均价线();
               otxt(sparam + "edit", ds(a11空单均价));
               return;
              }
            return;
           }
        }
     }
  }
//+------------------------------------------------------------------+
void v11cr()
  {
   for(int i = 1; i < zs11; i++)
     {
      obg(p + "11_" + its(i), B11[i] ? c1 : c0);
     }
  }
//+------------------------------------------------------------------+
