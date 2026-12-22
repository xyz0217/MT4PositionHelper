//
//int zs46; //之前的订单总数
#define zs46 10 //主菜单数量
int arr46[zs46][5];
datetime t46[zs46];//重复提醒时间限制
string s46t[zs46] = {" ", " ", " ", " ", " ", " "}; //名称
string sym46[zs46];
int edit46=10;
#include "46OCE.mqh"
#include "46菜单.mqh"
#include "46函数.mqh"
void fw46(const int fh)
  {
//FileWrite(fh, zs46w);
//for(int i = 0; i < zs46; i++)
//  {
//   for(int j = 0; j < 5; j++)
//      FileWrite(fh, s46arr[i][j]);
//  }
  }
//
void fr46(const int fh)
  {
//zs46w = (int)(FileReadString(fh));
//if(zs46w < 4)
//   zs46w = 4;
//if(zs46w > 30)
//   zs46w = 30;
//zs46 = OrdersTotal();
//ArrayResize(s46arr, zs46);
//for(int i = 0; i < zs46; i++)
//  {
//   for(int j = 0; j < 5; j++)
//      s46arr[i][j] = FileReadString(fh);
//  }
  }
//
void OnTick46()
  {
  //穿越1分钟(const string symbol, const double price);
  }
//+------------------------------------------------------------------+
