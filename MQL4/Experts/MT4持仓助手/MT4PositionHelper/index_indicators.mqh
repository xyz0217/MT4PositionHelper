//+------------------------------------------------------------------+
//|                                             index_indicators.mqh |
//|                                          Copyright 2023, xyz0217 |
//|                                                   xyz0217@qq.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2023, xyz0217"
#property link      "xyz0217@qq.com"
#property strict

int rsi_period=8;

//此代码是在GPL-3.0许可下发布的。 如引用代码 或 部分函数 请保留原作者信息 尽量开源代码
//This code is released under the GPL-3.0 license.
//原作者 xyz0217 小鹏 xyz0217@qq.com https://zhuanlan.zhihu.com/p/619251599  QQ群 221696452
/*
mql4的  iCustom() 函数 设计的比较简单，EA读取指标的值时，遇到 输入项 复杂一点的指标 除非是默认参数，直接不写参数 运行，
如果要改参数 运行指标 ，参数又比较多，杂，不好写到 Custom() 里怎么办。
加载指标，修改参数后 点 保存 ，把指标的参数 保存到 .set 文件，打开文件，就可以 按顺序 填写到 Custom() 里。
PS： 只填写需要输入的值 文本 用 “ ” 忽略 有些指标运行需要的文字不能省略 ，其他大部分 都是 数字 ，只添加到 你需要改的那个参数 即可 后面的 省略
 参数 太多 也会报错 要减少一部分
 
很多指标 都有一个隐藏的 趋势值 显示1或-1 用for循环 跑出来 Buffer是多少 它一般是隐藏的
变色均线 上升 0!=1 下降 0=1  使用趋势时 下降信号 会晚一根K线 但行情反复时 会有误伤 如果不是需要超短线 建议用趋势 所有变色均线都有这种特性

指标测试环境 搜索  . j
*/
//+------------------------------------------------------------------+
double index_XU_Breakout(int timeframe=0,int bar=0,int IndexBuffer=1,int boxbarperiods=16,int boxbarmode=1,int boxbaroffset=0)// vvv 
//获取一个 XU v6-Breakout 指标的值  boxbarperiods 计算最近多少根K线 boxbarmode 模式 1 具体是什么 还没测试 boxbaroffset 偏移最近的几根K线 不计算 如改1就是不计算当前K线
//IndexBuffer 0 1， 1是百分比 0是区间划分 共用0123456 七个值 3是处在中间空白地带 0和6是突破了上下边框 1 2 下面两层颜色  4 5 上面两层颜色
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/XU v6-Breakout",false,false,false,"",boxbarperiods,boxbarmode,boxbaroffset,IndexBuffer,0),2));
  }
//+------------------------------------------------------------------+
double index_MBFX_Timing(int timeframe=0,int bar=0,int IndexBuffer=0)// vvv 获取一个 MBFX_Timing 指标的值  IndexBuffer 0 1 2 0通用 1上涨 2下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/MBFX Timing",7,0.0,IndexBuffer,bar),2));
  }
