//
int zs45; //之前的订单总数
int zs45w = 10;
string s45arr[][5];
#include "45OCE.mqh"
#include "45菜单.mqh"
#include "45函数.mqh"
//
void OnTick45()
  {
   if(zs45 != OrdersTotal())
     {
      v45订单删存();//如果订单改变
      zs45 = OrdersTotal();
      ArrayResize(s45arr, zs45);
      v45添加订单();
      if(B[45])
        {
         del(p + "45_");
         menu45();
        }
     }
  }
//+------------------------------------------------------------------+
