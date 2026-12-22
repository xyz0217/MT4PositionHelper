//+------------------------------------------------------------------+
void OCE41(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[41])
      return;
   string p2 = p + "41_";
   if(!f(sparam, p2))
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "xdd" || sparam == p2 + "dd")
        {
         B[42] = !B[42];
         menu42();
         return;
        }
      if(sparam == p2 + "移动")
        {
         b41移动 = !b41移动;
         obg(sparam, (b41移动) ? cr : c0);
         otxt(sparam, (b41移动) ? "追踪移动√" : "追踪移动×");
         return;
        }

      if(sparam == p2 + "01")
        {
         v40CalcPrice(NULL, TF[tfi], i40key);
         if(box(true, "确定要批量修改止损吗?", T40[i40key][0] + " " + ds(d40KeyPrice) + "\n范围 " + v42t()))
            v41单击修改止损止盈(true, "关键点修改止盈");
         return;
        }
      if(sparam == p2 + "02")
        {
         v40CalcPrice(NULL, TF[tfi], i40key);
         if(box(true, "确定要批量修改止盈吗?", T40[i40key][0] + " " + ds(d40KeyPrice) + "\n范围 " + v42t()))
            v41单击修改止损止盈(false, "关键点修改止损");
         return;
        }
      for(int i = 0; i < 3; i++)
        {
         if(sparam == p2 + "1" + is(i))
           {
            i41gsy = i;
            cr41();
            return;
           }
        }
      if(sparam == p2 + "err")
        {
         b41err = !b41err;
         otxt(sparam, (b41err) ? "报错信息√" : "报错信息×");
         obg(sparam, (b41err) ? c1 : c0);
       return; }
      if(f(sparam, p2 + "key"))
        {
         B[40] = !B[40];
         menu40();
        return;}
     }
  }
//+------------------------------------------------------------------+
