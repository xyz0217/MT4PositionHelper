//
void OCE45(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[45])
      return;
   string p2 = p + "45_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "review")
        {
         del(p2);
         menu45();
        }
      if(sparam == p2 + "del")
        {
         if(!box(true, "确定要删除全部注释吗?", "删除全部注释!"))
            return;
         for(int i = 0; i < zs45; i++)
            s45arr[i][0] = "";
         v45订单删存();//如果订单改变
         zs45 = OrdersTotal();
         ArrayResize(s45arr, zs45);
         v45添加订单();
         menu45();
         return;
        }
      for(int i = 0; i < zs45; i++)
        {
         if(f(sparam, p2 + its(i) + "0"))
            otxt(p2 + "06",  s45arr[i][4]);
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      for(int i = 0; i < zs45; i++)
        {
         if(sparam == p2 + its(i) + "04")
            s45arr[i][4] = otxt(sparam);
        }
      if(sparam == p2 + "05")
        {
         zs45w = si(otxt(sparam));
         menu45();
        }
     }
  }
//
