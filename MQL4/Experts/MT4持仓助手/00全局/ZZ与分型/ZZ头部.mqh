//临时数组
double T[10];//临时数组
//GetFHarr(T, 3,NULL,0);//上分型数组获取
//GetFLarr(T, 3,NULL,0);//下
//GetFFHLarr(T, 4);//全数组 排除重复
//GetZZarr(T, 3,symbol,timeframe,12);
//GetZZarr(T, 3,NULL,0);//ZZ 数组名 数量
//GetZZUParr(T, 10,NULL,0);//上ZZ 数组名 数量
//GetZZDNarr(T, 10,NULL,0);//下ZZ 数组名 数量
//GetZZsut(ZZ, 5); //读取ZZ结构内容
//t1 = ZZ[1].t;//ZZ结构的运用
//p1 = ZZ[1].p;
//+------------------------------------------------------------------+
#include "ZZ结构.mqh"//包含价格时间位置 绘图用.
#include "ZZ数组.mqh"//只包含价格
#include "FF数组.mqh"
#include "FF结构.mqh"
#include "Get_FF.mqh"//单个的 待取代
#include "Get_ZZ.mqh"//单个的 待取代
//+------------------------------------------------------------------+
