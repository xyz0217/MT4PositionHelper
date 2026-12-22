//
#define zs11 6
bool B11[zs11]; //常用显示
int a1103Levels = 2;//上下数量
int a1103整数 = 5; //整数
int a1103指数 = 4; //几个0?
int i11h = 1;//几小时竖线
double a11多单均价;
double a11空单均价;
//参数保存在27
#include "11菜单.mqh"
#include "11OCE.mqh"
#include "11函数\持仓单位置画箭头.mqh"
#include "11函数\历史订单复盘显示.mqh"
#include "11函数\四价与小时线.mqh"
#include "11函数\均价线.mqh"
#include "27画线\27头部.mqh"
//初始化读取变量
void OnInit11()
  {
   if(B[11])
     {
      a11多单均价 = buyAvgPrice();
      a11空单均价 = sellAvgPrice();
     }
   if(i11h == 0)
      i11h = 1;
  }
//新报价
void OnTick11()
  {
   if(OrdersTotal() > 0)
     {
      if(B11[4])
         v1104多单均价线();
      if(B11[5])
         v1105空单均价线();
     }
  }
//+------------------------------------------------------------------+
