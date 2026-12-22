//
string  SLObjName = "";//趋势线对象名
bool a07移动止损;
bool b07viewline;
int i07MA = 60;//均线深度
int i07KN = 1;//K线深度
int i07bias = 0; //偏移点数 正负
int i07ZZstart = 1;//zz起点
int i07ZZdep = 12;//zz深度
int i07fix = 1000;//固定点数
int G_keyi;//依据序列号全局
string v07state;//显示状态栏

#define  zs07 23 //数量
string MesgText;
double KeyPrice = -1;//关键价
#include "07OCE.mqh"
#include "07函数.mqh"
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
   Edit(B[inx], p2 + "m", "7 关键点", "标题可拖动", x, y, w, h);
   y += d(h);
   x = x1;
   w = 3;
   Edit(B[inx], p2 + "挂多", "挂多", "根据关键点挂多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "挂空", "挂空", "根据关键点挂空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "追单", "追单", "突破后按当前趋势方向下单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "截单", "截单", "到阻力位后逆向下单", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "移动止损", "移动止损", "当前图表的全部订单\n根据关键点价格移动止损\n将会修改止损价格", x, y, w, h);
   obg(p2 + "移动止损", (a07移动止损) ? cr : c0);
   y += d(h);
   x = x1;
   w = 3;
//
   Edit(B[inx], p2 + "tf", TF_view[tfi], "基于此周期", x, y, w, h); //"N"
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
   obg(p2 + "view", (b07viewline) ? c1 : c0);
   x = x + d(w);
   w = 2;
   Edit(B[inx],  p2 + "clr", "", "选择颜色与线型", x, y,  w, h);
   obg(p2 + "clr", lc[1]);
   y += d(h);
   x = x1;
   w = 7;
   Edit(B[inx], p2 + "偏移点数标题", "偏移点数", "参数设置应用于所有依据\n偏移点数:整数点数\n上下偏移可用负值", x, y, w, h);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "bias", is(i07bias), "参数设置应用于所有依据\n偏移点数:整数点数\n上下偏移可用负值", x, y, w, h, false);
   x = x1;
   y += d(h);
   w = 7;
   Edit(B[inx], p2 + "00", "固定幅度", "固定幅度可用负数增减\n整数点数\n基于前一个ZigZag起点", x1, y, w, h);
//w = 4;
   Edit(B[inx], p2 + "fix", is(i07fix), "固定幅度\n整数点数\n基于前一个ZigZag起点", x1 + d(7), y, w, h, false);
   y += d(h);
   w = 3;
   Edit(B[inx], p2 + "MA", is(i07MA), "均线周期\nN根K线平均数\n按F7设置其他均线参数", x1, y, w, h, false);
   x+=d(w);
    w = 5.5;
   Edit(B[inx], p2 + "01", "均线", "按F7设置其他均线参数", x, y, w, h);
   x += d(w);
   w = 5.5;
   Edit(B[inx],  p2 + "02", "SAR", "抛物线指标默认参数", x, y, w, h);
   y += d(h);
   w=7;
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
   Edit(B[inx], p2 + "17",  "+ATR", "K线平均振幅\n基于前一个分型", x1, y, w, h);
   Edit(B[inx],  p2 + "18", "-ATR", "K线平均振幅\n基于前一个分型", x1 + d(w), y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "19",  "趋势线", "手工画一条趋势线\n自动识别距离当前价格最近的那条趋势线", x1, y, w, h);
   Edit(B[inx], p2 + "20",  "0.618", "基于ZigZag回调到0.618", x1 + d(w), y, w, h);
   y += d(h);
   x = x1;
   Edit(B[inx], p2 + "21",  "上整数", "上边的整数位\n可以用作移动止损条件\n此整数位不能用于自动开平仓条件\n因为位置会漂移失效", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "22",  "下整数", "下边的整数位\n可以用作移动止损条件\n此整数位不能用于自动开平仓条件\n因为位置会漂移失效", x, y, w, h);
   x += d(w);
   w = 1.2;
   Edit(B[inx], p2 + "03整数", is(a1103整数), "整数1或5", x, y, w, h, false);
   x += d(w);
   Edit(B[inx], p2 + "03指数", is(a1103指数), "几个0000\n默认4", x, y, w, h, false);
   clr7();
  }
//选中依据的颜色
void clr7()
  {
   string p2 = p + "07_";
   for(int i = 0; i < zs07; i++)
     {
      obg(p2 + its(i), c0);//全部归零
     }
   obg(p2 + its(G_keyi), cr);
  }
//+------------------------------------------------------------------+
