//
string  SLObjName = "";//趋势线对象名
input ENUM_MA_METHOD i07METHOD = MODE_SMA; //依据 均线平滑类型
input ENUM_APPLIED_PRICE i07PRICE = PRICE_CLOSE; //依据 均线使用价格
int i07MA = 60;//均线深度
int i07KN = 1;//K线深度
int i07bias = 0; //偏移点数 正负
int i07ZZstart = 1;//zz起点
int i07ZZdep = 12;//zz深度
int i07fix = 1000;//固定点数
int i07接近点数 = 200;//接近点数
int G_keyi;//依据序列号全局
string v07state;//显示状态栏
#define  gjdzs 20 //数量
string MesgText;
double KeyPrice = -1;//关键价
#include <我的库\Get_ZZ.mqh>
#include <我的库\Get_FF.mqh>
#include "07OCE.mqh"
#include "07结构_关键点.mqh"
//+------------------------------------------------------------------+
void menu07()
  {
   int inx = 7;
   string p2 = p + "07_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double x = X[inx], x1 = x, y = Y[inx], h = gh, w = 5;
   Edit(B[inx], p2 + "x", "r", "关闭", x, y, h, h);
   x += d(h);
   w = 15;
   Edit(B[inx], p2 + "m", "关键点", "标题可拖动", x, y, w, h);
   y += d(h);
   x = x1;
   w = 4.5;
//Edit(B[inx], p2 + "挂单", "挂单", "根据关键点挂单", x, y, w, h);
//x += d(w);
   Edit(B[inx], p2 + "挂多", "挂多", "根据关键点挂多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "挂空", "挂空", "根据关键点挂空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "追单", "追单", "突破后按当前趋势方向下单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "截单", "截单", "到阻力位后逆向下单", x, y, w, h);
   y += d(h);
   x = x1;
   w = 3;
//
   Edit(B[inx], p2 + "tf", TF_view[G_TFi], "基于此周期", x, y, w, h); //"N"
   obg(p2 + "tf", (B[2]) ? c1 : c0);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "序号i", is(G_keyi), "依据序号i", x, y, w, h);
   xm(inx);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "p", ds(KeyPrice), "价格,可复制粘贴,不可修改\n用于手工修改止盈止损价", x, y, w, h, false);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "view", "显示线", "显示关键价格线", x, y, w, h);//"N"
   obg(p2 + "view", (b08viewline) ? c1 : c0);
   x = x + d(w);
   w = 2;
   Edit(B[inx],  p2 + "clr", "", "选择颜色与线型", x, y,  w, h);
   obg(p2 + "clr", lc[1]);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "偏移点数标题", "偏移点数", "参数设置应用于所有依据\n偏移点数:整数点数\n上下偏移可用负值", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "bias", is(i07bias), "参数设置应用于所有依据\n偏移点数:整数点数\n上下偏移可用负值", x, y, w, h, false);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "接近点数 ", "接近点数", "默认接近点数\n仅用于程序中选定接近点数时\n暂时无用可忽视", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "接近点数", is(i07接近点数), "默认接近点数\n仅用于程序中选定接近点数时\n暂时无用可忽视", x, y, w, h, false);
   x = x1;
   y += d(h);
   w = 7;
   Edit(B[inx], p2 + "00", "固定幅度", "固定幅度可用负数增减\n整数点数\n基于前一个ZigZag起点", x1, y, w, h);
