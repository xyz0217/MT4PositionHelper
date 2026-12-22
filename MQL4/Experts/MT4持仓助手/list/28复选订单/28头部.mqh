//
#define zs28 10 //主菜单数量
int a28订单号[zs28];
int v28ticket;//选中的订单号用于鼠标设置止盈止损
#include "28菜单.mqh"
#include "28函数.mqh"
//图表事件
void OCE28(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[28])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)
     {
      string p2 = p  + "28_";
      if(f(sparam, p2 + "fx")) //选取订单号
        {
         int  ticket = (int)StringSubstr(sparam, l(p2 + "fx"), 9); //从前置长度开始取订单号
         b = a28存在号((int)ticket);
         if(b)
            a28删除号((int)ticket);
         else
            a28复选号((int)ticket);
         obg(sparam, !b ? c1 : c0);
         otxt(sparam, (!b) ? "√" : "×");
         return;
        }
      if(sparam == p2 + "s")//刷新
        {
         del(p2);
         menu28();
         return;
         return;
        }
     }
  }
//+------------------------------------------------------------------+
