//
//bool B36[10];
//待设置保本
#include "36菜单.mqh"
#include "36OCE.mqh"
int i36type;
int i36止损点数;
int i36止盈点数;
double i36止损价格;
double i36止盈价格;
double i36止损金额;
double i36止盈金额;
bool b36自动止损止盈;
//fw42(fh);
void fw36(const int fh)//文件写
  {
   FileWrite(fh, i36type);
   FileWrite(fh, i36止损点数);
   FileWrite(fh, i36止盈点数);
   FileWrite(fh, i36止损价格);
   FileWrite(fh, i36止盈价格);
   FileWrite(fh, i36止损金额);
   FileWrite(fh, i36止盈金额);
   FileWrite(fh,  b36自动止损止盈);
  }
//fr42(fh);
void fr36(const int fh)//文件读
  {
   i36type = (int)(FileReadString(fh));
   i36止损点数 = (int)(FileReadString(fh));
   i36止盈点数 = (int)(FileReadString(fh));
   i36止损价格 = (double)(FileReadString(fh));
   i36止盈价格 = (double)(FileReadString(fh));
   i36止损金额 = (double)(FileReadString(fh));
   i36止盈金额 = (double)(FileReadString(fh));
   b36自动止损止盈 = sb(FileReadString(fh));
  }
//
void OnInit36()
  {
   if(!B[36])
      return;
  }
//+------------------------------------------------------------------+
void  OnTick36()
  {
   if(b36自动止损止盈)
      v36自动设置止损止盈();
  }
//+------------------------------------------------------------------+
