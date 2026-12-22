//+------------------------------------------------------------------+
void OCE23(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[23])
      return;
   string p2 = p + "23_";
   if(!f(sparam, p2))
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//
     {
      if(sparam == p2 + "提醒")//全选
        {
         b = I23[0][3];
         for(int i = 0; i < zs23; i++)
           {
            I23[i][3] = !b;
            obb(p2 + its(i) + "03", I23[i][3]);
           }
         return;
        }
      if(sparam == p2 + "隔")
        {
         for(int i = 0; i < zs23; i++)
           {
            I23[i][4] = I23[0][4];
            otxt(p2 + its(i) + "04", is(I23[i][4]));
           }
         return;
        }
      for(int i = 0; i < zs23; i++)//行
        {
         if(sparam == p2 + its(i) + "sym")
           {
            s23sym[i] = Symbol();
            otxt(sparam, s23sym[i]);
            return;
           }
         for(int i2 = 0; i2 < 9; i2++)//列
           {
            if(sparam == p2 + its(i) + its(i2))
              {
               if(i2 == 1 || i2 == 4)
                  continue;
               if(i2 == 0)
                 {
                  I23[i][i2]++;
                  if(I23[i][i2] > 9)
                     I23[i][i2] = 0;
                  otxt(sparam, TF_view[I23[i][i2]]);
                  return;
                 }
               if(i2 == 2)//关键点
                 {
                  obg(p2 + its(i23选中) + its(i2), c0);
                  i23选中 = i;
                  obg(sparam, c1);
                  B[40] = true;
                  menu40();
                  return;
                 }
               if(i2 == 3)//提醒
                 {
                  I23[i][i2] = !(bool)I23[i][i2];
                  obg(sparam, (I23[i][i2]) ? c1 : c0);
                  return;
                 }
               if(i2 == 5)//操作
                 {
                  I23[i][i2]++;
                  if(I23[i][i2] > 2)
                     I23[i][i2] = 0;
                  otxt(sparam, v23操作(I23[i][i2]));
                  v23隐藏(i);
                  return;
                 }
               if(i2 == 6)//提醒
                 {
                  I23[i][i2] = !(bool)I23[i][i2];
                  otxt(sparam, (I23[i][i2]) ? "启动√" : "启动×");
                  obg(sparam, (I23[i][i2]) ? c1 : c0);
                  return;
                 }
               if(i2 == 7 || i2 == 8) //平仓范围
                 {
                  i23选范围 = i;
                  B[42] = !B[42];
                  menu42();
                  return;
                 }
              }
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//
     {
      for(int i = 0; i < zs23; i++)
        {
         if(sparam == p2 + its(i) + "01")
           {
            I23[i][1] = si(otxt(sparam));
            return;
           }
         if(sparam == p2 + its(i) + "04")
           {
            I23[i][4] = si(otxt(sparam));
            return;
           }
         if(sparam == p2 + its(i) + "09")
           {
            d23lot[i] = sd(otxt(sparam));
            if(d23lot[i] < 0.01)
               d23lot[i] = 0.01;
            return;
           }
        }
     }
  }
//+------------------------------------------------------------------+
