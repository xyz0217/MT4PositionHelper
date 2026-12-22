//通用条件ot[zs15];
#define zs15 50 //订单管理数量 最多1000个.
#define lieshu 21 //列数
string OT[zs15][lieshu];
string OO[zs15][lieshu];
string OSL[zs15][lieshu];
string OTP[zs15][lieshu];
#define zs15a 14 //通用条件
#define zs15b 17 //开仓条件
#define zs15c 13 //止损条件
#define zs15d 13 //止盈条件
string s15edit1[zs15a];
string s15edit2[zs15b];
string s15edit3[zs15c];
string s15edit4[zs15d];
int i15开仓依据i;
int i15止损依据i;
int i15止盈依据i;
bool b15开仓依据;//选择
bool b15止损依据;
bool b15止盈依据;
bool b15开仓周期开关;//选择
bool b15止损周期开关;
bool b15止盈周期开关;
bool b15view = true;
int i15i = 0;//结构中的序号
int i15Ticket;//选中的订单号
#include "15菜单.mqh"
#include "15OCE.mqh"
#include "15添加显示保存.mqh"
#include "15文件保存历史订单.mqh"
#include "15文件读写.mqh"
#include "15执行函数.mqh"
#include "15转数组清理总数.mqh"
#include "15开仓.mqh"
