#define  zs40 28 //关键点数量
//bool b40移动止损;
bool b40view;//显示线
bool b40bg;//背景前景
double d40HT = 0.618;
int i40MA = 15;//均线深度
ENUM_APPLIED_PRICE i40PRICE = PRICE_CLOSE; //依据 均线使用价格
ENUM_MA_METHOD i40METHOD = MODE_SMA; //依据 均线平滑类型
int i40KN = 1;//K线深度
int i40bias = 0; //偏移点数 正负
int i40ZZdep = 12;//zz深度
int i40key;//序列号
double d40KeyPrice = -1;//关键价
//fw42(fh);
void fw40(const int fh)//文件写
  {
   FileWrite(fh, b40view);
   FileWrite(fh, b40bg);
   FileWrite(fh, d40HT);
   FileWrite(fh, i40MA);
   FileWrite(fh, i40PRICE);
   FileWrite(fh, i40METHOD);
   FileWrite(fh, i40KN);
   FileWrite(fh, i40bias);
   FileWrite(fh, i40ZZdep);
   FileWrite(fh, i40key);
//41
   FileWrite(fh, i41gsy);
   FileWrite(fh, b41err);
   FileWrite(fh, b41移动);
  }
//fr42(fh);
void fr40(const int fh)//文件读
  {
   b40view = sb(FileReadString(fh));
   b40bg = sb(FileReadString(fh));
   d40HT = (double)FileReadString(fh);
   i40MA = (int)(FileReadString(fh));
   i40PRICE = (ENUM_APPLIED_PRICE)(FileReadString(fh));
   i40METHOD = (ENUM_MA_METHOD)(FileReadString(fh));
   i40KN = (int)(FileReadString(fh));
   i40bias = (int)(FileReadString(fh));
   i40ZZdep = (int)(FileReadString(fh));
   i40key = (int)(FileReadString(fh));
//41
   i41gsy = (int)(FileReadString(fh));
   b41err = sb(FileReadString(fh));
   b41移动 = sb(FileReadString(fh));
  }
string T40[zs40][2] =//T40[i40key][0]
  {
     {"均线", "均线"}, {"SAR", "前一根K线的SAR"},
     {"微高均", "微小的止损间距"}, {"微低均", "微小的止损间距"},
     {"K线前高", "K线前高"}, {"K线前低", "K线前低"},
     {"前开盘价", "前开盘价"}, {"前收盘价", "前收盘价"},
     {"上整数", "上整数"}, {"下整数", "下整数"},
     {"上ZZ", "前上ZigZag"}, {"下ZZ", "前下ZigZag"},
     {"上FF", "前上分型"}, {"下FF", "前下分型"},
     {"zz上尖差", "前zz上尖差"}, {"zz下尖差", "前zz下尖差"},
     {"zz涨幅", "前zz涨幅"}, {"zz跌幅", "前zz跌幅"},
     {"ff上尖差", "前ff上尖差"}, {"ff下尖差", "前ff下尖差"},
     {"ff涨幅", "ff涨幅"}, {"ff跌幅", "ff跌幅"},
     {"zz回调", "zz回调"}, {"ff回调", "ff回调"},
     {"K线回调", "应用于大周期时间框架\n基于前一根K线的回调"},
     {"趋势线", "以手工画趋势线\n最接近当前价格的线为准"},
     {"多单均价", "以当前图表货币的多单平均价位置"},
     {"空单均价", "以当前图表货币的空单平均价位置"},
  };
#include "40OCE.mqh"
#include "40函数.mqh"
#include "40菜单.mqh"
void OnInit40()
  {
   b40view = (bool)GlobalVariableGet(p + "b40view");
   i40key = (int)GlobalVariableGet(p + "i40key");
   i40METHOD = (ENUM_MA_METHOD)GlobalVariableGet(p + "i40METHOD");
   i40PRICE = (ENUM_APPLIED_PRICE)GlobalVariableGet(p + "i40PRICE");
   i40MA = (int)GlobalVariableGet(p + "i40MA");
   if(d40HT == 0)
      d40HT = 0.618;
   if(i40MA == 0)
      i40MA = 15;
   if(i40ZZdep == 0)
      i40ZZdep = 12;
   if(i40KN == 0)
      i40KN = 1;
  }
//+------------------------------------------------------------------+
void  OnDeinit40()
  {
   GlobalVariableSet(p + "i40TF", TF[tfi]);
   GlobalVariableSet(p + "i40MA", i40MA);
   GlobalVariableSet(p + "i40key", i40key);
   GlobalVariableSet(p + "i40METHOD", i40METHOD);
   GlobalVariableSet(p + "i40PRICE", i40PRICE);
   GlobalVariableSet(p + "b40view", b40view);
  }
//+------------------------------------------------------------------+
void  OnTick40()
  {
   if(b40view)
      v40viewline();
  }
//+------------------------------------------------------------------+
