//
string a35txt[9];
int a35选中i;
//点击订单号后 判断结构中是否存在这个订单号
void a35tick(string ticket)
  {
   int i = 0;//定义到循环外,后续才能用
   bool a35存在 = false;
   for(i = 0; i < zs15; i++)//查找数组是否存在
     {
      if(OT[i][0] == ticket)
        {
         a35存在 = true;
         a35选中i = i;
         break;//结束循环
        }
     }
   if(a35存在)//如果存在则显示获取数据
      a35view(i);
   else
      a35add(ticket);
  }
//+------------------------------------------------------------------+
void a35add(const string ticket)
  {
   int i = 0 ;
   for(; i < zs15; i++)//查找可添加的位置
     {
      if(StringLen(OT[i][0]) < 6 && OT[i][3] != "待开仓")//if(OT[i][2] == "" && OT[i][3] != "待开仓")
        {
         i15i = i;
         新添加订单号到结构(ticket, i);
         OT[i][3] = "待平仓";
         break;//结束循环
        }
      if(i >= zs15 - 1)
         tc("订单管理数组已满,无法添加");
     }
   a35view(i);
  }
//+------------------------------------------------------------------+
void a35view(const int i)
  {
   a35txt[0] = OT[i][0];
   a35txt[1] = OT[i][4];
   a35txt[2] = OT[i][5];
   a35txt[3] = OT[i][6];
   a35txt[4] = OSL[i][2];
   a35txt[5] = OSL[i][3];
   a35txt[6] = OSL[i][4];
   a35txt[7] = OSL[i][11];
   a35txt[8] = OSL[i][1];//注释
  }
//+------------------------------------------------------------------+
void a35保存()
  {
   int i = a35选中i;
   OT[i][0] = a35txt[0];
   OT[i][4] = a35txt[1];
   OT[i][5] = a35txt[2];
   OT[i][6] =  a35txt[3];
   OSL[i][2] = a35txt[4];
   OSL[i][3] = a35txt[5];
   OSL[i][4] = a35txt[6];
   OSL[i][11] = a35txt[7];
   OSL[i][1] = a35txt[8];//注释
  }
//+------------------------------------------------------------------+
