//+------------------------------------------------------------------+
void OCE39(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[39])
      return;
   string p2 = p + "39_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "倒计时")
        {
         a39time = 0;
         return;
        }
      for(int i = 0; i < zs39; i++)
        {
         if(sparam == p2 + its(i) + "sym")
           {
            i39选中 = i;
            B[07] = !B[07];
            menu07();
            return;
           }
         int j = 1;
         if(sparam == p2 + its(i) + its(j))
           {
            D39[i][j] = !D39[i][j];
            obb(sparam, D39[i][j]);
            return;
           }
         j = 2;
         if(sparam == p2 + its(i) + its(j))
           {
            D39[i][j] = !D39[i][j];
            obb(sparam, D39[i][j]);
            return;
           }
         j = 4;
         if(sparam == p2 + its(i) + its(j))
           {
            D39[i][j] = !D39[i][j];
            obb(sparam, D39[i][j]);
            return;
           }
         j = 5;
         if(sparam == p2 + its(i) + its(j))
           {
            D39[i][j] = !D39[i][j];
            obb(sparam, D39[i][j]);
            return;
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p2 + "间隔")
         i39间隔 = si(otxt(sparam));
      for(int i = 0; i < zs39; i++)
        {
         if(sparam == p2 + its(i) + "00")
            D39[i][0] = sd(otxt(sparam));
         if(sparam == p2 + its(i) + "03")
            D39[i][3] = sd(otxt(sparam));
        }
     }
  }
//+------------------------------------------------------------------+