//w = 4;
   Edit(B[inx], p2 + "fix", is(i07fix), "固定幅度\n整数点数\n基于前一个ZigZag起点", x1 + d(7), y, w, h, false);
   y += d(h);
   w = 2;
   Edit(B[inx], p2 + "MA", is(i07MA), "均线周期\nN根K线平均数\n按F7设置其他均线参数", x1, y, w, h, false);
   w = 5;
   Edit(B[inx], p2 + "01", "均线", "按F7设置其他均线参数", x1 + d(2), y, w, h);
   x += d(w);
   w = 7;
   Edit(B[inx],  p2 + "02", "SAR指标", "抛物线指标默认参数", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "03", "微高均", "微小的止损间距", x1, y, w, h);
   Edit(B[inx],  p2 + "04", "微低均", "微小的止损间距", x1 + d(w), y, w, h);
   y += d(h);
   w = 2;
   Edit(B[inx], p2 + "KN", is(i07KN), "前N根K线的最高价或最低价\nN根K线的高点或低点\n默认为1", x1, y, w, h, false);
   w = 6.5;
   Edit(B[inx], p2 + "05", "根K线前高", "前N根K线的最高价", x1 + d(2), y, w, h);
   w = 5.5;
   Edit(B[inx],  p2 + "06", "K线前低", "前N根K线的最低价", x1 + d(8.5), y, w, h);
   y += d(h);
   w = 7;
   Edit(B[inx], p2 + "07", "前开盘价", "前一个K线的开盘价", x1, y, w, h);
   Edit(B[inx],  p2 + "08", "前收盘价", "前一个K线的收盘价", x1 + d(w), y, w, h);
   y += d(h);
   x = x1;
   w = 4.5;
   Edit(B[inx], p2 + "zz深度", "zz深度", "ZigZag深度主参数默认12", x, y, w, h);
   x += d(w);
   w = 2.5;
   Edit(B[inx], p2 + "ZZdep", is(i07ZZdep), "ZigZag深度主参数默认12", x, y, w, h, false);
   x += d(w);
   w = 4.5;
   Edit(B[inx],  p2 + "zz起点", "zz起点", "ZigZag尖峰值\n倒数第几个开始\n序列从0开始\n0表示倒数第1个", x, y, w, h);
   x += d(w);
   w = 2.5;
   Edit(B[inx],  p2 + "ZZstart", is(i07ZZstart), "ZigZag尖峰值\n倒数第几个开始\n序列从0开始\n0表示倒数第1个", x, y, w, h, false);
   w = 7;
   y += d(h);
   Edit(B[inx], p2 + "15", "前ZigZag", "前的ZigZag值,基于zz起点", x1, y, w, h);
   Edit(B[inx],  p2 + "16", "前分型", "前面倒数第一个分型值", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "09", "zz尖尖差", "前两个ZigZag尖尖惯性延续\n基于前一个ZigZag起点", x1, y, w, h);
   Edit(B[inx],  p2 + "10", "zz等幅度", "前两个ZigZag上下落差惯性延续\n基于前一个ZigZag起点", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "11", "分型前高", "前一个上分型", x1, y, w, h);
   Edit(B[inx],  p2 + "12", "分型前低", "前一个下分型", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "13", "上分型差", "前两个上分型的落差惯性延续", x1, y, w, h);
   Edit(B[inx],  p2 + "14", "下分型差", "前两个下分型的落差惯性延续", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "17",  "+ATR", "K线平均振幅\n基于前一个ZigZag起点", x1, y, w, h);
   Edit(B[inx],  p2 + "18", "-ATR", "K线平均振幅\n基于前一个ZigZag起点", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "19",  "趋势线", "手工画一条趋势线\n自动识别距离当前价格最近的那条趋势线", x1, y, w, h);
   x = x1 + d(w);
   w = 10.5;
   if(SLObjName != "")
      Edit(B[inx],  p2 + "趋势线名", SLObjName, "手工画一条趋势线\n自动识别距离当前价格最近的那条趋势线\n趋势名称不能用中文开头", x, y, w, h);
   clr7();
  }
//选中依据的颜色
void clr7()
  {
   string p2 = p + "07_";
   for(int i = 0; i < gjdzs; i++)
     {
      obg(p2 + its(i), c0);//全部归零
     }
   obg(p2 + its(G_keyi), clr2);
  }