//+------------------------------------------------------------------+
double index_GT_SC_ENTRY_F(int timeframe=0,int bar=0,int IndexBuffer=1) // vvv 获取一个 GT SC ENTRY F 指标的值 
  {
  // IndexBuffer有 0 1两条 1是买入信号 0是卖出信号 值是箭头的价格 没信号时 等于 kong_value
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/GT SC ENTRY F",false,false,false,false,false,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_IMDB_FX(int timeframe=0,int bar=0) // vvv 获取一个 IMDB FX 指标的值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/IMDB FX",0,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_AdvancedParabolic_v2_2(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv IndexBuffer   0上升 1下降 2上级箭头 3下降箭头 5趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/AdvancedParabolic_v2.2",IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_ATS_V5_B5(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv 获取ATS V5 B5指标的值 IndexBuffer 45个  40是当前趋势值是1或-1 34是上升趋势 37是下降趋势 36上升结束 39下降结束 获取结束状态 bar要=1
// 4 是HA Open值 5是HA Close 的值 比较他们 可以得到平均K线图变颜色的
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/ATS V5 B5","",0,65535,16760576,"","",0,8421504,0,255,16777215,0,32768,16777215,0,32768,255,16777215,16777215,1,255,16777215,0,2,65535,16760576,1,2,1,11119017,16777215,42495,10,"","",0,IndexBuffer,bar),_Digits));
  }

double index_MT_TrendLine(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv 获取 #MT TrendLineX 指标的值 IndexBuffer 0 1 2  
// 0是大趋势方向  0>2 下降趋势 0<2 上升趋势 && 0!=0.0 信号变换 有延迟  使用for跑出来 当前趋势
//1是小趋势方向  1>2 下降趋势 1<2  上升趋势 && 1!=0.0 信号变换 有延迟  使用for跑出来 当前趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/#MT TrendLine",false,false,"",true,true,true,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_heiken_ashi(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv 获取 heiken ashi 指标的值 IndexBuffer 0123  上升时 0L 1H 2O 3C 下降时 0H 1L 2O 3C O-C 判断K线实体
//  4 或 5 是趋势值 1 -1 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"! heiken ashi (mtf + alerts + btn)",IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_Trend_Buzzer(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv 获取 Trend Buzzer BT 指标的值 IndexBuffer 0 1 2 3  1是上升趋势 2是下降趋势 3上升=1 下降=-1
//3 趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Trend Buzzer BT",IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_SSL(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv 获取 SSL 指标的值 IndexBuffer 0到13  5当前均线价格 12上升=1下降=-1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/SSL (eAverages + ns)",0,0,36,13,0,2,3,2,1,8388352,3937500,8421504,true,false,false,false,1,2,10156544,3937500,false,false,false,false,false,false,false,1,1,236,238,0.5,0.5,3329330,42495,false,"ssl zones",4594187,1049914,false,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_TTM_scalper(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv IndexBuffer 6    6获取最近信号的当前趋势1 或-1 和图形差一两个K线 图形显示不是K线收盘就确定下来的
  {
  //  0>1 下降图形 0<1 上升图形
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/TTM scalper with subswings 2.4",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_2xMA_averages_s(int timeframe=0,int bar=0,int IndexBuffer=0,int MAPeriod1=9,int MAPeriod2=36,int MAType=6) // 2xMA模板专用 参数不是默认的  IndexBuffer共18 4是短期均线的值 8是长期均线的值  14趋势 上升1下降-1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/2xMA averages (candles + arrows) BT 1.2",0,MAPeriod1,MAType,0,5,3,11829830,1993170,4079140,MAPeriod2,MAType,0,5,3,11829830,1993170,4079140,false,false,false,1,2,7451452,3937500,false,false,false,false,false,false,true,0,0,233,234,0.5,0.5,11829830,1993170,true,"",1,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_gongxu(int timeframe=0,int bar=1,int IndexBuffer=0) //Buffer 0是下降矩形价格  1是上升矩形价格  忽略当前K线 或者最近3根K线
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/供需区域图形显示",0,false,true,false,true,false,true,true,false,2,false,0,false,IndexBuffer,bar),_Digits));//还不能用
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_half_trend(int timeframe=0,int bar=1,int IndexBuffer=0) //IndexBuffer  0是上升 1是下降 只需要判断0  ！=0.0就是上升 如果=0.0 就是下降
//6趋势 上升=0.0 下降=1.0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/HalfTrend MTF with alerts(nrp)",IndexBuffer,bar),_Digits));
  }

double index_AW_Turtles(int timeframe=0,int bar=0,int IndexBuffer=0, int Period_Donchian=24) //IndexBuffer 共4  只需要3趋势的值上升是=1 下降=2
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Market/AW Turtles Indicator",Period_Donchian,3000,"",false,false,false,"",3,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_sfi_indicator(int timeframe=0,int bar=0,int IndexBuffer=0) //IndexBuffer 共6  0123可以不用 只需要6趋势的值 上升是=1 下降=-1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/sfi-indicator-entry-and-exit",IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_Touchline_2(int timeframe=0,int bar=0,int IndexBuffer=0) //IndexBuffer 共7  45和67 都是表示一根K线的最高和最低 他们只会同时出现一对值，另一对没值时是相等的
//有值的一对 4>5或6>7 K线颜色是蓝色 反之4<5或6<7 红色 趋势正常时 显示45 ， 趋势有反转可能时 虽然颜色还没变 但会变为67 输出值 以是警告。
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Touchline #2",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Touchline_4(int timeframe=0,int bar=0,int IndexBuffer=0) //IndexBuffer 共7  0 默认输出指标值 7趋势1或-1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Touchline #4",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_XPS_v8_TRENDBARS(int timeframe=0,int bar=0,int IndexBuffer=0) //IndexBuffer 共7  45 是上升或下降 K线的最高 最低价 67是趋势暂缓 灰色K线最高最低价
//上升时 4》5 暂缓灰色K线时6》7  ， 下降时 4《5 暂缓灰色K线时6《7
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/!XPS v8 TRENDBARS",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Buy_Sell_Magic(int timeframe=0,int bar=0,int IndexBuffer=0,int SignalPeriod=8,int ArrowPeriod=2)  //IndexBuffer 共5
//上升箭头 2=4 下降箭头 3=5 运行时 上升1=-1 下降0=-1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Buy Sell Magic",SignalPeriod,ArrowPeriod,200,false,false,IndexBuffer,bar),_Digits));
  }

double index_XU_ma_filter_eAverages(int timeframe=0,int bar=0,int IndexBuffer=0,int Slow_MA=36,int Fast_MA=9,int MA_method=13,int MA_price=4)  //
/*IndexBuffer 共29 慢均线趋势27 快均线趋势28 值是1或-1  慢均线值2 快均线值8  上升箭头值20 下降箭头 21  大周期过滤器72均线值在22
慢均线上升3!=4 下降3=4
快均线上升8!=9 下降 8=9
上涨和下降的K线组成的4个值 都是 12 13 14 15 只是排序不一样
上涨 下降  判断K线颜色用 12 13   上涨 12<13  下降 12>13
12 L  H
13 H  L
14 O  O
15 C  C
白色暂缓K线4个值在 16 17 18 19 在上升途中 或下降途中 出现的排序也是不一样的
上涨下降   判断是否出现白色K线  出现16！=17  未出现16=17
16 L  L
17 H  H
18 C  O
19 O  C
*/
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/XU ma (filter + eAverages)","",1000,0,true,Slow_MA,MA_method,MA_price,3,1,8388352,3937500,8421504,"",true,Fast_MA,MA_method,MA_price,3,1,8388352,3937500,8421504,"",true,72,13,4,1,2,36864,"",2,3,"",true,1,4,true,10156544,3937500,13948372,"",true,8,true,14108,60,"",false,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_Trend_envelopes(int timeframe=0,int bar=0,int IndexBuffer=0,int MaPeriod=21,int MaMethod=6)  //IndexBuffer 共9 8是趋势 6是上升箭头 7是下降箭头   4是上升均线的值 5是下降均线的值
//开始上升 4=6 反转下降5=7
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"!!!Trend envelopes v2.02 averages (mtf + alerts + candles)",0,0,MaPeriod,0,MaMethod,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_88_filter(int timeframe=0,int bar=1,int IndexBuffer=0,int Len=15)//过滤器 IndexBuffer   0下降值 1是上升值  当前K线不输出值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/88_filter",Len,1000,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_Peak(int timeframe=0,int bar=1,int IndexBuffer=0,int Len=150)//过滤器 IndexBuffer   0下降值 1是上升值  当前K线不输出值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Peak",Len,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double index_X_XARDg_RSIOMA(int timeframe=0,int bar=0,int IndexBuffer=0)
// IndexBuffer 0蓝线值 5红线值  1=-12是下降开始 2=12时 上升开始 柱状图
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/!!!-MT4 X-XARDg-RSIOMA",false,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
double index_wilders_trailing_stop(int timeframe=0,int bar=0,int IndexBuffer=0)// IndexBuffer 0是指标的值 下降0！=1 上升0=1
// 5是趋势 但方向是反的 上升时-1 下降是1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/wilders_trailing_stop__arrows_alerts_2",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Para_B(int timeframe=1,int bar=0,int IndexBuffer=0) // vvv IndexBuffer 0是M1的值 1是M5的值 2是M15的值 跟Bid比较大小 就知道在上升还是下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Para_B",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Price_Channel_Stop(int timeframe=0,int bar=0,int IndexBuffer=0) //IndexBuffer 8是趋势 2是上升线值 3下降线值 4上升箭头 5下降箭头
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Price Channel Stop (mtf+alerts)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Price_Channel(int timeframe=0,int bar=0,int IndexBuffer=0,int ChannelPeriod=21) //IndexBuffer 5是趋势 0是上线 1下线 2是中间线  2！=3 下降 2=3 上升
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Price_Channel Alerts 1.1 BT",ChannelPeriod,IndexBuffer,bar),_Digits));
  }
