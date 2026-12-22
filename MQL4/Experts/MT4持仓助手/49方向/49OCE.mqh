//关键点
void OCE49(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[49])
      return;
   string p2 = p  + "49_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      for(int i = 0; i < zs49; i++)
        {
         if(sparam == p2 + its(i) + "fx")
           {
            b49fx[i] = !b49fx[i];
            obg(sparam, (b49fx[i]) ? c1 : c0);
            otxt(sparam, (b49fx[i]) ? "√" : "×");
            return;
           }
        }
     }
  }
//+------------------------------------------------------------------+