string keypoint_txt[gjdzs] = {"固定幅度",        //0
                              "均 线",  "SAR",  //1 2
                              "高均线", "低均线",//3 4
                              "K线前高", "K线前低",//5 6
                              "前开盘价", "前收盘价",//7 8
                              "zz尖尖差", "zz回调幅度",//9 10
                              "上分型", "下分型",//11 12
                              "上分型差", "下分型差",//13 14
                              "前ZZ", "前分型",      //15 16
                               "+ATR", "-ATR",//17 18
                              "趋势线"//19
                             }; 
//计算价格
double CalcPrice()
  {
   if(i07ZZdep < 4)
      i07ZZdep = 12;
//上边是输入框传入
   int MAHL = 3; //高均线低均线周期
   string symbol = Symbol();
   double piancha = i07bias * Point;//偏差
   switch(G_keyi)
     {
      case 0 :
         KeyPrice =  piancha + GetZZ0(1, G_TF, i07ZZdep, symbol) + i07fix * Point;
         MesgText = "固定幅度=" ;
         break;
      case 1 ://均线
         KeyPrice = iMA(symbol, G_TF, i07MA, 0, i07METHOD, i07PRICE, 0);
         MesgText = its(i07MA) + "均线=" ;
         break;
      case 2 ://当前的SAR会发生变化,所以用前一根
         KeyPrice = piancha + iSAR(symbol, G_TF, 0.02, 0.2, 1);
         MesgText = "SAR=" ;
         break;
      case 3 ://短高均线
         KeyPrice =  piancha + iMA(symbol, G_TF, MAHL, 0, MODE_LWMA, PRICE_HIGH, 1);
         MesgText = "微高均=" ;
         break;
      case 4 ://短低均线
         KeyPrice =  piancha + iMA(symbol, G_TF, MAHL, 0, MODE_LWMA, PRICE_LOW, 1);
         MesgText = "微低均=";
         break;
      case 5 :
         KeyPrice = piancha + iHigh(symbol, G_TF, iHighest(symbol, G_TF, MODE_HIGH, i07KN, 1));
         MesgText = "前" + is(i07KN) + "根K线高点=" ;
         break;
      case 6 :
         KeyPrice = piancha + iLow(symbol, G_TF, iLowest(symbol, G_TF, MODE_LOW, i07KN, 1));
         MesgText = "前" + is(i07KN) + "多根K线低点=" ;
         break;
      case 7 :
         KeyPrice = piancha + iOpen(symbol, G_TF, 1);
         MesgText = "前根K线开盘价=" ;
         break;
      case 8 :
         KeyPrice = piancha + iClose(symbol, G_TF, 1);
         MesgText = "前根K线收盘价=" ;
         break;
      case 9 :
         KeyPrice = piancha + GetZZ0(1, G_TF, i07ZZdep) - GetZZ0(3, G_TF, i07ZZdep) + GetZZ0(1, G_TF, i07ZZdep);
         MesgText = "ZZ尖尖差=" ;
         break;
      case 10 :
         KeyPrice =   piancha + GetZZ0(2, G_TF, i07ZZdep) - GetZZ0(3, G_TF, i07ZZdep) + GetZZ0(1, G_TF, i07ZZdep);
         MesgText = "ZZ回调幅度=";
         break;
      case 11 :
         KeyPrice =  piancha + GetFH(0, symbol, G_TF);
         MesgText = "上分型=" ;
         break;
      case 12 :
         KeyPrice =  piancha + GetFL(0, symbol, G_TF);
         MesgText = "下分型=";
         break;
      case 13 :
         KeyPrice = piancha + GetFH(0, symbol, G_TF) - GetFH(1, symbol, G_TF) + GetFH(0, symbol, G_TF);
         MesgText = "上分型差=";
         break;
      case 14 :
         KeyPrice =  piancha +  GetFL(0, symbol, G_TF) - GetFL(1, symbol, G_TF) + GetFL(0, symbol, G_TF);
         MesgText = "下分型差=" ;
         break;
      case 15 :
         KeyPrice =  piancha + GetZZ0(i07ZZstart, G_TF, i07ZZdep, symbol);
         MesgText = "前ZZ=";
         break;
      case 16 :
         KeyPrice =  piancha + GetFHL(0, symbol, G_TF);
         MesgText = "前分型=" ;
         break;
      case 17 :
         KeyPrice =  piancha + GetZZ0(1, G_TF, i07ZZdep, symbol) + iATR(symbol, G_TF, 12, 1);
         MesgText = "ATR振幅=" ;
         break;
      case 18:
         KeyPrice =  piancha + GetZZ0(1, G_TF, i07ZZdep, symbol) - iATR(symbol, G_TF, 12, 1);
         MesgText = "ATR振幅=";
         break;
      case 19:
         SearchTREND();
         KeyPrice =  piancha + CalcLineValue(SLObjName);
         MesgText = "趋势线=";
         break;
      default :
         KeyPrice = -1;
     }
   MesgText += DoubleToString(KeyPrice, Digits());
   v07state = "依据:" + MesgText + " 允许时间 " + TimeToStr(TimeLimit);
   if(b08viewline)
      otxt(p + "stat_01", v07state);
   HLine(b08viewline, KeyPrice, p + "line01", "关键价格线 ", "关键价格线 ", lc[1], ls[1]);
   ObjectSetString(0, p + "07_p", OBJPROP_TEXT, DoubleToStr(KeyPrice, Digits()));
   return(NormalizeDouble(KeyPrice, Digits()));
  }