/* vvv
RSI价格运动幅度的评价标准：
40 - 60 区间被认为是平稳区域（震荡区域）。当价格在此区间时没有任何趋势。0代表无显著趋势。
买入区间:
60-70 区间 — 这是可能一个上升趋势的开始。用1代表。
70-80 区间 — 上升趋势更为显著。运动开始加速。用2代表。
80-90 区间 - 运动保持原来方向。全速运行。用3代表。
90-100 区间。根据指标规则，这是一个单边运动，没有任何回退。非常的少见。用4代表这种情况。
用类似的方式来表示卖出的情况：
30-40 区间。开始下跌。用 -1 表示。
20-30. 运动开始加速。用 -2 表示。
10-20 区间。稳定的下降趋势。用 -3 表示。
0-10 区间。强烈的单边运动区间。用 -4 表示。
*/
int index_rsi()//
  {
   double rsi=iRSI(NULL,0,rsi_period,PRICE_CLOSE,0);
   int index_rsi = 0;
   if(rsi>90.0)
      index_rsi=4;
   else
      if(rsi>80.0)
         index_rsi=3;
      else
         if(rsi>70.0)
            index_rsi=2;
         else
            if(rsi>60.0)
               index_rsi=1;
            else
               if(rsi<10.0)
                  index_rsi=-4;
               else
                  if(rsi<20.0)
                     index_rsi=-3;
                  else
                     if(rsi<30.0)
                        index_rsi=-2;
                     else
                        if(rsi<40.0)
                           index_rsi=-1;

   return(index_rsi);
  }
/////////////////////////////////////////////////////////////// vvv
/*
AC衡量速度的标准：
增长率。
首先是比较当前和前一个K线。如果当前K线超过了前一个，很可能价格要加速上涨。用1表示。
其次是比较相邻的3个柱形（从当前到第二个K线）。如果后面每一根K线都超过它前面的K线，我们可以认为价格在不断的加速上涨。用2表示。
类似的可以比较连续的4根K线，每一个前面的K线增幅都小于后来的K线。用3表示。
比较最近的连续5根K线，如果都是同一个方向。用4表示。
下跌。
类似的。比较当前K线和前一跟K线。如果当前K线比前一个小，用-1代表。
比较3根K线，当前的都小于前一个。用 -2 表示。
比较4根K线。用 -3 代表。
比较5根K线。用 -4 代表。
*/
int index_ac()
  {
   double ac[];
   ArrayResize(ac,5);
   for(int i=0; i<5; i++)
      ac[i]=iAC(Symbol(),0,i);
//---
   int index_ac=0;
//--- сигнал на покупку 购买信号
   if(ac[0]>ac[1])
      index_ac=1;
   else
      if(ac[0]>ac[1] && ac[1]>ac[2])
         index_ac=2;
      else
         if(ac[0]>ac[1] && ac[1]>ac[2] && ac[2]>ac[3])
            index_ac=3;
         else
            if(ac[0]>ac[1] && ac[1]>ac[2] && ac[2]>ac[3] && ac[3]>ac[4])
               index_ac=4;
            else
               if(ac[0]<ac[1])//--- 卖出信号
                  index_ac=-1;
               else
                  if(ac[0]<ac[1] && ac[1]<ac[2])
                     index_ac=-2;
                  else
                     if(ac[0]<ac[1] && ac[1]<ac[2] && ac[2]<ac[3])
                        index_ac=-3;
                     else
                        if(ac[0]<ac[1] && ac[1]<ac[2] && ac[2]<ac[3] && ac[3]<ac[4])
                           index_ac=-4;

   return(index_ac);
  }
