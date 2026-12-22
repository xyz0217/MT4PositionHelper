//+------------------------------------------------------------------+
void OCE07(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[7])
      return;
   string p2 = p + "07_";
//if(id == CHARTEVENT_OBJECT_ENDEDIT)
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(f(sparam, p2 + "sym"))
        {
         for(int i = 0; i < i07Symboltotal; i++)
            obg(p2 + "sym" + Symbol07[i], c0);
         obg(sparam, c1);
         if(B[39])
           {
            S39[i39选中] = sub(sparam, l(p2 + "sym"));
            otxt(p + "39_" + its(i39选中) + "sym", S39[i39选中]);
            B[7] = false;
            menu07();//关闭显示
           }
         return;
        }
     }
  }
//+------------------------------------------------------------------+