////+------------------------------------------------------------------+
//注意如果是多货币复合管理,那么要重新写Digits()等内容.
double 获取依据价格(const string symbol = NULL, ENUM_TIMEFRAMES timeframe = 0, const int keyi = 0, int 参数1 = 0, int 参数2 = 0)
  {
   if(i07ZZdep <= 3)//zz深度 用默认12
      i07ZZdep = 12;
   int MAHL = 3; //高均线低均线周期
   int digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);//小数点位数
   double piancha = i07bias * MarketInfo(symbol, MODE_POINT);//偏差
   switch(G_keyi)
     {
      case 0 :
         if(参数1 < 3)
            参数1 = 1000;
         KeyPrice =  piancha + GetZZ0(1, timeframe, i07ZZdep, symbol) + 参数1 * Point;
         MesgText = "固定幅度=" ;
         break;
      case 1 ://均线
         if(参数1 < 1)
            参数1 = 15;
         KeyPrice = iMA(symbol, timeframe, 参数1, 0, i07METHOD, i07PRICE, 0);
         MesgText = its(i07MA) + "均线=" ;
         break;
      case 2 ://当前的SAR会发生变化,所以用前一根
         KeyPrice = piancha + iSAR(symbol, timeframe, 0.02, 0.2, 1);
         MesgText = "SAR=" ;
         break;
      case 3 ://短高均线
         KeyPrice =  piancha + iMA(symbol, timeframe, MAHL, 0, MODE_LWMA, PRICE_HIGH, 1);
         MesgText = "微高均=" ;
         break;
      case 4 ://短低均线
         KeyPrice =  piancha + iMA(symbol, timeframe, MAHL, 0, MODE_LWMA, PRICE_LOW, 1);
         MesgText = "微低均=";
         break;
      case 5 :
         if(参数1 < 1)
            参数1 = 1;
         KeyPrice = piancha + iHigh(symbol, timeframe, iHighest(symbol, timeframe, MODE_HIGH, 参数1, 1));
         MesgText = "前" + is(i07KN) + "根K线高点=" ;
         break;
      case 6 :
         if(参数1 < 1)
            参数1 = 1;
         KeyPrice = piancha + iLow(symbol, timeframe, iLowest(symbol, timeframe, MODE_LOW, 参数1, 1));
         MesgText = "前" + is(i07KN) + "多根K线低点=" ;
         break;
      case 7 :
         KeyPrice = piancha + iOpen(symbol, timeframe, 1);
         MesgText = "前根K线开盘价=" ;
         break;
      case 8 :
         KeyPrice = piancha + iClose(symbol, timeframe, 1);
         MesgText = "前根K线收盘价=" ;
         break;
      case 9 :
         KeyPrice = piancha + GetZZ0(1, timeframe, i07ZZdep) - GetZZ0(3, timeframe, i07ZZdep) + GetZZ0(1, timeframe, i07ZZdep);
         MesgText = "ZZ尖尖差=" ;
         break;
      case 10 :
         KeyPrice =   piancha + GetZZ0(2, timeframe, i07ZZdep) - GetZZ0(3, timeframe, i07ZZdep) + GetZZ0(1, timeframe, i07ZZdep);
         MesgText = "ZZ回调幅度=";
         break;
      case 11 :
         KeyPrice =  piancha + GetFH(0, symbol, timeframe);
         MesgText = "上分型=" ;
         break;
      case 12 :
         KeyPrice =  piancha + GetFL(0, symbol, timeframe);
         MesgText = "下分型=";
         break;
      case 13 :
         KeyPrice = piancha + GetFH(0, symbol, timeframe) - GetFH(1, symbol, timeframe) + GetFH(0, symbol, timeframe);
         MesgText = "上分型差=";
         break;
      case 14 :
         KeyPrice =  piancha +  GetFL(0, symbol, timeframe) - GetFL(1, symbol, timeframe) + GetFL(0, symbol, timeframe);
         MesgText = "下分型差=" ;
         break;
      case 15 :
         KeyPrice =  piancha + GetZZ0(i07ZZstart, timeframe, i07ZZdep, symbol);
         MesgText = "前ZZ=";
         break;
      case 16 :
         KeyPrice =  piancha + GetFHL(0, symbol, timeframe);
         MesgText = "前分型=" ;
         break;
      case 17 :
         KeyPrice =  piancha + GetZZ0(1, timeframe, i07ZZdep, symbol) + iATR(symbol, timeframe, 12, 1);
         MesgText = "ATR振幅=" ;
         break;
      case 18:
         KeyPrice =  piancha + GetZZ0(1, timeframe, i07ZZdep, symbol) - iATR(symbol, timeframe, 12, 1);
         MesgText = "ATR振幅=";
         break;
      case 19:
         SearchTREND();
         KeyPrice =  piancha + CalcLineValue(SLObjName);
         MesgText = "趋势线=";
         break;
      default :
         KeyPrice = -1;
     }
   return(NormalizeDouble(KeyPrice, digits));
  }
// === 寻找止损趋势线对象名 ===
void  SearchTREND()
  {
   int    i, iSL = 0;
   double y1 = 0;
   string ObjName = "";
   double Min2 = 999999;//最小值
   for(i = 0; i < ObjectsTotal(0, 0, OBJ_TREND); i++)
     {
      if(StringFind(ObjectName(i), p, 0) > -1) //从起始位置搜索子串.返回位置0.
         continue;
      ObjName = ObjectName(i);
      y1 = ObjectGetValueByTime(0, ObjName, TimeCurrent());
      if((y1 > 0) && fabs(y1 - Bid) <  fabs(Min2 - Bid))   //如果有线在当前价下方,并且高于之前下方最大值
        {
         Min2 = y1;//移动到最小距离
         iSL   = i;//对象id
        }
     }
   if(ObjectType(ObjName) == OBJ_TREND)
      SLObjName = ObjectName(iSL);
  }
// === 计算直线在当前时间的值 ===
double CalcLineValue(string ObjName)
  {
   double ret;
   if(ObjectType(ObjName) == OBJ_TREND)
      ret = ObjectGetValueByTime(0, ObjName, TimeCurrent());
   else
      ret = -1;
   return(ret);
  }
//+------------------------------------------------------------------+