//+------------------------------------------------------------------+
double index_SO_MAIN_CLOSE(int shift=0)//Stochastic Oscillator 随机摆动指标 主   注意参数使用的收盘价 vvv
  {
   double a=iStochastic(NULL,0,5,3,3,MODE_SMA,STO_CLOSECLOSE,MODE_MAIN,shift);
   return(NormalizeDouble(a,2));
  }
//+------------------------------------------------------------------+
double index_SO_SIGNAL_CLOSE(int shift=0)//Stochastic Oscillator 随机摆动指标 信号  注意参数使用的收盘价
  {
   double a=iStochastic(NULL,0,5,3,3,MODE_SMA,STO_CLOSECLOSE,MODE_SIGNAL,shift);
   return(NormalizeDouble(a,2));
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
double index_SO_MAIN_LOWHIGH(int shift=0)//Stochastic Oscillator 随机摆动指标 主   注意参数使用的默认 LOWHIGH  vvv
  {
   double a=iStochastic(NULL,0,5,3,3,MODE_SMA,STO_LOWHIGH,MODE_MAIN,shift);
   return(NormalizeDouble(a,2));
  }
//+------------------------------------------------------------------+
double index_SO_SIGNAL_LOWHIGH(int shift=0)//Stochastic Oscillator 随机摆动指标 信号  注意参数使用的默认 LOWHIGH
  {
   double a=iStochastic(NULL,0,5,3,3,MODE_SMA,STO_LOWHIGH,MODE_SIGNAL,shift);
   return(NormalizeDouble(a,2));
  }
//+------------------------------------------------------------------+
double index_ATR(int timeframe=0,int ma_period=14,int shift=0)//ATR 指标
  {
   return(NormalizeDouble(iATR(NULL,timeframe,ma_period,0),_Digits));
  }
//+------------------------------------------------------------------+
double index_ATR_pips(int timeframe=0,int ma_period=14,double multiple=1,int shift=0)//ATR 指标 转换成 最小的pips 后 *倍数
  {
   return(NormalizeDouble(iATR(NULL,timeframe,ma_period,0),_Digits)/_Point*multiple);
  }
//+------------------------------------------------------------------+// 布林带指标值 vvv
double index_iBands(int timeframe=0,int bar=0,int IndexBuffer=0,int bands_period=20,double deviation=2,int bands_shift=0,ENUM_APPLIED_PRICE price=0)
  { 
  //时间周期 哪根K线值 IndexBuffer 后面是指标参数  周期 偏差 平移 使用的价格   IndexBuffer  0 - BASE_LINE， 1 - UPPER_BAND， 2 - LOWER_BAND 
   double a=NormalizeDouble(iBands(NULL,timeframe,bands_period,deviation,bands_shift,price,IndexBuffer,bar),_Digits);//
   return(a);
  }
//+------------------------------------------------------------------+
double index_RSI(int timeframe=0,int RSI_period=8,int shift=0)//RSI 默认8  vvv
  {
   double rsi=iRSI(NULL,timeframe,RSI_period,PRICE_CLOSE,shift);
   return(rsi);
  }
//+------------------------------------------------------------------+
double index_LevelStop_Reverse(int timeframe=0,int bar=0,int IndexBuffer=0,int AtrPeriod=10,double AtrMultiplier=3.0,int AtrSmoothing=10,int AtrSmoothMaMode=20,double Filter=0.0,int FilterPeriod=0) // vvv Buffer共12 9趋势 4！=5 下降 4=5 上升
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/LevelStop-Reverse-averages-mtf-lines 1.02",0,0,AtrPeriod,AtrMultiplier,AtrSmoothing,AtrSmoothMaMode,false,0,Filter,FilterPeriod,IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
double index_RaitisCyFilter(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv IndexBuffer 0=“1”上升 1=“1”下降  2趋势但值是相反的 上升-1 下降1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/RaitisCyFilter",IndexBuffer,bar),_Digits));
  }

//+------------------------------------------------------------------+
double index_ema_variation(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv Buffer 3趋势 0！=1 上升 0=1 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/ema variation + filter 3 mtf",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_super_trend_p(int timeframe=0,int bar=0,int IndexBuffer=0,int MAPeriod=8,int MAType=14, int MAPrice=0,int AtrType=6,int AtrPeriod=5,double xATR=2.0) // vvv Buffer 15趋势 10上升箭头 11下降箭头 7！=8上升 7=8 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/super trend (profit max)1.1",0,"",MAPeriod,MAType,MAPrice,AtrType,AtrPeriod,xATR,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_LuxAlgo_SuperTrend_AI(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv Buffer 9趋势上升=1.0 下降=0.0    0止损值 当前K线不输出值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/LuxAlgo - SuperTrend AI (Clustering)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Trend_scalp(int timeframe=0,int bar=0,int IndexBuffer=0) // vvv Buffer 0 0之上=100 0之下=-100  1指标的值 2上面的圆点值100 3下面的圆点值100 Level值是多少 前面的值就是多少
//4趋势 0之上1 之下-1  5趋势 上Level之上1 下Level之下-1 在中间时=0.0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Trend scalp (mtf + arrows + alerts)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_SuperTrend_nrp(int timeframe=0,int bar=0,int IndexBuffer=0,int period=10,double Multiplier=2.0)  // vvv 16趋势 9 10 是止损线的值 9！=10 下降 9=10 上升
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"!! SuperTrend nrp new format (mtf + arrows + alerts + candles + btn)",0,0,"ST1",period,Multiplier,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_BBands_stop_v3(int timeframe=0,int bar=0,int IndexBuffer=0) //Buffer  6趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/BBands stop v3",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_hcSSL_fast_nrp(int timeframe=0,int bar=0,int IndexBuffer=0) //Buffer  5趋势 3上band 4下band 0 1  0！=1上升 0=1 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/hcSSL_fast_nrp_6_atr_bands_v2",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_m_oscillator(int timeframe=0,int bar=0,int IndexBuffer=0,int period=32) //Buffer  6趋势 主线在上1 主线在下-1  5细线值  0主线值 0=1 上升 0=3下降  0=1=3 变色时
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/m oscillator (mtf + alerts + arrows)",0,period,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Up_and_Down(int timeframe=0,int bar=0,int IndexBuffer=0) //Buffer  0 指标值  物件 234 下降箭头 233 上升箭头 箭头物件 前缀 "Up_and_Down"
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Up_and_Down",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Gann_averages(int timeframe=0,int bar=0,int IndexBuffer=0,int HighLowPeriod=10,int ClosePeriod=5,int MaMethod=14,bool Double=false,double Filter=0.0,int FilterOn=0) 
//Buffer  0=1 上升 0!=1 下降  3趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Gann averages high-low activator_mtf 3_4",0,HighLowPeriod,ClosePeriod,MaMethod,Double,Filter,FilterOn,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_waddah_attar(int timeframe=0,int bar=0,int IndexBuffer=0,int FastMa=20,int SlowMa=40,int MaMethod=1,int BandsLength=21,double BandsDeviation=2.0,int Sensitive=150,int AtrPeriod=21)
//Buffer  13  上升柱明暗都1 下降柱明暗都是-1  14 趋势 上升明1 上升暗-1  下降明-1 下降暗1 配合下面值使用
// 0 上升明 1上升暗  2下降明 3下降暗 4黄线值 布林带 5蓝线值ATR   明 柱体 穿越黄线 生成箭头
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/waddah attar explosion averages nmc alerts + arrows 2_5",0,0,FastMa,SlowMa,MaMethod,BandsLength,0,BandsDeviation,Sensitive,AtrPeriod,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_FOREX_FVG(int timeframe=0,int bar=0,int IndexBuffer=0,int Minimum_FVG_Size_In_Points=10) //Buffer   0>1上升柱 1止损   2<3 下降柱  3止损
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/FOREX FVG Indicator","",3,Minimum_FVG_Size_In_Points,1,1,1,2,100,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_avgs_z_score(int timeframe=0,int bar=0,int IndexBuffer=0,int inpPeriod=14,double inpLambda=5.0,bool UseRegMa=true,int inpMaType=0,int ZsMaMethod=14,int inpZsPeriod=30,int inpPrice=0) //Buffer
//Buffer 11主变色线趋势   8 白线值  3主变色线值  3=4 上升 3=6下降  3=4=6变色中
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"avgs z - score (mtf + alerts + arrows)",0,inpPeriod,inpLambda,UseRegMa,inpMaType,ZsMaMethod,inpZsPeriod,inpPrice,5,50,2.0,2.0,2,12632256,12632256,12632256,false,false,false,false,false,false,false,false,"alert2.wav",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Gann_HiLo_jurik(int timeframe=0,int bar=0,int IndexBuffer=0) //Buffer 0>1 上涨柱 0<1 下降柱 2趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Gann_HiLo activator bars on jurik_mtf+alerts 2 nmc",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_adaptive_Gann_HA(int timeframe=0,int bar=0,int IndexBuffer=0) //Buffer 4趋势  0>1 上涨柱 0<1 下降柱
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/adaptive Gann High-Low activator jma Heiken Ashi arrows-bars-1.01",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Hama_Jurik(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 1 0 影线价格 0<1 上升 0>1 下降  2 3实体 2<3 上升 2>3下降 以实体为准 影线会提前显示 但变色时会有零星的反转颜色
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Hama Jurik  MTF BT",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_HamaSystem(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 6趋势 4是上均线值  5下均线值  0 1 HA 实体的值 0<1 上升 0>1 下降  2 3 K线的 最高 最低值 2<3 上涨 2>3 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/HamaSystem button",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_DonchianBreakout(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 0 上升箭头 1 下降箭头 2 上横线值 3 下横线值 4上 x标记值 5下 x标记值  6趋势 在出现箭头的位置 变换1 -1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/DonchianBreakoutSystem_v1.1.2 600+ BT",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_TMA_CG_4C(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 4 >0上升箭头 3>0 下降箭头    5上面 粗线值  6下面 粗线值   1=5  2=6 粗线显示
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/TMA + CG 4C RL AA MTF TT button",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_BSTrend(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 4 >0上升箭头 3 下降箭头    5上面 粗线值  6下面 粗线值   1=5  2=6 粗线显示
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/bstrend-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_channel_signal(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 1 3是上升箭头    0 2 是下降箭头  最近3根K线的 箭头 忽略
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/channel-signal",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_MHDMT_ZT(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 0 ZD 下布林带值 1 ZK 上布林带值 2KS 上面红虚线值 3DS 下面虚线的值 用于止损 4GBH 5GBL两条黄色 均线的值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/MHDMT_ZT_Cracked",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_iMA(int timeframe=0,int ma_period=36,int ma_method=MODE_EMA,int applied_price=PRICE_CLOSE,int ma_shift=0,int shift=0) // 均线值
  {
   return(NormalizeDouble(iMA(NULL,timeframe,ma_period,ma_shift,ma_method,applied_price,shift),_Digits));
  }
//+------------------------------------------------------------------+
double index_Alpha_trend_bands(int timeframe=0,int bar=0,int IndexBuffer=0,int inp_length=14,double inp_atr_multiplier=1.0)  //
//Buffer 15趋势 6 变色线值 6!=7 下降  6=7 上升
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Alpha trend bands (mtf +arrows + candles + alerts)",0,0,"alp b1",inp_length,inp_atr_multiplier,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_skdon_trend(int timeframe=0,int bar=0,int IndexBuffer=0,int MaMetod=3,int MaPeriod=20) //
//Buffer  2 3 实体  2>3 下降  2<3 上升  影线  上升 0<1 下降 0>1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/skdon-trend-indicator",MaMetod,MaPeriod,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_FR_ReversalPoints(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 0 下降 1 上升 有信号时!=0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/FR-ReversalPoints",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_PZ_SwingTrading(int timeframe=0,int bar=1,int IndexBuffer=0,int TrendPeriod=200,int SwingPeriod=120) //
//Buffer 0>1 下降 0<1 上升 当前k线 不显示
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"PZ_SwingTrading","",TrendPeriod,SwingPeriod,300,false,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_NeuroShell(int timeframe=0,int bar=1,int IndexBuffer=0,int Period1=30,double Signal_Sensitivity=4.0) //
//Buffer 0>1 上升 0<1 下降  当前k线 不显示
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/NeuroShell",Period1,Signal_Sensitivity,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Peak_n_Valley(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 0 下降箭头 1 上升箭头 有信号时!=0 输出的值 就是信号的价格
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Peak_n_Valley AA YR+TT",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Supply_Demand_BT_2(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 0 下降矩形 1 上升矩形 没信号时 =0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/Supply-Demand-Zones ahtf BT 2",0,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_shved_supply(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer  3 1=3 下降矩形  0=2 上升矩形 没信号时 =0 判断时需要对比现价
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites/shved_supply_and_demand BT",3000,"",false,false,false,false,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
int index_FerruFx_UP() //FerruFx_Multi_info THV BT.ex4 的百分比
  {
   if(ObjectFind(0,"Trend_UP_value")==0)
     {
      string a= ObjectGetString(0,"Trend_UP_value",OBJPROP_TEXT);
      return((int)StringSubstr(a,0,2));
     }
   else
     {
      PlaySound("timeout.wav");
      Print("未加载指标 FerruFx_Multi_info THV BT.ex4");
     }
     return(-1);
  }
//+------------------------------------------------------------------+
double index_Smoothed_HAS(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 实体 2>3 下降 2<3  上升  影线  0>1 下降 0<1  上升 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Smoothed_HAS alerts button 1.02",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_HA_smoothed_lines(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 6 趋势 上升 0<1 下降 0>1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/heiken-ashi-smoothed-lines-indicator mtf",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Jurik_half_trend(int timeframe=0,int bar=1,int IndexBuffer=5,int period=2) //
//Buffer 趋势5  上升 0!=1 下降 0=1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Jurik half trend",2,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Heiken_Ashi_Exit(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer  上升 0<1 下降 0>1 参考影线
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Heiken Ashi Exit v1.2",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_HalfTrend2(int timeframe=0,int bar=0,int IndexBuffer=0 ,double Amplitude=2.0) //
//Buffer  上升 0<1 下降 0>1 参考影线
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/HalfTrend (mtf+channel+cendles+bt)",0,Amplitude,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_HA_HMA_smoothed(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer  上升 2>3 下降 2<3 参考实体
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Heiken ashi HMA smoothed",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_SuperTtrend_experiment(int timeframe=0,int bar=0,int IndexBuffer=0,int period=66,double multiplier=2.236,int midPricePeriod=10,int Type =0) //
//Buffer  12 趋势  上升 5!=6 下降 5=6 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/SuperTtrend  (experiment) 1.4",0,period,multiplier,midPricePeriod,Type,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_kalman_filter(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 3 趋势 上升 0!=1 下降 0=1  使用趋势时 下降信号 会晚一根K线 但行情反复时 会有误伤 如果不是需要超短线 建议用趋势 所有变色均线都有这种特性 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/kalman filter 2.1",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_bb_stops_rsi(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 11 主趋势 12变色线趋势  变色线值 0  圆点上升值 3 圆点下降值 4  3=5 圆点上升开始 4=6 圆点下降开始
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/bb stops rsi super smooth (mtf + arrows + alerts)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Tani_Forex(int timeframe=0,int bar=0,int IndexBuffer=0,bool ATRMode=true,int StopPips=80,int ATRPeriod=9,double ATRmultiple=3.0,int ATRSmoothing=0) //
//Buffer 0 指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Tani Forex Non Repaint Signal indicator",ATRMode,StopPips,ATRPeriod,ATRmultiple,ATRSmoothing,4868608,3618560,0,false,false,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Instantaneous_Trend(int timeframe=0,int bar=0,int IndexBuffer=0,int price=4,double Alpha=0.07) //
//Buffer 6 趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Instantaneous Trend Line Filled 1.02",0,price,Alpha,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_ptl_3(int timeframe=0,int bar=0,int IndexBuffer=0,int SlowLength=7,double SlowPipDisplace=0.0,int FastLength=3,double FastPipDisplace=0.0) //
//Buffer 12  主趋势 上升-1 下降1 灰色0  13次趋势 不考虑灰色  上升-1 下降1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/ptl 3.1",0,"",SlowLength,SlowPipDisplace,FastLength,FastPipDisplace,"",true,0,2,7451452,3937500,"",true,1,2,true,30720,120,9470064,"",true,false,3,3329330,9662683,159,159,"",false,false,false,false,false,false,"alert2.wav","",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_precision_trend(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 3 趋势 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/precision trend 2.2 (alerts)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_mega_fx_profit(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 0 指标值 不太准   1上升值 2下降值  1=0下降 2=0上升    1=4上升箭头 2=5下降 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/mega-fx-profit-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_massive_fx_profit(int timeframe=0,int bar=0,int IndexBuffer=0) //
//Buffer 1=0 上升 0=0下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/massive-fx-profit-indicator",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Fisher(int timeframe=0,int bar=1,int IndexBuffer=0) //
//Buffer 1=0 上升 0=0下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Fisher",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_forex_sweepmod(int timeframe=0,int bar=0,int IndexBuffer=0) // 2 快线值
//Buffer 横线 5=3 上升 6=2 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/forex sweepmod V2.2",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_OscillationBreakout(int timeframe=0,int bar=1,int IndexBuffer=4) //震荡突破指标
//Buffer 4 指标值 2 下降水平位 负值  3上升水平位 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/震荡突破指标",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_MACD_MTI(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 4 强下降箭头 5 弱下降箭头 6 弱上升箭头 7 强上升箭头
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/MACD_Momentum_&_Trend_Index_1.031",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_PPO(int timeframe=0,int bar=0,int IndexBuffer=0,int TimeFrame=0,int inpFastPeriod=9,int inpSlowPeriod=26,int inpSignPeriod=9,int inpPrice=0,int ColorOn=0) // 
//Buffer 6主趋势 依据柱的颜色 不管在上面还是下面 1上升 -1 下降  6白色虚线值  2指标值
  { 
   return(NormalizeDouble(iCustom(NULL,timeframe,"! Percentage Price Oscillator (mtf)",TimeFrame,0,inpFastPeriod,inpSlowPeriod,inpSignPeriod,inpPrice,ColorOn,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_TMA_centered_MACD(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 7 趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/TMA centered MACD v1 MTF TT",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_agimat_reversal(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0 !=0.0时 上升箭头   1 !=0.0时 下降箭头
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/agimat-reversal-alert-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_3_bars_high_low(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 1<10000000 上升   1 >10000000 时 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/3-bars-high-low-indicator",500,50,5,false,false,false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_heiken_ashi_kuskus(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 4 趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/heiken ashi kuskus",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_BBand_Stop_Alert(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 0 !=-1 上升 0 =-1 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/BBand Stop Alert",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_4tf_ergodic_cci(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 8 趋势 8=-1 下降 8=1 上升 其他状态 8=0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/4-tf-ergodic-cci-arrows-alerts",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_AMA_bands(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 0 中间主线值 1有值=上升箭头 2有值 下降箭头 3有值 打叉  123有值时<10000000  4 内bb up值 5内bb down值    6 外bb up值 7 外bb down值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/AMA bands",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_PB_Channel(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 1 上线值 2 下线值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/PB Channel",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_all_macd_adaptive_mtf(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 9 趋势  阴影重叠大的区域 不是只看颜色的 缓冲的K线也算上了
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/all-macd-adaptive-mtf-indicator",500,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_ama_slope(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0 
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/ama-slope-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_ama_optimized(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0 线值  1!=0 上升箭头 2!=0 下降箭头
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/ama-optimized-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_ahoora(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 1 趋势 没有颜色变化时 出现的V型 会是空值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/ahoora-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_afl_winner(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0 上升柱 1 下降柱  2 柱体的下端值  到达100时 有时 绘图不显示
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/afl-winner-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_dz_adx_trend(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 10 趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"! dz adx trend - avgs smoothed (mtf + alerts + arrows + divergence + btn)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_60_second_trading(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0!=0 上升箭头 1!=0 下降箭头 其他时间0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/60-second-trading-signals",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_3_ma_cross(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 9 10 11 趋势 9是菱形 10是箭头 11未测试
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/3-ma-cross-with-alert-mtf",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_FS30_8(int timeframe=0,int bar=1,int IndexBuffer=0,int MaMetod=2,int MaPeriod=6,int MaMetod2=3,int MaPeriod2=2) // 
//Buffer 0<1 上升  0>1 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/#FS30_8",MaMetod,MaPeriod,MaMetod2,MaPeriod2,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Forexsignal30(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 6 趋势 信号是反的 -1 上升 1下降  信号在上下顶点时 会变化一下信号 如果没变颜色 那就只有一根K线变信号
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Forexsignal30.1",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Kingfisher_Net(int timeframe=0,int bar=1,int IndexBuffer=0,int period=55,int smooth=11,bool UseHTFFisher=true,int userHTF=60,int HTFperiod=55,int HTFsmooth=11,int MainFisherSmoothing=0,int HTFFisherSmoothing=0,double ATRMultiplier=1.4) // 
//Buffer   2 小周期 指标值 开单用   5 大周期 指标值 共振用 在顶部=10 底部=-10 中间0值线  userHTF的值 是多少分钟数 5 15 60 240   userHTF最后两个参数值 100001 100002
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Kingfisher's Net MTF nrp 1.5",period,smooth,UseHTFFisher,userHTF,HTFperiod,HTFsmooth,MainFisherSmoothing,HTFFisherSmoothing,500,false,false,false,false,65280,255,233,234,2,ATRMultiplier,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_adx_trend_mtf(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 6 7 8 趋势 6 0之上 粗柱信号 上升1下降-1    7和6是相反的信号不需要    8 trend 箭头 以0线为标准
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/adx trend (mtf + arrows + alerts)",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_MT4_X_CCI_TREND(int timeframe=0,int bar=1,int IndexBuffer=4) // 
//Buffer 4 指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/!!!-MT4 X-CCI TREND-03",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Black_Levels(int timeframe=0,int bar=1,int IndexBuffer=100) // 
//Buffer 100 指标 最近的一个信号方向  上升 =1  下降 =0 只寻找最近3根K线
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Black Levels+","",5,0,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_CCI_NUF_v5(int timeframe=0,int bar=0,int IndexBuffer=8) // 
//Buffer 8 指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/CCI_NUF_v5",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_bollinger_band_bars(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer  0open  1close 2High 3Low 4上轨 5下轨
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/bollinger-band-bars",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_div_stochv5(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 8 指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/div-stochv5-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_colorzerolagrvi(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 2有值 上升 3有值下降    4<1 上升 8 <1 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/colorzerolagrvi",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_cynthias_trend(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 2<3 上升 2>3 下降  不参考引线
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/cynthias-trend-bars",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_cSuper_Trend(int timeframe=0,int bar=0,int IndexBuffer=0) // 
//Buffer 3 趋势
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/cSuper Trend",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_thv3_trix(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 6 信号线值 7主线值  0有值 主线上升 1有值主线下降 2有值信号线上升 3有值信号线下降 4有值信号线上升箭头 5有值信号线下降箭头  
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/thv3 trix called",true,IndexBuffer,bar),8));
  }
//+------------------------------------------------------------------+
double index_chaos_oscillator(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 2=1 上升 2=0 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/chaos-oscillator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_cCandle_Shadow(int timeframe=0,int bar=1,int IndexBuffer=0,int MaMetod=3,int MaPeriod=10) // 
//Buffer 0<1 上升 0>1 下降
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/cCandle Shadow",MaMetod,MaPeriod,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_dynamic_cycle(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 4 箭头 趋势 没有时 等于空值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/dynamic-cycle-explorer-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_demark_v1(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0!=0 下降  1！=0 上升  没信号 ==0
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/demark-v1-01-indicator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Cafe_5(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 0<1 下降 0>1 上升
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Cafe 5",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_dss_oscillator(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 1=2 下降 1!=2 上升   0指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/dss-oscillator",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_Chaos_Visual_averages(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 1=2 下降 1!=2 上升   0指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/Chaos Visual averages 1.43",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_divergence_recognition(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 6 指标值  2!=空值 上升中 5!=空值 下降中  3!=空值 下降可能暂缓  4!=空值 上升可能暂缓  
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/divergence-recognition-indicator",1000,250,IndexBuffer,bar),8));
  }
//+------------------------------------------------------------------+
double index_rsx_nrp_alerts(int timeframe=0,int bar=1,int IndexBuffer=0) // 
//Buffer 3 趋势 0 指标值
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"Custom/Favorites2/rsx nrp_alerts",IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+
double index_candles_variations(int timeframe=0,int bar=1,int IndexBuffer=0, int TimeFrame=0,int calcOn=0,int MAPeriod=1,int MAType=0) // 
//Buffer  0123是 K线的值 O=2 C=3 阳线时 H=1 L=0 阴线时反过来 H=0 L=1  4是趋势 趋势是反的 上升 -1 下降 1
  {
   return(NormalizeDouble(iCustom(NULL,timeframe,"candles(+variations+BT)1.1",TimeFrame,calcOn,"",MAPeriod,MAType,"",false,IndexBuffer,bar),_Digits));
  }
//+------------------------------------------------------------------+










