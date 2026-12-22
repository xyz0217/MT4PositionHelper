// 需要把这个文件 引入到主EA里 下面的自定义函数 如果不需要运用代码 不用引入主EA里
#define zs64 33 //批量生成菜单 的数量
bool mzs64_t1[zs64];
bool mzs64_t2[zs64];
bool mzs64_t3[zs64];
bool mzs64_t4[zs64];
bool mzs64_t5[zs64];
bool mzs64_t6[zs64];
bool mzs64_t7[zs64];
double d64lot=0.01;
bool b64zhu,b64zhuiduo=true,b64zhuikong=true,b64zhuiduo1=true,b64zhuikong1=true,b64zhuiduo2=true,b64zhuikong2=true;
double d64_Equity,d64_Equity_bfb,d64_Profit,d64_Profit_bfb,d64_Profit_sl,d64_Profit_bfb_sl;
bool B64;
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void OCE64(const int id, const long &lparam, const double &dparam, const string &sparam)//模拟OnChartEvent函数 需要把函数放到主EA的OnChartEvent里
  {

   if(!B[64])
      return;
   string p2 = p  + "64_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam==p2+"k")
        {
         b64zhu=!b64zhu;
         otxt(sparam, (b64zhu) ? "主开关 启用√" : "主开关 停止×");
         obg(sparam, (b64zhu) ? cr : c0);
         Print((b64zhu) ? "64 自动化交易 主开关 手动开启" : "64 自动化交易 主开关 手动关闭");
         return;
        }

      if(sparam==p2+"zd")
        {
         b64zhuiduo=!b64zhuiduo;
         otxt(sparam, (b64zhuiduo) ? "追多 启用√" : "追多 停止×");
         obg(sparam, (b64zhuiduo) ? cr : c0);
         return;
        }
      if(sparam==p2+"zk")
        {
         b64zhuikong=!b64zhuikong;
         otxt(sparam, (b64zhuikong) ? "追空 启用√" : "追空 停止×");
         obg(sparam, (b64zhuikong) ? cr : c0);
         return;
        }
      ////////////////////////////
      if(sparam==p2+"t7_8")
        {
         d64_Profit_bfb=otxtd("p_64_a8");
         d64_Profit_bfb_sl=otxtd("p_64_b8");
        }
      if(sparam==p2+"t7_9")
        {
         d64_Profit=otxtd("p_64_a9");
         d64_Profit_sl=otxtd("p_64_b9");
        }

      //////////////////////////////////////////// 循环查找按下的按钮 并改变背景色
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t1_"+IntegerToString(i))
           {
            mzs64_t1[i] = !mzs64_t1[i];
            obg(sparam, (mzs64_t1[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t2_"+IntegerToString(i))
           {
            mzs64_t2[i] = !mzs64_t2[i];
            obg(sparam, (mzs64_t2[i]) ? cr : c0);//可以使用 c1 : c0
           }
        }
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t3_"+IntegerToString(i))
           {
            mzs64_t3[i] = !mzs64_t3[i];
            obg(sparam, (mzs64_t3[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t4_"+IntegerToString(i))
           {
            mzs64_t4[i] = !mzs64_t4[i];
            obg(sparam, (mzs64_t4[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t5_"+IntegerToString(i))
           {
            mzs64_t5[i] = !mzs64_t5[i];
            obg(sparam, (mzs64_t5[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t6_"+IntegerToString(i))
           {
            mzs64_t6[i] = !mzs64_t6[i];
            obg(sparam, (mzs64_t6[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs64; i++)
        {
         if(sparam == p2 +"t7_"+IntegerToString(i))
           {
            mzs64_t7[i] = !mzs64_t7[i];
            obg(sparam, (mzs64_t7[i]) ? cr : c0);
           }
        }
      /////////////////////////////////////////////
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      if(sparam==p2+"lot")
        {
         d64lot = sd(otxt(sparam));
         if(d64lot < 0.01)
            d64lot = 0.01;
         otxt(sparam, ds2(d64lot));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
void menu64()//生成图形 按钮或 编辑框 需要引入到 主菜单.mqh 里面 启用
  {
   int inx = 64;
   string p2 = p  + "64_";
////////////////////////////////
   string table[zs64][3] =// 开仓
     {

        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
     };
   string table2[zs64][3] =//止损
     {


        {"", "神龙通道", "参考指标 MHDMT_ZT_Cracked 指标需要在根目录有两个辅助指标 MHDMT_XMA和MHDMT_GRAY_BELT\n 有两个相似的指标 带中文的可以在副MT4上加载查看 效果更好 不能在有EA的图表使用 参数在a10 指标有重绘"},
     };
   string table3[zs64][3] =//止盈
     {


        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
     };
   string table4[zs64][3] =//平仓
     {

        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
     };

   string table5[zs64][3] =//平仓
     {
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
     };
   string table6[zs64][3] =//平仓
     {
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
     };
   string table7[zs64][3] =//平仓
     {
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "未设置", "未设置"},
        {"", "每日盈利目标 %", "每日盈利目标 百分比 达到后 全平仓 关闭总开关 第二天自动恢复运行 从点击按钮启动时 保存当时的 账户净值为基础计算 默认1% 参数后面a8 亏损极限在b8 默认 100% 不启用\n控制全部短线追单模块 达到后解除限制 需重新加载"},
        {"", "每日盈利目标 金额", "每日盈利目标 金额 达到后 全平仓 关闭总开关 第二天自动恢复运行 从点击按钮启动时 保存当时的 账户净值为基础计算 默认100 参数后面a9 亏损极限在b9 默认1000\n控制全部短线追单模块 达到后解除限制 需重新加载"},
        {"", "", "未设置"},
        {"", "盈利目标达到后 重启", "每天 达到盈利目标 暂停交易后 感觉行情不错，当日想再手动开启一次 点击这个按钮后 会重置净值 重启交易一次 单次有效 如果当日提前按下按钮 盈利暂停后 会直接再次启动 "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},  
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},   
                {"", "", "未设置"},              
        {"", "今日手动暂停交易", "今日手动暂停交易 MT4 意外关闭 重启 或者 重新加载了MT4 当日不想再开始自动交易   除了主开关不打开 其他都设置好 打开这个按钮  明天会自动开启自动交易 单次有效"},        
     };
   string ostr_a[zs64][3] =//
     {
        {"", "", "全局  自动化交易开仓 止损点数 默认0 开仓时不设置止损 "},// 0

        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "每日盈利目标 百分比 盈利参数 整数1-100"},// 8
        {"", "", "每日盈利目标 金额 盈利参数 整数"},// 9

        {"", "", "神龙通道 参数 指标处在 震荡时 灰色地带时 是否 开仓 默认 0 震荡时禁止开仓  1 震荡时 上下来回开仓"},// 7
        {"", "", "参数 可编辑"},// 9

        {"", "", "参数 可编辑"},// 6
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 9
     } ;

   string ostr_b[zs64][3] =//
     {
        {"", "", "全局  自动化交易开仓 止盈点数 默认0 开仓时不设置止盈 "},// 0

        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "参数 可编辑"},// 7
        {"", "", "参数 可编辑"},// 9
        {"", "", "参数 可编辑"},// 9
        {"", "", "每日盈利目标 百分比 亏损极限参数 整数1-100 默认100% 不启用"},// 8
        {"", "", "每日盈利目标 金额 亏损极限参数 整数 默认999"},// 9
     } ;

   string ostr_c[zs64][3] =//
     {
         {"", "", "全局参数 允许开仓的时间 从几点开始 包含参数的那个小时  自动化交易通用 使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题"},// 0


        {"", "", "参数 可编辑"},// 1
        {"", "", "参数 可编辑"},// 2
        {"", "", "参数 可编辑"},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "参数 可编辑"},// 7

        {"", "", "参数 可编辑"},// 9
     } ;

   string ostr_d[zs64][3] =//
     {

        {"", "", "全局参数 允许开仓的时间 结束于几点 包含参数的那个小时  自动化交易通用 使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题"},// 0

        {"", "", "参数 可编辑"},// 5
        {"", "", "参数 可编辑"},// 6


        {"", "", "参数 可编辑"},// 9
     } ;

   string ostr_e[zs64][3] =//
     {

        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
     } ;
   string ostr_f[zs64][3] =//
     {

        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 9
     } ;
////////////////////////////////
   double h = gh, x1 = X[inx], x = x1, y = Y[inx], w = h;
///////////////
   if(B[inx] && B64)//移动子菜单到屏幕外 不删除物件 以在后台能获取到 参数值
     {
      ObjectsDeleteAll(0, p2);
      y = Y[inx];
      B64=false;
     }

   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      if(!B64)
        {
         B64=true;
         y=10000;
         B[inx]=true;
        }
     }
/////////////////////    
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(w);//坐标轴移动到 新生成物件的右边
   w = 3;//待生成物件的宽度 如和上一个物件一样 可忽略
   Edit(B[inx], p2 + "lot", ds2(d64lot), "下单手数",  x, y, w, h, false);//false 可编辑
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "shou", "手", "手",  x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "m", "自动化交易", " 短线追单 下面的 这几个模块 都是可以组合 开启的 记得分别打开主开关 ",  x, y, w, h);
   x += d(w);
   xm(inx);;//加深 可拖动标题的背景色 和 改变 关闭按键 X Wingdings
   w = 12;
   Edit(B[inx], p2 + "k", (b64zhu) ? "主开关 启用√" : "主开关 停止×", "开启或关闭  ",  x, y, w, h);
   obg(p2 + "k", (b64zhu) ? cr : c0);

   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "zd", (b64zhuiduo) ? "追多 启用√" : "追多 停止×", "追多 开启或关闭 ",  x, y, w, h);
   obg(p2 + "zd", (b64zhuiduo) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "zk", (b64zhuikong) ? "追空 启用√" : "追空 停止×", "追空 开启或关闭 ",  x, y, w, h);
   obg(p2 + "zk", (b64zhuikong) ? cr : c0);

   x = x1;//X坐标轴 移到最左边 准备换行
   y += d(h);//Y坐标轴 下移一个物件高度 换行 重新准备生成物件
   w = 10;//待生成物件的宽度 如和上一个物件一样 可忽略
   Edit(B[inx], p2 + "t1", "自动化测试一 t1", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t2", "自动化测试二 t2", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t3", "自动化测试三 t3", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t4", "自动化测试四 t4", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t5", "自动化测试五 t5", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t6", "风控一 t6", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t7", "风控二 t7", "注释 ",  x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "config", "参数设置", "注释 ",  x, y, w, h);
   for(int i=0; i<zs64; i++)
     {
      x = x1;//X坐标轴 移到最左边 准备换行
      y += d(h);//Y坐标轴 下移一个物件高度 换行 重新准备生成物件
      w = 10;//待生成物件的宽度 如和上一个物件一样 可忽略 下面是循环 宽度是这个参数控制的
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
      w = 10;//待生成物件的宽度 如和上一个物件一样 可忽略 下面是循环 宽度是这个参数控制的
      Edit(B[inx], p2 + "a"+IntegerToString(i), ostr_a[i][1], ostr_a[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "b"+IntegerToString(i), ostr_b[i][1], ostr_b[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "c"+IntegerToString(i), ostr_c[i][1], ostr_c[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "d"+IntegerToString(i), ostr_d[i][1], ostr_d[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "e"+IntegerToString(i), ostr_d[i][1], ostr_e[i][2],  x, y, w/6, h, false);
      x += d(w)/6;
      Edit(B[inx], p2 + "f"+IntegerToString(i), ostr_f[i][1], ostr_f[i][2],  x, y, w/6, h, false);
     }
   config_R_64();


   if(otxt("p_64_a10")=="")
      otxt("p_64_a10", "0");

   if(otxt("p_64_a0")=="")
      otxt("p_64_a0", "0");
   if(otxt("p_64_b0")=="")
      otxt("p_64_b0", "0");



   if(otxt("p_64_c0")=="")
      otxt("p_64_c0", "1");
   if(otxt("p_64_d0")=="")
      otxt("p_64_d0", "18");

   if(otxt("p_64_a8")=="")
      otxt("p_64_a8", "1");
   if(otxt("p_64_a9")=="")
      otxt("p_64_a9", "100");
   if(otxt("p_64_b8")=="")
      otxt("p_64_b8", "100");
   if(otxt("p_64_b9")=="")
      otxt("p_64_b9", "999");

////////////////////////////////////////////重绘后 循环查找按下的按钮 并改变背景色
   for(int i = 0; i < zs64; i++)
     {
      obg(p2 + "t1_"+IntegerToString(i), (mzs64_t1[i]) ? cr : c0);
      obg(p2 + "t2_"+IntegerToString(i), (mzs64_t2[i]) ? cr : c0);
      obg(p2 + "t3_"+IntegerToString(i), (mzs64_t3[i]) ? cr : c0);
      obg(p2 + "t4_"+IntegerToString(i), (mzs64_t4[i]) ? cr : c0);
      obg(p2 + "t5_"+IntegerToString(i), (mzs64_t5[i]) ? cr : c0);
      obg(p2 + "t6_"+IntegerToString(i), (mzs64_t6[i]) ? cr : c0);
      obg(p2 + "t7_"+IntegerToString(i), (mzs64_t7[i]) ? cr : c0);
     }
/////////////////////////////////////////////
   if(B64)
      B[inx]=false;
//////////
  }
////////////////////
/*
void OnTick64()//需要在OnTick里运行的代码 需要把函数放到主EA的OnTick里
  {

  }
//+------------------------------------------------------------------+
void OnTimer64()//需要在OnTimer里运行的代码 需要把函数放到主EA的OnTimer里
  {

  }*/
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_W_64()//写入配置文件
  {
   string m_FileName = "MT4PositionHelper\\config_64.txt";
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
      for(int i = 0; i < zs64; i++)//
         FileWrite(fh, otxt("p_64_a"+is(i)));
      for(int i = 0; i < zs64; i++)//
         FileWrite(fh, otxt("p_64_b"+is(i)));
      for(int i = 0; i < zs64; i++)//
         FileWrite(fh, otxt("p_64_c"+is(i)));
      for(int i = 0; i < zs64; i++)//
         FileWrite(fh, otxt("p_64_d"+is(i)));
      for(int i = 0; i < zs64; i++)//
         FileWrite(fh, otxt("p_64_e"+is(i)));
      for(int i = 0; i < zs64; i++)//
         FileWrite(fh, otxt("p_64_f"+is(i)));


      ////////////////////////
      FileClose(fh);//关闭文件
     }
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_R_64()//读取配置文件
  {
   string m_FileName = "MT4PositionHelper\\config_64.txt";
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
         for(int i = 0; i < zs64; i++)//
            otxt("p_64_a"+is(i), FileReadString(fh));
         for(int i = 0; i < zs64; i++)//
            otxt("p_64_b"+is(i), FileReadString(fh));
         for(int i = 0; i < zs64; i++)//
            otxt("p_64_c"+is(i), FileReadString(fh));
         for(int i = 0; i < zs64; i++)//
            otxt("p_64_d"+is(i), FileReadString(fh));
         for(int i = 0; i < zs64; i++)//
            otxt("p_64_e"+is(i), FileReadString(fh));
         for(int i = 0; i < zs64; i++)//
            otxt("p_64_f"+is(i), FileReadString(fh));
        }
      FileClose(fh);//关闭文件
     }
  }
//+------------------------------------------------------------------+
