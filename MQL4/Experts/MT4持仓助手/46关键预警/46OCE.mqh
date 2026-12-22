//
void OCE46(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[46])
      return;
   string p2 = p + "46_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      for(int i = 0; i < zs46; i++)
        {
         if(sparam == p2 + its(i) + "01")
           {
            arr46[i][1] = !(bool)arr46[i][1];
            obb(sparam, arr46[i][1]);
            otxt(sparam, "提醒" + bx(arr46[i][1]));
           }
         if(sparam == p2 + its(i) + "02")
           {
            arr46[i][2] = !(bool)arr46[i][2];
            obb(sparam, arr46[i][2]);
            otxt(sparam, "开多" + bx(arr46[i][2]));
           }
         if(sparam == p2 + its(i) + "03")
           {
            arr46[i][3] = !(bool)arr46[i][3];
            obb(sparam, arr46[i][3]);
            otxt(sparam, "开空" + bx(arr46[i][3]));
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      for(int i = 0; i < zs46; i++)
        {
         if(sparam == p2 + its(i) + "00")
            arr46[i][0] = si(otxt(sparam));
        }
     }
  }
//
