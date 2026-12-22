//
void  OnTick23()
  {
   for(int i = 0; i < zs23; i++)
     {
      if(I23[i][3] == 1 || I23[i][6] == 1) //提醒与启用
        {
         if(l(s23sym[i]) < 3)
            s23sym[i] = Symbol();
         double price = v40CalcPrice(s23sym[i], TF[I23[i][0]], I23[i][2], I23[i][1]);
         if(穿越1分钟(s23sym[i], price))//周期 关键点 参数
           {
            s = T40[I23[i][2]][0];
            if(I23[i][3] == 1 && TimeLocal() > a23time[i]) //提醒
               a23发送信息时间(i, "到达 " + s);
            if(I23[i][6] == 0)
               continue;
            I23[i][6] = 0;//启动按钮复位
            obb(p + "23_" + its(i) + "06", I23[i][6]);
            if(I23[i][5] == 0)//平仓
               v23close(i,  s + "平仓");
            if(I23[i][5] == 1 && Bid > price) //开多
               kaichang(true, s + "开多", d23lot[i]);
            if(I23[i][5] == 2 && Bid < price) //开空
               kaichang(false, s + "开空", d23lot[i]);
           }
        }
     }
  }
void a23发送信息时间(int i, string txt)
  {
   a23time[i] = TimeLocal() + I23[i][4] * 60; //秒
   SendInfo(Symbol() + " " + txt);
  }
//+------------------------------------------------------------------+
