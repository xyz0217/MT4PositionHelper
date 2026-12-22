//
double d10净值大于;
double d10净值小于;
double d10盈利大于;
double d10盈利小于;
double d10单大于限额;
double d10单小于限额;
bool b10启动净值大于;
bool b10启动净值小于;
bool b10启用盈利大于;
bool b10启用盈利小于;
bool b10启动单盈利大于;
bool b10启动单盈利小于;
bool b10净值大于ok;
bool b10净值小于ok;
bool b10盈利大于ok;
bool b10盈利小于ok;
bool b101;//全平仓
bool b102;//删挂单
bool b103 = true;//重复执行
bool b105 = true;//弹窗提醒
bool b10单发送提醒 = true;
bool b10单执行平仓;
double a10w = 7;//临时变量
bool b10大于范围;
bool b10小于范围;
string s10大于范围;
string s10小于范围;
#include "10OnTick执行.mqh"
#include "10OCE.mqh"
#include "10菜单.mqh"
//fw42(fh);
void fw10(const int fh)//文件写
  {
   FileWrite(fh, d10净值大于);
   FileWrite(fh, d10净值小于);
   FileWrite(fh, d10盈利大于);
   FileWrite(fh, d10盈利小于);
   FileWrite(fh, d10单大于限额);
   FileWrite(fh, d10单小于限额);
   FileWrite(fh, b10启动净值大于);
   FileWrite(fh, b10启动净值小于);
   FileWrite(fh, b10启用盈利大于);
   FileWrite(fh, b10启用盈利小于);
   FileWrite(fh, b10启动单盈利大于);
   FileWrite(fh, b10启动单盈利小于);
   FileWrite(fh, b10净值大于ok);
   FileWrite(fh, b10净值小于ok);
   FileWrite(fh, b10盈利大于ok);
   FileWrite(fh, b10盈利小于ok);
   FileWrite(fh, b101);
   FileWrite(fh, b102);
   FileWrite(fh, b103);
   FileWrite(fh, b105);
   FileWrite(fh, b10单发送提醒);
   FileWrite(fh, b10单执行平仓);
  }
//fr42(fh);
void fr10(const int fh)//文件读
  {
   d10净值大于 = (double)(FileReadString(fh));
   d10净值小于 = (double)(FileReadString(fh));
   d10盈利大于 = (double)(FileReadString(fh));
   d10盈利小于 = (double)(FileReadString(fh));
   d10单大于限额 = (double)(FileReadString(fh));
   d10单小于限额 = (double)(FileReadString(fh));
   b10启动净值大于 = sb(FileReadString(fh));
   b10启动净值小于 = sb(FileReadString(fh));
   b10启用盈利大于 = sb(FileReadString(fh));
   b10启用盈利小于 = sb(FileReadString(fh));
   b10启动单盈利大于 = sb(FileReadString(fh));
   b10启动单盈利小于 = sb(FileReadString(fh));
   b10净值大于ok = sb(FileReadString(fh));
   b10净值小于ok = sb(FileReadString(fh));
   b10盈利大于ok = sb(FileReadString(fh));
   b10盈利小于ok = sb(FileReadString(fh));
   b101 = sb(FileReadString(fh));
   b102 = sb(FileReadString(fh));
   b103 = sb(FileReadString(fh));
   b105 = sb(FileReadString(fh));
   b10单发送提醒 = sb(FileReadString(fh));
   b10单执行平仓 = sb(FileReadString(fh));
  }
//
void OnInit10()
  {
   s = DoubleToStr(AccountInfoDouble(ACCOUNT_BALANCE), 2);
   a10w = StringLen(s) * 0.9;
  }
//
