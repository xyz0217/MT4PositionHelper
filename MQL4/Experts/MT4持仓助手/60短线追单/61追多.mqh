// 需要把这个文件 引入到主EA里 下面的自定义函数 如果不需要运用代码 不用引入主EA里
#define zs61 33 //批量生成菜单 的数量
bool mzs61_t1[zs61];
bool mzs61_t2[zs61];
bool mzs61_t3[zs61];
bool mzs61_t4[zs61];
bool mzs61_t5[zs61];
bool mzs61_t6[zs61];
bool mzs61_t7[zs61];
bool b61zuiduo,b61zhuiduo=true,b61zhuiduo1=true;
double d61lot=0.01;
double zdiLow, zdiHigh; // zj1K 最近一根k线
datetime zdiLow_t;//最低一个K线的时间
bool B61;
int B61_activate;//副面板 短线追单 当打开其中一个菜单时  后台激活 其他所有菜单 以保证 不同模块之间的 程序调用
bool b61onetimes=true;
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void OCE61(const int id, const long &lparam, const double &dparam, const string &sparam)//模拟OnChartEvent函数 需要把函数放到主EA的OnChartEvent里
  {

   if(!B[61])
      return;
   string p2 = p  + "61_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam==p2+"k")
        {
         b61zuiduo=!b61zuiduo;
         otxt(sparam, (b61zuiduo) ? "追多 主开关 启用√" : "追多 主开关 停止×");
         obg(sparam, (b61zuiduo) ? cr : c0);
         return;
        }
      if(sparam==p2+"zd")
        {
         b61zhuiduo=!b61zhuiduo;
         otxt(sparam, (b61zhuiduo) ? "允许 开仓√" : "禁止 开仓×");
         obg(sparam, (b61zhuiduo) ? cr : c0);
         return;
        }
      if(sparam==p2+"onetimes")
        {
         b61onetimes=!b61onetimes;
         otxt(sparam, (b61onetimes) ? "功能 单次有效" : "功能 多次有效");
         obg(sparam, (b61onetimes) ? cr : c0);
         return;
        }
      ////////////////////////////
      if(sparam==p2+"t3_0")
        {
         monidianji( "onB1");
        }
      if(sparam==p2+"t3_1")
        {
         monidianji( "onB2");
        }
      if(sparam==p2+"t3_2")
        {
         monidianji( "onCA2");
        }
      if(sparam==p2+"t3_3")
        {
         monidianji( "onAC13");
        }
      if(sparam==p2+"t5_6")
        {
         if(ObjectFind(0,"M_LR")!=0)
           {
            PlaySound("stops.wav");
            comment4("未加载指标TRO_Linear_Regression_Auto.ex4");
            mzs61_t5[6]=FALSE;
            return;
           }
        }
      if(sparam==p2+"t5_11")
        {
         if(ObjectFind(0,"aII_SupDem"+(string)_Period+"DNZONE1")!=0)
           {
            PlaySound("stops.wav");
            comment4("未加载指标 Supply-Demand-Zones ahtf BT 2");
            mzs61_t5[11]=FALSE;
            return;
           }
        }
      if(sparam==p2+"t5_12")
        {
         if(GlobalVariableCheck("MT4PositionHelper"+_Symbol+"aII_SupDem1DNZONE1"))
           {
            PlaySound("stops.wav");
            comment4("未加载预存的 一分钟模版");
            mzs61_t5[12]=FALSE;
            return;
           }
        }
      //////////////////////////////////////////// 循环查找按下的按钮 并改变背景色
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t1_"+IntegerToString(i))
           {
            mzs61_t1[i] = !mzs61_t1[i];
            obg(sparam, (mzs61_t1[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t2_"+IntegerToString(i))
           {
            mzs61_t2[i] = !mzs61_t2[i];
            obg(sparam, (mzs61_t2[i]) ? cr : c0);//可以使用 c1 : c0
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t3_"+IntegerToString(i))
           {
            mzs61_t3[i] = !mzs61_t3[i];
            obg(sparam, (mzs61_t3[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t4_"+IntegerToString(i))
           {
            mzs61_t4[i] = !mzs61_t4[i];
            obg(sparam, (mzs61_t4[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t5_"+IntegerToString(i))
           {
            mzs61_t5[i] = !mzs61_t5[i];
            obg(sparam, (mzs61_t5[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t6_"+IntegerToString(i))
           {
            mzs61_t6[i] = !mzs61_t6[i];
            obg(sparam, (mzs61_t6[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t7_"+IntegerToString(i))
           {
            mzs61_t7[i] = !mzs61_t7[i];
            obg(sparam, (mzs61_t7[i]) ? cr : c0);
           }
        }
      /////////////////////////////////////////////
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      if(sparam==p2+"lot")
        {
         d61lot = sd(otxt(sparam));
         if(d61lot < 0.01)
            d61lot = 0.01;
         otxt(sparam, ds2(d61lot));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
void menu61()//生成图形 按钮或 编辑框 需要引入到 主菜单.mqh 里面 启用
  {
   int inx = 61;
   string p2 = p  + "61_";
////////////////////////////////
   string table[zs61][3] =// 开仓
     {
        {"", "一分钟开一次", "一分钟收盘后 判断 当前周期次K线收阳 当前未收盘K线 也是阳线 开一次"},
        {"", "上升途中收一根阴线", "上升途中收了一根阴线 它前一根是阳线 在这根阴线的实体部分 上中下 开三单"},
        {"", "XARDg-RSIOMA指标", "XARDg-RSIOMA指标 提示 处于上升区间时 才允许开多 \n XARDg-RSIOMA指标 加载 可以新开一个窗口加载 选择同样的周期 不影响EA读取"},
        {"", "收阳线时开一单", "收阳线时 默认开一单 止损参数使用a1"},
        {"", "一分钟开一单(时间)", "一分钟收盘时 开一单 只参考时间"},
        {"", "收线后开一单(时间)", "当前周期K线 收线后开一单 只参考时间"},
        {"", "一分钟开三单(时间)", "一分钟开三单 只参考时间"},
        {"", "Breakout_M1回踩开", "参考指标 XU v6-Breakout.ex4 一分钟图表的指标值 回踩箱体时 开一Buy单 参数在 c7 填整数 正负已自动计算  "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", ""},
        {"", "", "未设置"},
        {"", "", "未设置"},

     };
   string table2[zs61][3] =//止损
     {

        {"", "回撤过大禁止开仓", "回撤过大 临时 禁止开仓 默认暂停3根K线时间 参数在后面b0 "},
        {"", "MT TL趋势止损", "#MT TrendLine 指标 加载后 看到 红色太阳 标志的趋势方向突破后止损 或者出现反转信号时 直接平仓\n注意 由于信号的延迟 平仓位置不会好 "},
        {"", "MT TL最近低点止损", "#MT TrendLine 指标 最近的低点支撑被突破 平仓 灵敏度更高 但在震荡行情 错误的概率较高 60s运行一次"},
        {"", "未设置", "未设置"},
        {"", "GT F收线反转平仓", "GT SC ENTRY F 指标 收线后 提示 下降箭头时 平多单\n指标存放的位置 Indicators Custom Favorites 确认指标放到了位置"},
        {"", "平均K线1K反转平仓", "平均K线图 Heiken Ashi 最近一根K线实体反转平仓 指标在Indicators下 ! heiken ashi.. 这个指标不能移动位置和改名 参数a5"},
        {"", "平均K线2K反转平仓", "平均K线图 Heiken Ashi 最近二根K线实体反转平仓 当前周期 收线后运行一次"},
        {"", "", "未设置"},
        {"", "sfi指标反转平仓", "参考指标sfi-indicator-entry-and-exit 一分钟运行一次"},
        {"", "", "参考指标Gann_HiLo activator bars on jurik_mtf+alerts 2 nmc 颜色反转平仓 一次有效\n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "avgs_z_score平仓", "参考指标avgs z - score (mtf + alerts + arrows) 主变色线 变色如果在0值之下无效 一次有效 指标在Indicators根目录 参数在主EA参数 i4 后面一整行 "},
        {"", "Gann_HiLo_HA平仓", "参考指标adaptive Gann High-Low activator jma Heiken Ashi arrows-bars-1.01 颜色反转平仓 一次有效 有两个同名的指标可以一起加载 \n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "   "},
     };
   string table3[zs61][3] =//止盈
     {

        {"", "MBFX指标自动平仓", "根据MBFX指标数值 自动平仓 参数在 主参数e1 f1"},
        {"", "MBFX提示反转平仓", "MBFX指标 出现 亮黄色 反转信号时 平仓 MBFX是震荡指标 行情单边时 请勿使用"},
        {"", "Breakout指标平仓", "Breakout指标突破箱体 触及100%时平仓 参数在 主参数e2"},
        {"", "布林带上下轨平仓", "触及布林带上下轨平仓 有止损 小心启动 提前按住右Shift 再点 定时器中运行"},
        {"", "GT F实时反转平仓", "GT SC ENTRY F 指标 一分钟判断一次 提示 下降箭头时 平多单\n指标存放的位置 Indicators Custom Favorites 确认指标放到了位置"},
        {"", "IMDB FX反转平仓", "IMDB FX 指标 反转时 平仓 一分钟判断一次\n指标存放的位置 Indicators Custom Favorites 确认指标放到了位置"},
        {"", "抛物线反转平仓", "AdvancedParabolic_v2_2 抛物线 指标 反转时 平仓 一分钟判断一次\n指标存放的位置  Indicators Custom Favorites 确认指标放到了位置"},
        {"", "ATS_V5反转平仓", "ATS V5 B5指标先加载好  其中参数ATS Trend Line =Show 开启后再启动 反转时 平仓 一分钟判断一次/n 指标存放的位置  Indicators Custom Favorites"},
        {"", "TTM scalper反转平仓", "参考 TTM scalper 一分钟运行一次 适合单边行情 三根K线之内 有失误可能 不能在一分钟图表运行 "},
        {"", "waddah attar反转平", "参考指标waddah attar explosion averages nmc alerts + arrows 2_5 当出现反向颜色柱时 平仓 不论柱多高 再小也平 参数在主EA参数i3开始往后 一整行都是  "},
        {"", "waddah attar低于黄线", "同上 当柱子低于黄色线时  平仓  黄色线 是指标的布林带参数 控制的 开启后 上面的反转平 也会自动开启 \n这个指标可以调出箭头 做参考 指标可以在一分钟周期运行 更及时的平仓"},
        {"", "waddah attar低于蓝线", "同上 当柱子低于蓝线时  平仓  蓝色线 是指标的ATR参数 控制的 开启后 上面的反转平 也会自动开启 \n这个指标可以调出箭头 做参考 指标可以在一分钟周期运行 更及时的平仓"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "    "},
     };
   string table4[zs61][3] =//平仓
     {

        {"", "回撤过大收线平仓", "追Buy 回撤力度过大 突破了最近几个K线的最低点 收线后平仓 并关闭追单 参数在后面"},
        {"", "回撤过大回踩平仓", "追Buy 回撤力度过大 暂停追单 等待回踩 突破最近几根K线的开盘价 全平仓 参数d1"},
        {"", "XARDg-RSIOMA指标反转时", "XARDg-RSIOMA指标 反转时 平仓 启动前请确认当前是上升区间 不然马上就会触发平仓"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "ATS_V5 1K反转平仓", "ATS V5 B5指标 HA 平均K线图 颜色 反转的第一根K线 平仓 需要提前 加载 A_MT4持仓助手ATS_V5指标模板 不要直接开启"},
        {"", "XU ma反转平", "参考XU ma (filter + eAverages) 指标 K线颜色反转平仓 参数在EA主参数 i0快均线 j0慢均线 k0 l0 后两个参数不精通的话 不要修改 "},
        {"", "XU ma潜在反转平", "参考XU ma (filter + eAverages) 指标 第二个参数 修改成 All Signals  K线颜色变白 存在潜在反转时平仓 灵敏度高 慎用 适合单边快行情 "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "   "},
     };

   string table5[zs61][3] =//平仓
     {
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "Breakout_M1止盈平", "Breakout指标 平仓 1分钟图 模式 计算的是 1分钟图上的指标值 大于多少平仓 不参考当前周期 仅手动短线应急用 一次有效 参数后边在 b2 指标参数在主参数hh2"},
        {"", "88_filter平仓", "参考88_filter.ex4 过滤器指标平仓 参数在EA主参数 i1指标第一个参数默认15   j1指标值超过多少开始平仓默认6 这个值看你交易的品种周期 改成合适的  "},
        {"", "Peak平仓", "参考Peak.ex4 过滤器指标平仓 参数在EA主参数 i2指标第一个参数默认150   j2指标值超过多少开始平仓默认25 这个值看你交易的品种周期 改成合适的"},
        {"", "Peak_n_Valley平", "参考指标Peak_n_Valley AA YR+TT 出现反向信号时 平仓  短线用\n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "TRO_Linear平仓", "参考指标 TRO_Linear_Regression_Auto 参数 myLR_length计算最近多根K线 默认300 参数在后面a6止损 b6止盈\n中间线用0表示 往上1 2 3往下 -1 -2 -3 "},
        {"", "m oscillator平仓", "参考指标m oscillator (mtf + alerts + arrows) 参数a7指标值超过多少平仓 b7指标第二个参数 周期 "},
        {"", "Trend scalp超过平", "参考指标Trend scalp (mtf + arrows + alerts) 指标值超过多少平仓 参数在后面e8 \n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "Trend scalp反转平", "参考指标Trend scalp (mtf + arrows + alerts) 指标值超过 Level线后 指标值出现拐头 平仓  "},
        {"", "Trend scalp回测平", "参考指标Trend scalp (mtf + arrows + alerts) 指标值超过 Level线后 又拐头回到Level线之下 平仓"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "   "},
     };
   string table6[zs61][3] =//平仓
     {
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "Breakout_M1止损平", "Breakout指标 平仓 1分钟图 模式 计算的是 1分钟图上的指标值 追单回测 低于多少平 不参考当前周期 仅手动短线应急用 一次有效 参数后边在 c2 指标参数在主参数hh2"},
        {"", "channel_signal止损平", "参考指标 channel-signal 的箭头 参考的是次箭头 最近3根K线附近的箭头会 变动  不参考 一次有效"},
        {"", "channel_signal止盈平", "慎用 参考指标 channel-signal 在当前K线出现阻力箭头时 只能在 短线震荡行情中 使用 因为 箭头很容易出现 只适合矩形震荡时用 一次有效"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
     };
   string table7[zs61][3] =//平仓
     {
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "MBFX_M1止盈平", "参考一分钟图表 MBFX指标的值 止盈平仓 参数 在主参数 e1 f1"},
     };
   string ostr_a[zs61][3] =//
     {

        {"", "", "一分钟开一次 参数 开仓时取最近几根K线的 最低 最高点 加偏移 设止损"},// 0
        {"", "", "下降途中收一根阴线 参数 开仓时取最近几根K线的 最低 最高点 加偏移 设止损"},// 1
        {"", "", "一分钟开一次 参数 开仓个数 限制 "},// 0
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "平均K线1K反转平仓 Heiken Ashi 上升或下降途中 遇到第一个反向K线 忽略一次 计数 最大忽略2次 再大就没有意义了"},// 5
        {"", "", "TRO_Linear平仓 止损在指标的哪条线 中间线用0表示 往上1 2 3往下 -1 -2 -3 默认-3 最下面的那条线 "},// 6
        {"", "", "m oscillator平仓 参数 指标值超过多少平仓 "},// 7
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", ""},// 9
        {"", "", ""},// 9
        {"", "", ""},// 9
        {"", "", ""},// 9
        {"", "", ""},// 9
        {"", "", ""},// 9
        {"", "", ""},// 9
        {"", "", "参数 可编辑"},// 9

     } ;

   string ostr_b[zs61][3] =//
     {

        {"", "", "回撤过大禁止开仓 参数 可编辑 回撤突破最近多少根K线的最低点 计算使用右边的c0参数 这个值要小于它"},// 0
        {"", "", "参数 可编辑"},// 1
        {"", "", "Breakout_M1止盈平仓 参数  大于多少 百分比 平 只需要填0-100 整数 正负已自动计算"},// 2
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", "TRO_Linear平仓 止盈在指标的哪条线 中间线用0表示 往上1 2 3往下 -1 -2 -3 默认2 上面 倒数第二条线"},// 6
        {"", "", "m oscillator平仓 指标第二个参数 Period 周期 默认32"},// 7
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        
                {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        
        {"", "", ""},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
     } ;

   string ostr_c[zs61][3] =//
     {

        {"", "", "回撤过大收线后平仓参数 统计计算最近几根K线"},// 0
        {"", "", "参数 可编辑"},// 1
        {"", "", "Breakout_M1止损平仓 参数  大于多少 百分比 平仓 只需要填0-100 整数 正负已自动计算"},// 2
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "Breakout_M1回踩开 指标参数 百分比 默认90"},// 7
        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", ""},// 7
        {"", "", ""},// 9
        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", ""},// 7
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 9
     } ;

   string ostr_d[zs61][3] =//
     {

        {"", "", "回撤过大收线后平仓参数  回撤突破了几根K线 比前面的数字要小一些"},// 0
        {"", "", "回撤过大回踩平仓参数 回踩 突破最近几根K线的开盘价 分母还是c0的参数 "},// 1
        {"", "", "参数 可编辑"},// 2
        {"", "", "参数 可编辑"},// 3
        {"", "", "全局 仅参考时间开仓  开仓时 止损点数 默认0 开仓时不设置止损 "},// 2
        {"", "", "全局 仅参考时间开仓   允许开仓的时间 从几点开始 包含参数的那个小时   使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 7
        {"", "", ""},// 8
        {"", "", " "},// 7
        {"", "", ""},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 7
        {"", "", ""},// 9
     } ;

   string ostr_e[zs61][3] =//
     {

        {"", "", "参数 可编辑"},// 2
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", "全局 仅参考时间开仓 开仓时 止盈点数 默认0 开仓时不设置止盈"},// 2
        {"", "", "全局 仅参考时间开仓 允许开仓的时间   结束于几点 包含参数的那个小时   使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题 "},// 4
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", " Trend scalp超过平 指标值超过多少平仓 参数"},// 9
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 7
        {"", "", ""},// 9

     } ;
   string ostr_f[zs61][3] =//
     {

        {"", "", "参数 可编辑"},// 2
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", ""},// 2
        {"", "", " "},// 4
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
     } ;
////////////////////////////////
   double h = gh, x1 = X[inx], x = x1, y = Y[inx], w = h;
///////////////
   if(B[inx] && B61)//移动子菜单到屏幕外 不删除物件 以在后台能获取到 参数值
     {
      ObjectsDeleteAll(0, p2);
      y = Y[inx];
      B61=false;
     }

   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      if(!B61)
        {
         B61=true;
         y=10000;
         B[inx]=true;
        }
     }
/////////////////////
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(w);//坐标轴移动到 新生成物件的右边
   w = 3;//待生成物件的宽度 如和上一个物件一样 可忽略
   Edit(B[inx], p2 + "lot", ds2(d61lot), "下单手数",  x, y, w, h, false);//false 可编辑
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "shou", "手", "手",  x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "m", "自动追多", "自动追多 标题可拖动 追多 追空 追随 自动化 这些模块 可以同时组合使用 开启开关后 关闭窗口 不影响运行 ",  x, y, w, h);
   x += d(w);
   xm(inx);;//加深 可拖动标题的背景色 和 改变 关闭按键 X Wingdings
   w = 12;
   Edit(B[inx], p2 + "k", (b61zuiduo) ? "追多 主开关 启用√" : "追多 主开关 停止×", "开启或关闭 注意触发下面的平仓功能后  有些开关不是一次有效的 全平Buy单后 功能不会自动关闭\n没有一个Buy单时 此模块只是暂停运行了 并不是功能关闭了 再开仓还是会运行 ",  x, y, w, h);
   obg(p2 + "k", (b61zuiduo) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "zd", (b61zhuiduo) ? "允许 开仓√" : "禁止 开仓×", "不允许开仓 动作  只能启动平仓的功能 ",  x, y, w, h);
   obg(p2 + "zd", (b61zhuiduo) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "onetimes", (b61onetimes) ? "功能 单次有效" : "功能 多次有效", "打开下面的按钮 运行触发一次后 关闭按钮 关闭功能 还是 不关闭 一直有效 再有订单时 继续运行 \n 具体还是以按钮的颜色判断 有些功能 可能不适合连续运行",  x, y, w, h);
   obg(p2 + "onetimes", (b61onetimes) ? cr : c0);
   x = x1;//X坐标轴 移到最左边 准备换行
   y += d(h);//Y坐标轴 下移一个物件高度 换行 重新准备生成物件
   w = 10;//待生成物件的宽度 如和上一个物件一样 可忽略
   Edit(B[inx], p2 + "t1", "开仓条件 t1", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t2", "风控一 t2", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t3", "风控二 t3", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t4", "风控三 t4", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t5", "风控四 t5", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t6", "风控五 t6", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t7", "风控六 t7", "注释 ",  x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "config", "参数设置", "注释 ",  x, y, w, h);
   for(int i=0; i<zs61; i++)
     {
      x = x1;//X坐标轴 移到最左边 准备换行
      y += d(h);//Y坐标轴 下移一个物件高度 换行 重新准备生成物件
      w = 10;//待生成物件的宽度 如和上一个物件一样 可忽略
      Edit(B[inx], p2 +"t1_"+IntegerToString(i), table[i][1], table[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t2_"+IntegerToString(i), table2[i][1], table2[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t3_"+IntegerToString(i), table3[i][1], table3[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t4_"+IntegerToString(i), table4[i][1], table4[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t5_"+IntegerToString(i), table5[i][1], table5[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t6_"+IntegerToString(i), table6[i][1], table6[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t7_"+IntegerToString(i), table7[i][1], table7[i][2],  x, y, w, h);
      x += d(w);
      w = 10;
      Edit(B[inx], p2 + "a"+IntegerToString(i), ostr_a[i][1], ostr_a[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "b"+IntegerToString(i), ostr_b[i][1], ostr_b[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "c"+IntegerToString(i), ostr_c[i][1], ostr_c[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "d"+IntegerToString(i), ostr_d[i][1], ostr_d[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "e"+IntegerToString(i), ostr_e[i][1], ostr_e[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "f"+IntegerToString(i), ostr_f[i][1], ostr_f[i][2],  x, y, w/6, h, false);
     }
   config_R_60();
   if(otxt("p_61_a0")=="")
      otxt("p_61_a0", "7");
   if(otxt("p_61_a1")=="")
      otxt("p_61_a1", "4");
   if(otxt("p_61_a2")=="")
      otxt("p_61_a2", "50");
   if(otxt("p_61_c0")=="")
      otxt("p_61_c0", "9");
   if(otxt("p_61_d0")=="")
      otxt("p_61_d0", "5");
   if(otxt("p_61_b0")=="")
      otxt("p_61_b0", "2");
   if(otxt("p_61_d1")=="")
      otxt("p_61_d1", "3");
   if(otxt("p_61_a5")=="")
      otxt("p_61_a5", "1");

   if(otxt("p_61_b2")=="")
      otxt("p_61_b2", "90");
   if(otxt("p_61_c2")=="")
      otxt("p_61_c2", "80");

   if(otxt("p_61_d4")=="")
      otxt("p_61_d4", "0");
   if(otxt("p_61_e4")=="")
      otxt("p_61_e4", "0");

   if(otxt("p_61_d5")=="")
      otxt("p_61_d5", "1");
   if(otxt("p_61_e5")=="")
      otxt("p_61_e5", "23");

   if(otxt("p_61_a6")=="")
      otxt("p_61_a6", "-3");
   if(otxt("p_61_b6")=="")
      otxt("p_61_b6", "2");

   if(otxt("p_61_a7")=="")
      otxt("p_61_a7", "26");
   if(otxt("p_61_b7")=="")
      otxt("p_61_b7", "32");



   if(otxt("p_61_a16")=="")
      otxt("p_61_a16", "2");
   if(otxt("p_61_b16")=="")
      otxt("p_61_b16", "1");

   if(otxt("p_61_c13")=="")
      otxt("p_61_c13", "2");
   if(otxt("p_61_d13")=="")
      otxt("p_61_d13", "10");

   if(otxt("p_61_c14")=="")
      otxt("p_61_c14", "2");
   if(otxt("p_61_d14")=="")
      otxt("p_61_d14", "10");

   if(otxt("p_61_e8")=="")
      otxt("p_61_e8", "150");
   if(otxt("p_61_d12")=="")
      otxt("p_61_d12", "1");
   if(otxt("p_61_c7")=="")
      otxt("p_61_c7", "90");

   if(otxt("p_61_a11")=="")
      otxt("p_61_a11", "0");
   if(otxt("p_61_a12")=="")
      otxt("p_61_a12", "0");
////////////////////////////////////////////重绘后 循环查找按下的按钮 并改变背景色
   for(int i = 0; i < zs61; i++)
     {
      obg(p2 + "t1_"+IntegerToString(i), (mzs61_t1[i]) ? cr : c0);
      obg(p2 + "t2_"+IntegerToString(i), (mzs61_t2[i]) ? cr : c0);
      obg(p2 + "t3_"+IntegerToString(i), (mzs61_t3[i]) ? cr : c0);
      obg(p2 + "t4_"+IntegerToString(i), (mzs61_t4[i]) ? cr : c0);
      obg(p2 + "t5_"+IntegerToString(i), (mzs61_t5[i]) ? cr : c0);
      obg(p2 + "t6_"+IntegerToString(i), (mzs61_t6[i]) ? cr : c0);
      obg(p2 + "t7_"+IntegerToString(i), (mzs61_t7[i]) ? cr : c0);
     }
/////////////////////////////////////////////
   if(B61)
      B[inx]=false;
//////////
  }
////////////////////
/*
void OnTick61()//需要在OnTick里运行的代码 需要把函数放到主EA的OnTick里
  {

  }
//+------------------------------------------------------------------+
void OnTimer61()//需要在OnTimer里运行的代码 需要把函数放到主EA的OnTimer里
  {

  }*/
//+------------------------------------------------------------------+
void fw61(const int fh)//保存参数到本地文件 需要添加到 00全局\参数文件读写.mqh
  {
   FileWrite(fh, d61lot);
   FileWrite(fh, d63lot);
   FileWrite(fh, d64lot);
  }
//+------------------------------------------------------------------+
void fr61(const int fh)//读取本地配置文件
  {
   d61lot=(double)FileReadString(fh);
   d63lot=(double)FileReadString(fh);
   d64lot=(double)FileReadString(fh);
  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_W_60()//写入配置文件
  {
   string m_FileName = "MT4PositionHelper\\config_60.txt";
   if(FileIsExist(m_FileName))
      FileDelete(m_FileName);//先删除,再重新创建
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE, ',', CP_UTF8);
   if(fh == INVALID_HANDLE)
     {
      error();
     }
   else
     {
      ///////////////////////一行一行写入变量的参数 读取时 也要一一对应的读取 参数  由于没有保存 变量名 所以顺序很重要
      for(int i = 0; i < zs61; i++)//
         FileWrite(fh, otxt("p_61_a"+is(i)));
      for(int i = 0; i < zs61; i++)//
         FileWrite(fh, otxt("p_61_b"+is(i)));
      for(int i = 0; i < zs61; i++)//
         FileWrite(fh, otxt("p_61_c"+is(i)));
      for(int i = 0; i < zs61; i++)//
         FileWrite(fh, otxt("p_61_d"+is(i)));
      for(int i = 0; i < zs61; i++)//
         FileWrite(fh, otxt("p_61_e"+is(i)));
      for(int i = 0; i < zs61; i++)//
         FileWrite(fh, otxt("p_61_f"+is(i)));

      ////////////////////////
      FileClose(fh);//关闭文件
     }
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_R_60()//读取配置文件
  {
   string m_FileName = "MT4PositionHelper\\config_60.txt";
   if(!FileIsExist(m_FileName))
      return;
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE, ',', CP_UTF8);
   if(fh == INVALID_HANDLE)
     {
      error();
     }
   else
     {
      while(!FileIsEnding(fh))//一行一行读取参数 每一行都要有对应的变量接收参数 和写入时的顺序一样才行 如果不到文件末尾就 一直向下寻找
        {
         for(int i = 0; i < zs61; i++)//
            otxt("p_61_a"+is(i), FileReadString(fh));
         for(int i = 0; i < zs61; i++)//
            otxt("p_61_b"+is(i), FileReadString(fh));
         for(int i = 0; i < zs61; i++)//
            otxt("p_61_c"+is(i), FileReadString(fh));
         for(int i = 0; i < zs61; i++)//
            otxt("p_61_d"+is(i), FileReadString(fh));
         for(int i = 0; i < zs61; i++)//
            otxt("p_61_e"+is(i), FileReadString(fh));
         for(int i = 0; i < zs61; i++)//
            otxt("p_61_f"+is(i), FileReadString(fh));
        }
      FileClose(fh);//关闭文件
     }
  }
//+------------------------------------------------------------------+
