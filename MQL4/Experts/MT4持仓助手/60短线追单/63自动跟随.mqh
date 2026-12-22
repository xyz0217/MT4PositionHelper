// 需要把这个文件 引入到主EA里 下面的自定义函数 如果不需要运用代码 不用引入主EA里
#define zs63 33 //批量生成菜单 的数量
bool mzs63_t1[zs63];
bool mzs63_t2[zs63];
bool mzs63_t3[zs63];
bool mzs63_t4[zs63];
bool mzs63_t5[zs63];
bool mzs63_t6[zs63];
bool mzs63_t7[zs63];
bool mzs63_t8[zs63];
bool mzs63_t9[zs63];
bool mzs63_t10[zs63];
bool mzs63_t11[zs63];
double d63lot=0.01;
bool b63zhu, b63zuiduo=true, b63zuikong=true,b63zuiduo1=true,b63zuikong1=true;//b63zuiduo 是手动控制 b63zuiduo1是程序自动切换
bool b63oc;//仅平仓模式 开关
bool b63mkc;//参考指标指示的方向 直接开仓 不在参考指标信号转换时开仓 如果只想使用一次 注意及时关闭
bool b63buy_RC=true;//Risk Control 追多 限制 风控 的方向
bool b63sell_RC=true;//Risk Control 追空 限制 风控 的方向
bool b63buy_RC1=true;//Risk Control1 追多 限制 风控 的方向 备用
bool b63sell_RC1=true;//Risk Control1 追空 限制 风控 的方向 备用
bool b63zhu_mark;//标记主开关 是 程序 关闭的 ，还是 手动关闭的
bool b63buyclose_forbid;//Buy单 临时禁止平仓一次 当信号转换后 失效
bool b63sellclose_forbid;//sell单 临时禁止平仓一次 当信号转换后 失效
bool b63_max_lots;//限制 短线追单 下的仓位   超过后 就不能再开仓了
datetime b63_0k1t_time;//默认 一根K线上只能开一次单 可以关闭这个功能 开多次

double d63_Equity,d63_Equity_bfb,d63_Profit,d63_Profit_bfb,d63_Profit_sl,d63_Profit_bfb_sl;
bool B63,m63525_buy,m63525_sell,m63526_buy,m63526_sell;
int mzs63_t8_2_i;
datetime m63415_time;

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void OCE63(const int id, const long &lparam, const double &dparam, const string &sparam)//模拟OnChartEvent函数 需要把函数放到主EA的OnChartEvent里
  {
   if(!B[63])
      return;
   string p2 = p  + "63_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      ////////////////////////////////
      if(sparam==p2+"t5_26")
        {
         if(mzs63_t5[26])
           {
            mzs63_t5[26]=false;
            m63526_buy=false;
            m63526_sell=false;
            b63buy_RC=true;
            b63sell_RC=true;
            Print("达到价格后激活风控 关闭 已开启风控开关 ");
            comment4("达到价格后激活风控 关闭 已开启风控开关");
            return;
           }
         if(otxtd("p_63_a26")==0)
           {
            PlaySound("stops.wav");
            comment4("请先在后面 设置预设价格");
            mzs63_t5[26]=false;
            return;
           }
         else
           {
            if(otxtd("p_63_a26")>Bid)
              {
               mzs63_t5[26]=true;
               m63526_buy=true;
               b63buy_RC=false;
               Print("达到价格后激活风控 开启成功 临时关闭风控多单");
               comment4("达到价格后激活开仓 开启成功 临时关闭风控多单");
               return;
              }

            else
              {
               mzs63_t5[26]=true;
               m63526_sell=true;
               b63sell_RC=false;
               Print("达到价格后激活风控 开启成功 临时关闭风控空单");
               comment4("达到价格后激活风控 开启成功 临时关闭风控空单");
               return;
              }
           }
        }
      ///////////////////////////////////
      if(sparam==p2+"t5_25")
        {
         if(mzs63_t5[25])
           {
            mzs63_t5[25]=false;
            m63525_buy=false;
            m63525_sell=false;
            Print("达到价格后激活开仓 关闭 请手动开启对应开仓主开关");
            comment4("达到价格后激活开仓 关闭 请手动开启对应开仓主开关");
            return;
           }
         if(otxtd("p_63_a25")==0)
           {
            PlaySound("stops.wav");
            comment4("请先在后面 设置预设价格");
            mzs63_t5[25]=false;
            return;
           }
         else
           {
            if(otxtd("p_63_a25")>Bid)
              {
               mzs63_t5[25]=true;
               m63525_buy=true;
               b63zuiduo=false;
               Print("达到价格后激活开仓 开启成功 临时关闭开仓主开关");
               comment4("达到价格后激活开仓 开启成功 临时关闭开仓主开关");
               return;
              }

            else
              {
               mzs63_t5[25]=true;
               m63525_sell=true;
               b63zuikong=false;
               Print("达到价格后激活开仓 开启成功 临时关闭开仓主开关");
               comment4("达到价格后激活开仓 开启成功 临时关闭开仓主开关");
               return;
              }
           }
        }
      ///////////////////////////////////
      if(sparam==p2+"t8_2")
        {
         mzs63_t8_2_i=buydangeshu+selldangeshu;
        }
      if(sparam==p2+"k")
        {
         b63zhu=!b63zhu;
         otxt(sparam, (b63zhu) ? "主开关 启用√" : "主开关 停止×");
         obg(sparam, (b63zhu) ? cr : c0);
         Print((b63zhu) ? "63 自动跟随 主开关 手动开启" : "63 自动跟随 主开关 手动关闭");
         if(b63zhu)
            b63zhu_mark=true;
         if(!b63zhu)
            b63zhu_mark=false;
         return;
        }
      if(sparam==p2+"oc")
        {
         b63oc=!b63oc;
         otxt(sparam, (b63oc) ? "仅平仓模式√" : "仅平仓模式×");
         obg(sparam, (b63oc) ? cr : c0);

         if(b63oc)
           {
            b63zhu=true;
            b63zuiduo=false;
            b63zuikong=false;
            Print("仅平仓模式 启动 连带启动 主开关");

            otxt("p_63_k", (b63zhu) ? "主开关 启用√" : "主开关 停止×");
            obg("p_63_k", (b63zhu) ? cr : c0);
            otxt("p_63_zd", (b63zuiduo) ? "跟多 启用√" : "跟多 停止×");
            obg("p_63_zd", (b63zuiduo) ? cr : c0);
            otxt("p_63_zk", (b63zuikong) ? "跟空 启用√" : "跟空 停止×");
            obg("p_63_zk", (b63zuikong) ? cr : c0);
           }
         else
           {
            b63zuiduo=true;
            b63zuikong=true;
            Print("仅平仓模式 关闭 解除 开仓限制 未关闭主开关 需手动关闭");

            otxt("p_63_k", (b63zhu) ? "主开关 启用√" : "主开关 停止×");
            obg("p_63_k", (b63zhu) ? cr : c0);
            otxt("p_63_zd", (b63zuiduo) ? "跟多 启用√" : "跟多 停止×");
            obg("p_63_zd", (b63zuiduo) ? cr : c0);
            otxt("p_63_zk", (b63zuikong) ? "跟空 启用√" : "跟空 停止×");
            obg("p_63_zk", (b63zuikong) ? cr : c0);
           }

         return;
        }
      if(sparam==p2+"zd")
        {
         b63zuiduo=!b63zuiduo;
         otxt(sparam, (b63zuiduo) ? "跟多 启用√" : "跟多 停止×");
         obg(sparam, (b63zuiduo) ? cr : c0);
         return;
        }
      if(sparam==p2+"zk")
        {
         b63zuikong=!b63zuikong;
         otxt(sparam, (b63zuikong) ? "跟空 启用√" : "跟空 停止×");
         obg(sparam, (b63zuikong) ? cr : c0);
         return;
        }
      ///////////////
      if(sparam==p2+"fd")
        {
         b63buy_RC=!b63buy_RC;
         otxt(sparam, (b63buy_RC) ? "风控多单 启用√" : "风控多单 停止×");
         obg(sparam, (b63buy_RC) ? cr : c0);
         return;
        }
      if(sparam==p2+"fk")
        {
         b63sell_RC=!b63sell_RC;
         otxt(sparam, (b63sell_RC) ? "风控空单 启用√" : "风控空单 停止×");
         obg(sparam, (b63sell_RC) ? cr : c0);
         return;
        }
      //////////////
      if(sparam==p2+"max_lots")
        {
         b63_max_lots=!b63_max_lots;
         otxt(sparam, (b63_max_lots) ? "总仓位限制 启用√" : "总仓位限制 停止×");
         obg(sparam, (b63_max_lots) ? cr : c0);
         return;
        }
      //////////////
      if(sparam==p2+"t4_2")
        {
         if(ChartWindowFind(0,"Up and Down")==-1)
           {
            PlaySound("stops.wav");
            comment4("Up and Down指标 需要加载到图表");
            mzs63_t4[2]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t11_5")
        {
         if(ObjectFind(0,"%R zones:uz")<0)
           {
            PlaySound("stops.wav");
            comment4("这个指标 需要加载到图表");
            mzs63_t11[5]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t8_8")
        {
         if(ObjectFind(0,"_SupplyDemandZones__S&R___BT_")!=0)
           {
            PlaySound("stops.wav");
            comment4("Supply-Demand-Zones指标 需要加载到图表");
            mzs63_t8[8]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t8_9")
        {
         if(ObjectFind(0,"__SHVED__shvedSupplyDemand")!=0)
           {
            PlaySound("stops.wav");
            comment4("shved 指标 需要加载到图表");
            mzs63_t8[9]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t8_10")
        {
         if(ObjectFind(0,"_SupplyDemandZones__S&R___BT_")!=0)
           {
            PlaySound("stops.wav");
            comment4("Supply-Demand-Zones指标 需要加载到图表");
            mzs63_t8[10]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t8_11")
        {
         if(ObjectFind(0,"__SHVED__shvedSupplyDemand")!=0)
           {
            PlaySound("stops.wav");
            comment4("shved 指标 需要加载到图表");
            mzs63_t8[11]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t9_10")
        {
         if(ObjectFind(0,"_SupplyDemandZones__S&R___BT_")!=0)
           {
            PlaySound("stops.wav");
            comment4("Supply-Demand-Zones指标 需要加载到图表");
            mzs63_t9[10]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t9_11")
        {
         if(ObjectFind(0,"__SHVED__shvedSupplyDemand")!=0)
           {
            PlaySound("stops.wav");
            comment4("shved 指标 需要加载到图表");
            mzs63_t9[11]=false;
            return;
           }
        }
      ///////////////////////////
      ///////////////////////////
      if(sparam==p2+"t8_12")
        {
         if(ObjectFind(0,"_SupplyDemandZones__S&R___BT_")!=0)
           {
            PlaySound("stops.wav");
            comment4("Supply-Demand-Zones指标 需要加载到图表");
            mzs63_t8[12]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t8_13")
        {
         if(ObjectFind(0,"__SHVED__shvedSupplyDemand")!=0)
           {
            PlaySound("stops.wav");
            comment4("shved 指标 需要加载到图表");
            mzs63_t8[13]=false;
            return;
           }
        }
      ///////////////////////////
      if(sparam==p2+"t5_27") // 达到价格后激活主开关
        {
         if(mzs63_t5[27])
           {
            ObjectDelete(0, "mzs63_t5_27_L");
            ObjectDelete(0, "mzs63_t5_27_H");
            comment4("达到价格后激活主开关 关闭");
            Print("达到价格后激活主开关 关闭");
            mzs63_t5[27]=false;
            obg(sparam, (mzs63_t5[27]) ? cr : c0);
            return;
           }
         if(ObjectFind(0, "Buy Line") != 0 && ObjectFind(0, "Sell Line") != 0)
           {
            PlaySound("stops.wav");
            comment4("未 按 Q 键 生成 一条横线");
            mzs63_t5[27]=false;
            obg(sparam, (mzs63_t5[27]) ? cr : c0);
            return;
           }
         if(ObjectFind(0, "Buy Line") == 0 && !mzs63_t5[27] && !linelock)
           {
            if(ObjectGetDouble(0, "Buy Line", OBJPROP_PRICE, 0) < Bid)
              {
               ObjectCreate(0, "mzs63_t5_27_L", OBJ_HLINE, 0, Time[0], ObjectGetDouble(0, "Buy Line", OBJPROP_PRICE, 0));
               ObjectSet("mzs63_t5_27_L", OBJPROP_COLOR,clrYellow);
               ObjectSetString(0, "mzs63_t5_27_L", OBJPROP_TOOLTIP, "63_t5_27 触线 达到价格后激活主开关 鼠标双击 可以移动横线位置 但不可跨越当前价 需跨越需要重新激活按钮   ");
               ObjectDelete(0, "Buy Line");
               Print("达到价格后激活主开关 启动 ");
               comment5("达到价格后激活主开关 启动");
              }
            else
              {
               ObjectCreate(0, "mzs63_t5_27_H", OBJ_HLINE, 0, Time[0], ObjectGetDouble(0, "Buy Line", OBJPROP_PRICE, 0));
               ObjectSet("mzs63_t5_27_H", OBJPROP_COLOR, clrYellow);
               ObjectSetString(0, "mzs63_t5_27_H", OBJPROP_TOOLTIP, "63_t5_27 触线 达到价格后激活主开关 鼠标双击 可以移动横线位置 但不可跨越当前价 需跨越需要重新激活按钮  ");
               ObjectDelete(0, "Buy Line");
               Print("达到价格后激活主开关 启动 ");
               comment5("达到价格后激活主开关 启动");
              }

            mzs63_t5[27]=true;
            obg(sparam, (mzs63_t5[27]) ? cr : c0);
            return;
           }
         /////
         if(ObjectFind(0, "Sell Line") == 0 && !mzs63_t5[27] && !linelock)
           {
            if(ObjectGetDouble(0, "Sell Line", OBJPROP_PRICE, 0) < Bid)
              {
               ObjectCreate(0, "mzs63_t5_27_L", OBJ_HLINE, 0, Time[0], ObjectGetDouble(0, "Sell Line", OBJPROP_PRICE, 0));
               ObjectSet("mzs63_t5_27_L", OBJPROP_COLOR,clrYellow);
               ObjectSetString(0, "mzs63_t5_27_L", OBJPROP_TOOLTIP, "63_t5_27 触线 达到价格后激活主开关 鼠标双击 可以移动横线位置 但不可跨越当前价 需跨越需要重新激活按钮   ");
               ObjectDelete(0, "Sell Line");
               Print("达到价格后激活主开关 启动 ");
               comment5("达到价格后激活主开关 启动");
              }
            else
              {
               ObjectCreate(0, "mzs63_t5_27_H", OBJ_HLINE, 0, Time[0], ObjectGetDouble(0, "Sell Line", OBJPROP_PRICE, 0));
               ObjectSet("mzs63_t5_27_H", OBJPROP_COLOR, clrYellow);
               ObjectSetString(0, "mzs63_t5_27_H", OBJPROP_TOOLTIP, "63_t5_27 触线 达到价格后激活主开关 鼠标双击 可以移动横线位置 但不可跨越当前价 需跨越需要重新激活按钮  ");
               ObjectDelete(0, "Sell Line");
               Print("达到价格后激活主开关 启动 ");
               comment5("达到价格后激活主开关 启动");
              }

            mzs63_t5[27]=true;
            obg(sparam, (mzs63_t5[27]) ? cr : c0);
            return;
           }

        }
      ///////////////////////////
      if(sparam==p2+"t5_8")
        {
         d63_Profit_bfb=otxtd("p_63_a8");
         d63_Profit_bfb_sl=otxtd("p_63_b8");
        }
      if(sparam==p2+"t5_9")
        {
         d63_Profit=otxtd("p_63_a9");
         d63_Profit_sl=otxtd("p_63_b9");
        }

      ///////////////
      //////////////////////////////////////////// 循环查找按下的按钮 并改变背景色
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t1_"+IntegerToString(i))
           {
            mzs63_t1[i] = !mzs63_t1[i];
            obg(sparam, (mzs63_t1[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs61; i++)
        {
         if(sparam == p2 +"t2_"+IntegerToString(i))
           {
            mzs63_t2[i] = !mzs63_t2[i];
            obg(sparam, (mzs63_t2[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t3_"+IntegerToString(i))
           {
            mzs63_t3[i] = !mzs63_t3[i];
            obg(sparam, (mzs63_t3[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t4_"+IntegerToString(i))
           {
            mzs63_t4[i] = !mzs63_t4[i];
            obg(sparam, (mzs63_t4[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t5_"+IntegerToString(i))
           {
            mzs63_t5[i] = !mzs63_t5[i];
            obg(sparam, (mzs63_t5[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t6_"+IntegerToString(i))
           {
            mzs63_t6[i] = !mzs63_t6[i];
            obg(sparam, (mzs63_t6[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t7_"+IntegerToString(i))
           {
            mzs63_t7[i] = !mzs63_t7[i];
            obg(sparam, (mzs63_t7[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t8_"+IntegerToString(i))
           {
            mzs63_t8[i] = !mzs63_t8[i];
            obg(sparam, (mzs63_t8[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t9_"+IntegerToString(i))
           {
            mzs63_t9[i] = !mzs63_t9[i];
            obg(sparam, (mzs63_t9[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t10_"+IntegerToString(i))
           {
            mzs63_t10[i] = !mzs63_t10[i];
            obg(sparam, (mzs63_t10[i]) ? cr : c0);
           }
        }
      for(int i = 0; i < zs63; i++)
        {
         if(sparam == p2 +"t11_"+IntegerToString(i))
           {
            mzs63_t11[i] = !mzs63_t11[i];
            obg(sparam, (mzs63_t11[i]) ? cr : c0);
           }
        }
      /////////////////////////////////////////////
      if(sparam==p2+"t6_3" && !mzs63_t6[3])
        {
         b63zuiduo1=true;
         b63zuikong1=true;
         Print("SuperTrend nrp限制 关闭 恢复双向开仓");
        }
      if(sparam==p2+"t6_3" && mzs63_t6[3])
         Print("SuperTrend nrp限制 开启 参考指标 限制开仓方向");
      ////////////////////////////////////////////
      if(sparam==p2+"t6_4" && !mzs63_t6[4])
        {
         b63zuiduo1=true;
         b63zuikong1=true;
         Print("AW Turtles 限制 关闭 恢复双向开仓");
        }
      if(sparam==p2+"t6_4" && mzs63_t6[4])
         Print("AW Turtles 限制 开启 参考指标 限制开仓方向");
      ////////////////////////////////////////////
      if(sparam==p2+"t6_13" && !mzs63_t6[13])
        {
         b63zuiduo1=true;
         b63zuikong1=true;
         Print("震荡突破指标限制 关闭 恢复双向开仓");
        }
      if(sparam==p2+"t6_13" && mzs63_t6[13])
         Print("震荡突破指标限制 开启 参考指标 限制开仓方向");
      ////////////////////////////////////////////
      if(sparam==p2+"t6_14" && !mzs63_t6[14])
        {
         b63zuiduo1=true;
         b63zuikong1=true;
         Print("NeuroShell限制 关闭 恢复双向开仓");
        }
      if(sparam==p2+"t6_14" && mzs63_t6[14])
         Print("NeuroShell限制 开启 参考指标 限制开仓方向");
      ////////////////////////////////////////////
      if(sparam==p2+"t6_18" && !mzs63_t6[18])
        {
         b63zuiduo1=true;
         b63zuikong1=true;
         Print("Wilders Trailing限制 关闭 恢复双向开仓");
        }
      if(sparam==p2+"t6_18" && mzs63_t6[18])
         Print("Wilders Trailing限制 开启 参考指标 限制开仓方向");
      ////////////////////////////////////////////
      if(sparam==p2+"t6_6" && !mzs63_t6[6])
        {
         b63zuiduo1=true;
         b63zuikong1=true;
         Print("SuperTtrend试验 限制 关闭 恢复双向开仓");
        }
      if(sparam==p2+"t6_6" && mzs63_t6[6])
         Print("SuperTtrend试验 限制 开启 参考指标 限制开仓方向");
      ////////////////////////////////////////////
      if(sparam==p2+"t9_0")
        {
         if(mzs63_t9[0] && GetHoldingBuyandSellOrdersCount()==0)
            m6390_Kong=true;
         if(!mzs63_t9[0])
            m6390_Kong=false;
        }
      ////////////////////////////
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//编辑框
     {
      if(sparam==p2+"lot")
        {
         d63lot = sd(otxt(sparam));
         if(d63lot < 0.01)
            d63lot = 0.01;
         otxt(sparam, ds2(d63lot));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
void menu63()//生成图形 按钮或 编辑框 需要引入到 主菜单.mqh 里面 启用
  {
   int inx = 63;
   string p2 = p  + "63_";
////////////////////////////////
   string table[zs63][3] =// 开仓
     {
        {"", "一分钟开一单", "一分钟收盘时 开一单 只参考时间 控制参数在后面 第一 二 三 行的 相关的参数"},
        {"", "收线后开一单", "当前周期K线 收线后开一单 只参考时间  控制参数在后面 第一 二 三 行的 相关的参数"},
        {"", "一分钟开三单", "一分钟开三单 只参考时间  控制参数在后面 第一 二 三 行的 相关的参数"},
        {"", "收阴收阳开一单", "K线收盘后 跟随趋势  收阴 或 收阳开一单 收反向K线不开仓 参数可以使用 固定止损值 参数a1 或者 打开 后面 的  开仓最近K线止损 自动计算止损位"},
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
        {"", "触及阻力均线开仓", "单边趋势时 回调触及均线压制 开仓 建议使用 长 短 周期均线 9 或 72   参数在 后面一整排 "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "收阳开一Buy单", "当前K线收阳时 开一单 单次有效  止盈止损 点数 在a1 b1"},
        {"", "收阴开一Sell单", "当前K线收阴时 开一单 单次有效 止盈止损 点数 在a1 b1"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
     };
   string table2[zs63][3] =//止损
     {

        {"", "0_Price_Channel追随", "参考指标Price_Channel Alerts 1.1 BT 根据中间线的变色  追随 参数在后面a6 "},
        {"", "1_SSL 追随", "SSL 追随  指标反转后 追单 建议固定止盈点数 "},
        {"", "2_ATS V5 追随", "ATS V5 B5指标 当前周期追随  其中指标参数ATS Trend Line =Show 开启后再启动 配合 第一列 或手动开仓 注意不能有多空单 时间限制参数c0 d0 "},
        {"", "3_平均K线图追随", "平均K线图Heiken Ashi追随 次K线是什么形态 开一单 反转形态后 平仓 反手开一单 时间限制 参数在 c0 d0 c3"},
        {"", "4_TTM scalper追随", "TTM scalper追随 测试"},
        {"", "5_2xMA均线追随", "需要加载 MT4持仓助手_2xMA均线模板.tpl 参数修改过了 在后面 g5 h5 i5 运行需要修改 工具》选项》图表》图表中最多柱数 改为3000\n重启下MT4 这个指标没有限制计算的历史K数的数量 多了会提示内存不足"},
        {"", "6_half-trend追随", "参考指标 HalfTrend MTF with alerts(nrp)  使用默认参数 如果想修改默认参数 可以直接修改代码使用 编译一下 "},
        {"", "7_AW_Turtles追随", "参考 AW Turtles 指标 这个指标需要从市场下载 免费的 先随便找个指标》右键》从市场购买  搜关键词可以找到 需要注册账号\n 默认使用参数24 可以修改参数在b7"},
        {"", "8_sfi_entry_exit追随", "参考 指标sfi-indicator-entry-and-exit"},
        {"", "9_XARDg-RSIOMA", "参考指标 !!!-MT4 X-XARDg-RSIOMA 指标最近3根K线重绘 平仓参考1和2同时变换方向 \n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "10_Buy Sell Magic追随", "参考 指标 Buy Sell Magic 指标是布林带的变种 第一和第二个参数 实际是布林带的周期和偏差 默认8和2 参数在a10 b10"},
        {"", "11_XU ma 短线追随", "参考XU ma指标 当出现暂缓的白色K线时平仓 指标 第二个参数 修改成 All Signals 或加载预存的XU ma模板 参数在主EA参数  i0快均线 j0慢均线 k0 l0 "},
        {"", "12_Trend envelopes", "参考指标 !!!Trend envelopes v2.02 averages 在根目录 不能移动或改名 参数在a12 b12"},
        {"", "13_Wilders Trailing追随", "参考指标 wilders_trailing_stop 它实际是ATR的变种 指标的第一 第二个参数 实际是ATR的周期和倍数 "},
        {"", "14_Price_Channel_Stop", "参考指标 Price Channel Stop (mtf+alerts) "},
        {"", "15_Gann_averages追随", "参考指标Gann averages high-low activator_mtf 3_4 参数在 后面a15 后面一整行都是 加载指标时 修改指标第4个值参数 均线方法 使用LWMA 其他默认"},
        {"", "16_bb stops rsi追随", "参考指标 bb stops rsi super smooth (mtf + arrows + alerts)  建议开仓带止盈 不适合震荡行情"},
        {"", "17_ptl 3.1 追随", "参考指标 ptl 3.1 参数在后面一排 第一个参数 是否参考中间灰色K线平仓 默认不参考 忽略灰色K线"},
        {"", "18_MACD MTI箭头追随", "参考指标 MACD_Momentum_&_Trend_Index 参考中间的圆点 强上升 和强下降 两种信号 信号有变化时平仓 建议设置止盈点数"},
        {"", "19_Gann_HiLo_jurik追随", "参考指标 Gann_HiLo activator bars on jurik_mtf+alerts 2 nmc.ex4"},
        {"", "20_PPO平仓", "! Percentage Price Oscillator (mtf).ex4 在指标根目录 当指标 柱体变换颜色时 平仓 可选择跳过1根变色K线 参数在a21  指标参数 a20后面一整排 "},
        {"", "21_PPO追随", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "24_candles+v跟随", "参考指标 candles(+variations+BT)1.1.ex4 指标在根目录 加载指标时 需要调整指标第二个参数到 x3 那个 如果想选择其他的 请修改后面b24的参数值 参数在后面 a24～d24"},
     };
   string table3[zs63][3] =//止盈
     {

        {"", "0_Para_B M1追随", "参考 Para_B 指标 此指标只能在一分钟图表上运行 跟随M1的值 白色小点 开平仓"},
        {"", "1_Para_B M5追随", "参考 Para_B 指标 此指标只能在一分钟图表上运行 跟随M5的值 黄色小点 开平仓"},
        {"", "2_抛物线追随", "参考 AdvancedParabolic_v2.2 指标 使用默认参数 如果想修改默认参数 可以直接修改代码使用 编译一下 "},
        {"", "3_RaitisCyFilter追随", "参考RaitisCyFilter 指标 使用默认参数 如果想修改默认参数 可以直接修改代码使用 编译一下  "},
        {"", "4_SuperTrend AI追随", "参考指标 LuxAlgo - SuperTrend AI (Clustering) 默认参数 加上止盈点数 短线薅羊毛"},
        {"", "5_LevelStop_Reverse", "参考 LevelStop-Reverse-averages-mtf-lines 1.02 指标 参数在后面 整一行都是 测试调整成适合你的参数"},
        {"", "6_SuperTrend nrp追随", " 参考指标!! SuperTrend nrp new format 在根目录 不允许改动指标的名字和位置 参数在后面 a6 b6\n使用的不是指标默认参数  建议加载预存的SuperTrend nrp模版"},
        {"", "7_hcSSL_fast_nrp追随", "参考指标hcSSL_fast_nrp_6_atr_bands_v2 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "8_TMA+CG_4C追随", "参考指标TMA + CG 4C RL AA MTF TT button 的箭头 检测次K线和次次K线是否出现箭头开仓 注意指标有重绘问题 开启要带止损止盈 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "9_Alpha trend bands", "参考指标 Alpha trend bands (mtf +arrows + candles + alerts) 在根目录 参数在主EA参数 k2 l2"},
        {"", "10_skdon_trend追随", "参考指标 skdon-trend-indicator 指标默认参数在主EA参数 k1 l1"},
        {"", "11_super trend追随", "参考指标 super trend (profit max)1.1 参数在后面 整一行都是 测试调整成适合你的参数  使用的不是指标的默认参数\n可以加载预存 super_trend模版"},
        {"", "12_HalfTrend追随2", "参考指标 HalfTrend (mtf+channel+cendles+bt) 参数在后面 c12"},
        {"", "13_precision trend追随", "参考指标 precision trend 2.2 (alerts) 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "14_mega-fx-profit", "参考指标 mega-fx-profit-indicator \n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "15_massive-fx-profit", "参考指标 massive-fx-profit-indicator \n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "16_震荡突破 追随", "参考指标 震荡突破指标  当指标突破 虚线水平线时 追一单 需设置止盈点数  当指标值 以0.0水平面 反转时 止损平仓 \n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "17_forex sweepmod", "参考指标 forex sweepmod V2.2 快线的 穿越0值时 变换信号 最新的3根K线指标有重绘问题 监控的是2号K线\n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "18_震荡突破反转追随", "参考 震荡突破指标  当指标突破 虚线水平线后又回到0水平面反转时 追一单 反转有K线数量要求 参数在后面e18  需设置止盈点数 止损放在虚线水平线上  \n使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "19_震荡突破反转追随2", "参考指标 震荡突破指标 当指标在 0水平线 反转信号时 开一单  止损在再次反转信号 需要设置止盈点数  建议放15 30 60分钟 "},
        {"", "20_THV3快线追随", "参考指标 thv3 trix called 的快线 有上下限 中间不开仓 参数在 h20 i20"},
        {"", "备", "未设置"},
        {"", "备", "未设置"},
        {"", "", "未设置"},
     };
   string table4[zs63][3] =//平仓
     {

        {"", "0_ema variation追随", "参考 ema variation + filter 3 mtf 指标 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "1_BBands stop v3追随", "参考指标 BBands stop v3 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "2_Up_and_Down追随", "参考指标Up_and_Down 启用前需要加载上指标 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "3_DonchianBreakout", "参考指标DonchianBreakoutSystem_v1.1.2 600+ BT 这个指标主要做箱体突破 开仓时止损设置在箱体 止盈点数 需要提前设置 "},
        {"", "4_FOREX FVG开仓", "参考指标FOREX FVG Indicator 当出现信号时 直接开一单 止损在信号后端 止盈点数是止损点数的2倍 "},
        {"", "5_Hama Jurik实体追随", "参考指标Hama Jurik  MTF BT 实体变色时 VPS上建议修改周期为First higher time frame 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "6_Hama Jurik影线追随", "参考指标Hama Jurik  MTF BT 影线变色时 反应更灵敏 影线会提前变色 但变色时可能会有零星的反转颜色 慎用 使用前 先观察有没有经常出现这种情况 "},
        {"", "7_HamaSystem追随", "参考指标HamaSystem button 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "8_HA_smoothed_lines", "参考指标 heiken-ashi-smoothed-lines-indicator mtf 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "9_遗弃", "参考指标FR-ReversalPoints 仅止损平仓用"},
        {"", "10_Jurik half trend追随", "参考指标 Jurik half trend 参数在 c10"},
        {"", "11_kalman filter追随", "参考指标kalman filter 2.1 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "12_Instantaneous TL", "参考指标 Instantaneous Trend Line Filled 1.02 参数在d12 e12"},
        {"", "13_TMA centeredMACD", "参考指标 TMA centered MACD v1 MTF TT \n使用默认参数 如果想修改默认参数 找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "14_BBand Stop M1追随", "参考指标 BBand Stop Alert 只适合M1图表 加上 风控t6 的指标限制 开仓方向 辅助指标可以指定周期 读取5分钟图表的指标值   \n使用默认参数 如果想修改默认参数 找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "15_3_bars_high_low", "参考指标 3-bars-high-low-indicator 追随 "},
        {"", "16_heiken ashi kuskus", "参考指标 heiken ashi kuskus  人工看图 可以加载heiken ashi kuskus(eAverage) 指标 有更多的参数可以修改 但没有源码 参数改成和前面一样的 \n使用默认参数 如果想修改默认参数 找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "17_备用", "未设置"},
        {"", "18_4tf_ergodic_cci", "参考指标 4-tf-ergodic-cci-arrows-alerts 追随 小止盈 \n使用默认参数 如果想修改默认参数 找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "19_AMA_bands追随", "参考 AMA bands 指标 中的箭头方向 默认等待反转箭头平仓 改后面参数e19为1 出现 X 直接平仓 适合快速行情   \n使用默认参数 如果想修改默认参数 找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "20_all_macd_adaptive", "参考 all-macd-adaptive-mtf-indicator 指标 阴影重叠大的区域 不是只看颜色的 缓冲的K线也算上了 就算还没有变颜色\n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用 "},
        {"", "21_ama_optimized追随", "参考ama-optimized-indicator 指标\n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用 "},
        {"", "22_ahoora追随", "参考指标 ahoora-indicator\n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "23_afl_winner剥头皮", "参考指标afl-winner-indicator 设置好止盈止损 点数 默认信号转换时平仓 可以指定指标数值超过多少就平仓 参数在d23 设置在e23 f23 也可以设置不显示柱体时平仓 不用等反转信号\n开仓时也有限制 参数在g23 h23 "},
        {"", "24_dz_adx_trend追随", "参考指标! dz adx trend - avgs smoothed (mtf + alerts + arrows + divergence + btn)  在指标根目录 还在测试 勿用"},
     };
   string table5[zs63][3] =//平仓
     {

        {"", "自动化ATR止盈止损", "全局  自动追随 自动化测试 开仓时参考当时的ATR 设置止盈止损\n参数后面 e0参考多少倍ATR止损 f0参考多少倍ATR止盈  e2 ATR指标参数\n原理是定时修改前面的止损止盈的点数"},
        {"", "开仓ATR止盈止损", "全局  追随开仓 第一列通用 开仓时参考当时的ATR 设置止盈止损\n参数后面在e1参考多少倍ATR止损 f1参考多少倍ATR止盈  f2 ATR指标参数\n原理是定时修改前面的止损止盈的点数"},
        {"", "开仓最近K线止损", "全局  追随开仓 第一列通用 开仓时 计算最近的几根K线的最高点或最低点加偏移点数 设置止损位 参数后面a2 c2 开启过程中 尽量不要拖动 取消后 拖动一下 参数会恢复成原来的"},
        {"", "88_filter平仓", "参考88_filter.ex4 过滤器指标平仓 主参数i1指标第一个参数默认15   副参数在后面f3 指标值超过多少开始平仓默认6 这个值看你交易的品种周期 改成合适的  "},
        {"", "Peak平仓", "参考Peak.ex4 过滤器指标平仓 主参数i2指标第一个参数默认150   副参数在后面f4 指标值超过多少开始平仓 默认25 这个值看你交易的品种周期 改成合适的"},
        {"", "当前K线走完平仓", "开仓后 当前K线走完直接平仓 适合15 30 60 分钟周期  不适合短周期 "},
        {"", "盈利后保本", "平均价 盈利多少个点后 把止损线 移动到保本处 移动前可以选择平部分仓位  默认每分钟检测一次 可以改为实时检测 参数在后面 g6 h6 i6 \n保本后 程序每分钟检测一次 每个订单止损线 是否有超出保本线的 超出的订单会重新设置保本 在保本线以内的 不处理"},
        {"", "一根K线开多次", " 自动跟随 下 追随类按钮 开仓时 默认一根K线上 只能开一单 止盈平仓后 也不允许在同一根K线上重复开仓 如果是超短线 或者 止盈很小\n希望一根K线上开多次 打开这个按钮 在止盈很小的情况下 指标会在一根K线上开多次 一直到订单不被止盈为止"},
        {"", "每日盈利目标 %", "每日盈利目标 百分比 达到后 全平仓 关闭总开关 第二天自动恢复运行 从点击按钮启动时 保存当时的 账户净值为基础计算 默认1% 参数后面a8 亏损极限在b8 默认 100% 不启用\n控制全部短线追单模块 达到后解除限制 需重新加载"},
        {"", "每日盈利目标 金额", "每日盈利目标 金额 达到后 全平仓 关闭总开关 第二天自动恢复运行 从点击按钮启动时 保存当时的 账户净值为基础计算 默认100 参数后面a9 亏损极限在b9 默认1000\n控制全部短线追单模块 达到后解除限制 需重新加载"},
        {"", "盈利目标达到后 重置", "每天第一次 达到盈利目标后 检测当日的历史订单情况 如果没有亏损单 重置一次 每日盈利目标 默认单次有效 如果需要每日连续使用 请修改后面f10的参数  "},
        {"", "盈利目标达到后 重启", "每天 达到盈利目标 暂停交易后 感觉行情不错，当日想再手动开启一次 点击这个按钮后 会重置净值 重启交易一次 单次有效 如果当日提前按下按钮 盈利暂停后 会直接再次启动 "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", ""},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "重要数据发布暂停", "当日有重大数据发布时 可以手动 暂停 自动交易 每日一次有效 重复使用 需要重新启动按钮 在数据发布前5分钟 全部平仓后 暂停交易 等待一定时间后 重启自动交易  参数在后面 a18 b18 c18 本地时间"},
        {"", "开仓延迟设保本", "检测到有订单时 开始倒计时 等待多少分钟后 还没有止盈或止损 自动设置保本平仓 延迟多少分钟 参数在后面 a19  "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "下"},
        {"", "定时开启主开关", "设置好 所有的参数和按钮后 不开启主开关 打开这个按钮 它定时开启 主开关 它只能在 最近一小时内 开启主开关 参数在后面a23 当参数=时钟的分钟数时 开启 手动一次有效 "},
        {"", "今日手动暂停交易", "今日手动暂停交易 MT4 意外关闭 重启 或者 重新加载了MT4 当日不想再开始自动交易   除了主开关不打开 其他都设置好 打开这个按钮  明天会自动开启自动交易 单次有效"},
        {"", "达到价格后激活开仓", "临时弃用 先在后面a25设置你 预期的价格后 开启此开关 它会 根据你设置的价格 关闭对应的开仓主开关 等价格触及你预设的价格后 重新激活开仓功能 一次有效"},
        {"", "达到价格后激活风控", "临时弃用 先在后面a26设置你 预期的价格后 开启此开关 它会 根据你设置的价格 关闭对应的风控主开关  等价格触及你预设的价格后 重新激活风控功能 一次有效"},
        {"", "达到价格后激活主开关", "先按主键盘'Q'键 生成一条横线 W S 上下移动横线 或 双击横线 用鼠标拖动到 你想要的价格位置 再按下这个按钮  当价格触及横线时 会打开主开关 一次有效 请提前设置好策略和参数 此按钮不受主开关控制"},
     };

   string table6[zs63][3] =//
     {
        {"", "自动化ATR开仓限制", "慎重开启 全局 自动追随 自动化 参考指标开指引方向的第一单时  会先参考当时的ATR值限制开仓 两种选择 参考当前周期ATR或一分钟周期ATR 参数在EA主参数e23\n需要先调整到合适的参数"},
        {"", "开仓  ATR开仓限制", "慎重开启 全局 追随开仓 第一列通用 指标开第一单后 追随开仓 会先参考当时的ATR值限制开仓 两种选择 参考当前周期ATR或一分钟周期ATR 参数在EA主参数e24\n需要先调整到合适的参数"},
        {"", "自动化最近K线止损", "全局 自动追随 自动化 参考指标开指引方向的第一单 开仓时 计算最近的几根K线的最高点或最低点加偏移点数 设置止损位 参数后面a2 c2开启过程中 尽量不要拖动 取消后 拖动一下 参数会恢复成原来的\n如果a0参数没有恢复 需要手动重新调整"},
        {"", "SuperTrend nrp限制", "参考 SuperTrend nrp追随 限制开仓方向 结合其他短周期 单方向追随使用  全局 会控制 自动跟随 下的 所有开仓行为\n 可以指定这个指标在什么周期运行 不参考EA当前所在的周期  参数e3 默认5  可选 5 15 30 60  0即 当前周期"},
        {"", "AW Turtles 限制", "参考 AW_Turtles追随 参数也是使用前面的参数 限制开仓方向 结合其他短周期 单方向追随使用  全局 会控制 自动跟随 下的 所有开仓行为\n 可以指定这个指标在什么周期运行 不参考EA当前所在的周期  参数d4 默认0   可选 5 15 30 60  0即 当前周期"},
        {"", "", "未设置"},
        {"", "SuperTtrend试验 限制", "参考指标 SuperTtrend  (experiment) 1.4 参数 在后面 c6~f6 加载指标时把K线 变色 打开  运行周期参数 在d5"},
        {"", "", "未设置"},
        {"", "当日亏损次数 暂停", "统计当日的亏损订单 个数 超过设定值 表示不适合当前行情 当日暂停交易 参数在d8\n如只想暂停的一段时间 晚上还想交易参数在 e8 f8"},
        {"", "当日连续亏损次数 暂停", "统计当日的连续亏损订单 个数 两个亏损订单之间有盈利订单 不算  超过设定值 表示不适合当前行情 当日暂停交易  参数在d9\n如只想暂停的一段时间 晚上还想交易参数在 e9 f9"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "震荡突破 限制 兜底", "参考指标 震荡突破指标 限制开仓方向 可以和其中一个限制同时打开 当它作为辅助限制时 只关闭开关 负责兜底 它的主要作用是 窄幅震荡时 不开仓 \n 可以指定这个指标在什么周期运行 不参考EA当前所在的周期 d13  窄幅震荡时 双向限制开仓 e13 f13   "},
        {"", "NeuroShell限制", "参考指标 NeuroShell.ex4 限制开仓方向 结合其他短周期 单方向追随使用  全局 会控制 自动跟随 下的 所有开仓行为\n 可以指定这个指标在什么周期运行 不参考EA当前所在的周期 d14  指标参数 e14 f14 "},
        {"", "Gann_averages限制", "参考指标Gann averages high-low activator_mtf 3_4 参数在 后面a15 后面一整行都是 加载指标时 修改指标第4个值参数 均线方法 使用LWMA 其他默认"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "Wilders Trailing限制", "参考指标 wilders_trailing_stop__arrows_alerts_2.ex4 限制开仓方向 结合其他短周期 单方向追随使用  全局 会控制 自动跟随 下的 所有开仓行为\n 可以指定这个指标在什么周期运行 不参考EA当前所在的周期 d18 "},
        {"", "", "未设置"},
     };
   string table7[zs63][3] =//
     {
        {"", "0_Peak_n_Valley追随", "参考指标 Peak_n_Valley AA YR+TT 出现信号时 开一单 止损在信号处 两倍止盈 收盘时运行一次 指标信号出现的晚 建议仅平仓使用 "},
        {"", "1_Smoothed_HAS追随", "参考指标 Smoothed_HAS alerts button 1.02 的影线颜色 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "2_Heiken_Ashi_Exit追随", "参考指标 Heiken Ashi Exit v1.2 参考影线 "},
        {"", "3_PZ_SwingTrading追随", "参考指标 PZ_SwingTrading 在根目录 不能改位置和名字 参数在后面a3 b3"},
        {"", "4_NeuroShell追随", "参考指标 NeuroShell 参数在后面a4 b4"},
        {"", "5_HA HMA追随", "参考指标 Heiken ashi HMA smoothed 追随"},
        {"", "6_SuperTtrend试验追随", "参考指标 SuperTtrend  (experiment) 1.4 参数 在后面 c6~f6 加载指标时把K线 变色 打开  "},
        {"", "7_Tani Forex追随", "参考指标Tani Forex Non Repaint Signal indicator 它有两种模式 默认 ATR模式 ATR值*ATR倍数 得到一个止损值超过就会变换信号\n 另一种 直接设置一个止损值 第二个参数 控制 参数在b7~f7  "},
        {"", "8_TMA+CG_4C追随旧", "参考指标TMA + CG 4C RL AA MTF TT button 的箭头 参考次K线是否出现箭头开仓 注意指标有重绘问题  开启要带止损止盈 使用默认参数 如果想修改默认参数 找到指标右键修改 可以直接修改代码  点 编写 编译一下使用"},
        {"", "9_#MT TrendLine主追随", "参考指标 #MT TrendLine.ex4 参考 主趋势跟随 红太阳 的趋势 这个信号是延迟 反转的 可能不是最近几根K线变的信号 参数e10 变换信号后 限制开仓次数 默认1次"},
        {"", "10_#MT TrendLine副追随", "参考指标 #MT TrendLine.ex4 参考 副趋势跟随 小的三角形 的趋势 这个信号是延迟 反转的 可能不是最近几根K线变的信号 参数e10 变换信号后 限制开仓次数 默认1次"},
        {"", "11_60s_trading剥头皮", "参考指标 60-second-trading-signals 可以开仓设置止损 参数h11  当自动化全局止损设置为0时 开仓止损点 在信号处"},
        {"", "12_3_ma_cross快追随", "参考3-ma-cross-with-alert-mtf 指标 的 菱形 信号 反映灵敏度高\n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "13_3_ma_cross慢追随", "参考3-ma-cross-with-alert-mtf 指标 的 箭头 信号 反映灵敏度低一些\n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "14_Forexsignal30追随", "参考 Forexsignal30.1 指标 跟随 信号在上下顶点时 会变化一下信号 如果没变颜色 那就只有一根K线变信号 也会平仓"},
        {"", "15_adx_trend追随", "参考指标 adx trend (mtf + arrows + alerts) 默认以0轴线区分多空信号 不参考 柱体的粗细 改后面参数g15为1 可以参考 柱体粗细 区分多空信号 信号变换更频繁 慎用\n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "16_Black_Levels开仓", "参考指标 Black Levels+.ex4 只检测最近3根K线 出现信号 开一单 提前调整好 止盈止损 参数 出现反向信号时 会平仓 "},
        {"", "17_cCandle_Shadow追随", "参考指标 cCandle Shadow 指标参数f17 g17 指标颜色 需要手动调整 柱体 调宽"},
        {"", "18_Cafe_5追随", "参考指标 Cafe 5 测试阶段暂时无法修改参数  指标颜色 需要手动调整 柱体 调宽成4 隐藏 两条横线"},
        {"", "19_#FS30_8追随", "参考指标 #FS30_8 指标参数在后面 f19 g19 h19 i19 有一个模版的指标值被改成了 3 3 0 7 可以测试下效果 有没有比默认指标值更好"},
        {"", "20_cynthias_trend追随", "参考指标 cynthias-trend-bars 实体 可选择 跳过1~2根变色K线 参数在 g20 不建议跳过太多K线 "},
        {"", "21_divergence回踩开", "参考指标 divergence-recognition-indicator 参考柱体 当柱体值 大于多少时 出现亮色的柱体 行情有回踩迹象时 开仓 提前设置好小止盈 薅羊毛 参数在后面f21 要仔细研究这个参数\n可开启仅平仓模式 止盈用 当柱体变色时平仓 注意 不是参考的0轴 从0轴穿过并不会平仓"},
        {"", "22_Kingfisher's Net", "参考指标 Kingfisher's Net MTF nrp 1.5  参数在后面一整行 默认开启了比当前周期大一个周期的多周期共振 如加载指标需要调整userHTF参数为NextHigher 再开启\n可以不开启大周期过滤修改c22参数  平仓策略使用的是当前周期指标值"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
     };
   string table8[zs63][3] =//
     {
        {"", "临时禁止平Buy一次", "手动开Buy单 但当前指标信号是下降信号  临时禁止平仓一次 当信号转换后 功能失效 再次进入下降信号时 由指标接管 开始平仓\n适合前面 跟随类按钮 开启的情况"},
        {"", "临时禁止平Sell一次", "手动开Sell单 但当前指标信号是上升信号  临时禁止平仓一次 当信号转换后 功能失效 再次进入上升信号时 由指标接管 开始平仓\n适合前面 跟随类按钮 开启的情况"},
        {"", "临时允许开仓一次", "当想根据指标信号开一单时 可以提前设置开仓方向 把上面的 跟多 或 跟空 只开一个 当检测到订单增加时 会重新激活 仅平仓模式 功能一次有效\n适合前面 跟随类按钮 开启的情况 "},
        {"", "3_Peak_n_Valley止损箭头", "根据 指标 Peak_n_Valley AA YR+TT 的信号位置 生成止损箭头 止损箭头的参数在 g3 h3 i3 止损箭头关闭 B+S+Q 或手动 清除箭头 \n 适合多周期监控 比如1分钟 打开多个助手同时运行"},
        {"", "4_#MT_TL止损箭头", "参考指标 #MT TrendLine 的小趋势 三角星 止损箭头的参数同上  适合多周期监控 比如1分钟 打开多个助手同时运行 \n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "5_TTM_scalper止损箭头", "参考指标 TTM scalper with subswings 2.4 止损箭头的参数同上 \n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "6备", "未设置"},
        {"", "7备", "未设置"},
        {"", "8_供需区域止损箭头", "参考指标 Supply-Demand-Zones ahtf BT 2.ex4 需要指标加载到当前图表 只参考离现价 最近的一个矩形 画止损箭头 如果 矩形被突破消失 重新画最近的一个矩形\n止损箭头的参数同上 在g3 h3 i3"},
        {"", "9_shved供需止损箭头", "参考指标 shved_supply_and_demand BT.ex4 需要指标加载到当前图表 只参考离现价 最近的一个矩形 画止损箭头 如果 矩形被突破消失 重新画最近的一个矩形\n止损箭头的参数同上 在g3 h3 i3"},
        {"", "10_供需区域止损", "参考指标 Supply-Demand-Zones ahtf BT 2.ex4 需要指标加载到当前图表 只参考离现价 最近的一个矩形 加上全局偏移计算止损位 默认根据不断生成的矩形更新止损位 可以改为 只计算一次 参数在g10 h10"},
        {"", "11_shved供需止损", "参考指标 shved_supply_and_demand BT.ex4 需要指标加载到当前图表 只参考离现价 最近的一个矩形 加上全局偏移计算止损位 默认根据不断生成的矩形更新止损位 可以改为 只计算一次 参数在g11 h11"},
        {"", "12_供需区域出现平", "参考指标 Supply-Demand-Zones ahtf BT 2.ex4 需要指标加载到当前图表 当检测到有订单时 选取最近的一个反向矩形 作为时间点 当再生成的反向矩形时间点 更靠近当前时间时 平仓 主要用于行情反向时 生成反向矩形时平仓"},
        {"", "13_shved供需出现平", "参考指标 shved_supply_and_demand BT.ex4 需要指标加载到当前图表 当检测到有订单时 选取最近的一个反向矩形 作为时间点 当再生成的反向矩形时间点 更靠近当前时间时 平仓 主要用于行情反向时 生成反向矩形时平仓"},
        {"", "", "14未设置"},
        {"", "", "15未设置"},
        {"", "", "16未设置"},
        {"", "", "17未设置"},
        {"", "", "18未设置"},
        {"", "", "19未设置"},
        {"", "", "20未设置"},
        {"", "", "21未设置"},
        {"", "", "22未设置"},
        {"", "出现反向K线计数平", "有订单时 从最早下的一单的开仓位置所在的K线 计算出现反向K线的个数 不连续也算 只计数反向K线 达到多少个后 平仓 参数在后面b23"},
        {"", "出现反向K线平", "有订单时 检测最近生成的一根K线 是否与订单方向相反 出现反向K线 先平仓 一分钟运行一次 多次有效"},
        {"", "出现正向K线计数平", "有订单时 从最早下的一单的开仓位置所在的K线 计算出现正向K线的个数 不连续也算 只计数正向K线 达到多少个后 平仓 参数在后面a25  "},
        {"", "连续正向K线止盈平", "当最近几根连续K线与订单方向相同时 止盈平仓 中间不能有反向K线  参数在后面a26 默认3根K线 最大可以设置为5 可以和 上面 出现反向K线平 同时开启\n注意 它不参考你下单的位置 只参考最近几根连续K线的方向 "},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
     };
   string table9[zs63][3] =//
     {
        {"", "平仓后禁止再开仓", " 开启这个按钮 行情方向转换 全平仓 检测到空仓时 及时进入 仅平仓模式 不再 反向跟随 手动操作 一次有效\n 空仓时也可以开启 它会等待有订单时 再开始工作 "},
        {"", "1_PB Channel止盈", "参考 PB Channel 指标 上下线 止盈 "},
        {"", "2_ama_slope止盈", "参考ama-slope-indicator 指标 超过多少平仓 止盈 正负自动计算 正整数 一定要先修改这个值再开启 参数在后面 i2   "},
        {"", "3_X-CCI TREND止盈", "参考指标 !!!-MT4 X-CCI TREND-03.ex4 当指标大于 设定值时 止盈平仓 参数后面 d3"},
        {"", "4_CCI_NUF_v5止盈", "参考指标 CCI_NUF_v5 止盈平仓 默认参考次K线指标值 平仓 可改为参考当前未收盘K线指标值平仓 参数 h4 i4"},
        {"", "5_div_stochv5止盈", "参考指标 div-stochv5-indicator 比较次K线和次次K线 当发现 柱体 没有 延续趋势时 平仓 注意 不是以颜色区分 柱体的下降 视为一种反向趋势 \n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用 "},
        {"", "", "未设置"},
        {"", "7_BB_bars止盈", "参考指标 bollinger-band-bars 默认 参考 次K线触及上下轨平仓 一分钟检测一次 后面参数i7  可改为 0 参考当前K线 实时运行 \n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "10_供需区域止盈", "参考指标 Supply-Demand-Zones ahtf BT 2.ex4 需要指标加载到当前图表 触及最近的矩形 止盈出局  默认实时检测 参数i10 可改为60秒检测一次 注意新生成的矩形 也算"},
        {"", "11_shved供需止盈", "参考指标 shved_supply_and_demand BT.ex4 需要指标加载到当前图表 触及最近的矩形 止盈出局  默认实时检测 参数i10 可改为60秒检测一次  注意新生成的矩形 也算"},
        {"", "一根反向K线平仓", "有订单时 最近出现一根实体 与订单反向 的K线 平仓"},
        {"", "两根反向K线平仓", "有订单时 最近出现连续两根实体 与订单反向 的K线 平仓"},
        {"", "14_Chaos_Visual竖线平", "参考指标 Chaos Visual averages 1.43 出现竖线时 平仓 一分钟检测一次 检测的是次K线"},
        {"", "15_Chaos_Visual顶底平", "参考指标 Chaos Visual averages 1.43 指标的的 两条曲线的值  比较后选取最大值的曲线 超过设定值后 平仓  监控的是当前K线 一分钟检测一次  参数在后面h15 i15  "},
        {"", "16_Hama Jurik暂缓止盈", "参考指标 Hama Jurik  MTF BT 当单边运行时 柱体 出现 并排情况 当并排柱体个数大于多少时 行情可能进入震荡 先平仓观望 参数在后面 g16 h16 \n 平仓时 可以选择 立即平仓 柱体 上下边缘平仓 注意信号反转不会平仓 如需要 请同时开启 t4_5 按钮 "},
        {"", "17_FOREX_FVG反转止盈", "参考指标 FOREX FVG Indicator 追单 出现反向信号时 止盈平仓 参数在 h17 指标默认是10个基点 可以调大或调小 改变信号出现的频率"},
        {"", "18_FOREX_FVG出现止盈", "参考指标 FOREX FVG Indicator 顺势追单时 出现顺势信号时 止盈平仓 这样方式只适合快速小止盈 参数在 h17 指标默认是10个基点 可以调大或调小 改变信号出现的频率"},
        {"", "备", "19未设置"},
        {"", "", "20未设置"},
        {"", "", "21未设置"},
        {"", "", "22未设置"},
        {"", "", "23未设置"},
        {"", "布林带上下轨止盈平", "参考布林带指标的 上下轨止盈 参数在 e24 ~ i24"},
        {"", "布林带中轨止盈平", "参考布林带指标的 中轨止盈 参数在 e24 ~ i24"},
        {"", "", "未设置"},
     };
   string table10[zs63][3] =//
     {

        {"", "平仓后关闭主开关", "平仓后 空仓时 关闭主开关 适用于 手动下单 平仓后  防止忘记关主开关   多次有效  按钮不受主开关控制 有单时可开启 "},
        {"", "开仓后关闭主开关", "检测到 有订单时 关闭主开关 适用于 多开图表加载多个EA时 组合使用 常用于开仓后 把平仓交给另一个图表的EA接管 按钮不受主开关控制 多次有效 "},
        {"", "空仓时开启主开关", "检测到  空仓时 开启主开关  适用于 多开图表加载多个EA时 组合使用 常用于检测到空仓时 进入 指标开仓模式 \n可以和上面的 开仓后关闭主开关 结合使用 按钮不受主开关控制 多次有效"},
        {"", "", "未设置"},
        {"", "4_Hama_Jurik实体限制", "参考指标 Hama Jurik  MTF BT.ex4 限制开仓方向 只能开指标指示方向的单 结合前面的 跟随类按钮使用 可以指定指标运行的周期 参数在g0 不参考当前EA运行的周期"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "12_Breakout延迟止损", " 参考指标 XU v6-Breakout.ex4 参数在a13 b13 指标参数的 三个值 在 g14 h14 i14 下面几个使用同一指标参数 "},
        {"", "13_Breakout箱体止损", " 参考指标 XU v6-Breakout.ex4 参数在a13  指标参数的 三个值 在 g14 h14 i14 下面几个使用同一指标参数 "},
        {"", "14_Breakout箱体止盈", " 参数在a14 当价格 触及箱体 边缘时 止盈  参考指标 XU v6-Breakout.ex4"},
        {"", "15_Breakout止盈反手", "参数在b14 当价格 触及箱体 边缘时 止盈后反手开仓  参考指标 XU v6-Breakout.ex4"},
        {"", "16_Breakout挂横线追B", "回撤到在箱体边缘 挂Buy单追 使用 渐进式触线开仓 参数在c14  渐进式触线开仓 参数在 EA主参数 onC_i26 onC_j26 按钮一次有效"},
        {"", "17_Breakout挂横线追S", "回撤到在箱体边缘 挂Sell单追 使用 渐进式触线开仓 参数在c14  渐进式触线开仓 参数在 EA主参数 onC_i26 onC_j26 按钮一次有效"},        
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "", "未设置"},
        {"", "布林带上下轨止损平", "参考布林带指标的 上下轨止损 参数在 e24 ~ i24"},
        {"", "布林带中轨止损平", "参考布林带指标的 中轨止损 参数在 e24 ~ i24"},

     };
   string table11[zs63][3] =//
     {
        {"", "0_ZerolagRVI追随", "参考指标 colorzerolagrvi 箭头 指标会重绘 慎重使用 \n使用默认参数 如果想修改默认参数 导航找到指标右键修改 直接在源码修改参数  点 编写 编译一下使用"},
        {"", "1_cSuper_Trend追随", "参考指标 cSuper Trend.ex4 "},
        {"", "2_chaos_oscillator追随", "参考指标 chaos-oscillator"},
        {"", "3_dynamic_cycle追随", "参考指标 dynamic-cycle-explorer-indicator"},
        {"", "4_demark_v1追随", "参考指标 demark-v1-01-indicator 短线 提前设置好 止盈止损 "},
        {"", "5_HaosVisual箭头开", "参考指标 HaosVisual - averages (divergence + alerts)  这个指标需要加载到EA所在的图表 EA读取的是指标生成的箭头 提前设设置好 a0 b0止盈止损点数 没设置止损点数时 按箭头位置加偏移做止损位\n适合仅平仓模式"},
        {"", "6_Trend_Buzzer追随", "未设置"},
        {"", "7_dss_oscillator追随", "参考指标 dss-oscillator 指标偶尔有重绘现象 平仓代码 改为K线收盘运行一次 开仓有上下限 限制 中间段不开仓 参数 在g7 h7 "},
        {"", "8_rsx_nrp_MBFX追随", "参考指标 rsx nrp_alerts 这个指标和MBFX Timing指标一样这个有源码 开仓有上下限 限制 参数在g8 h8 i8  适合仅平仓模式\n可以参考指标值平仓参数在g9 h9 i9 默认参考的是指标颜色"},
        {"", "9_GT_SC_F追随", "参考指标 GT SC ENTRY F "},
        {"", "10_Touchline#2追随", "参考指标Touchline #2.ex4 参考上下阴线的颜色 如果K线实体很小 变颜色的话 忽略这根K线的颜色变换"},
        {"", "", "未设置"},
        {"", "12_XARDg_RSI交叉开", " 参考指标 !!!-MT4 X-XARDg-RSIOMA 参考指标的 金叉 死叉 开仓 信号会重绘最近3根K线的信号 所以1和2号K线同时变换时 才生效  开仓有上下限 参数在后面 h12 i12 "},
        {"", "13_!XPS v8追随", "参考指标 !XPS v8 TRENDBARS.ex4 当K线颜色变成中性颜色时  是否平仓 参数在c13 "},
        {"", "", "未设置"},
     };
/////////////////////////////////
   string ostr_a[zs63][3] =//
     {

        {"", "", "全局 自动追随 自动化 参考指标开指引方向的第一单 开仓 止损点数 默认0 开仓时不设置止损 测试"},// 0
        {"", "", "全局  追随开仓 第一列通用 开仓时 止损点数 默认0 开仓时不设置止损"},// 1
        {"", "", "自动化最近K线止损 参数 计算最近多少根K线 确定最高最低点 默认7根 "},// 0
        {"", "", "PZ_SwingTrading追随 指标 第二个参数 TrendPeriod 默认 200  "},// 3
        {"", "", "NeuroShell追随 指标参数 Period 默认30"},// 4
        {"", "", "LevelStop_Reverse追随 指标第三个参数 Atr Period 默认10 "},// 5
        {"", "", "SuperTrend nrp追随 指标参数 Period 周期 默认10 指标实际时参考ATR的变种"},// 6
        {"", "", "AW_Turtles追随 需要的参数 指标的第一个周期参数值 默认使用指标默认24"},// 7
        {"", "", "每日盈利目标 百分比 盈利参数 整数1-100"},// 8
        {"", "", "每日盈利目标 金额 盈利参数 整数"},// 9
        {"", "", "Buy Sell Magic追随 指标第一个参数 SignalPeriod 默认8"},// 4
        {"", "", "super trend 追随 指标第三个参数 Ma Period 均线周期 默认8 它是这个指标的基准 "},// 5
        {"", "", "Trend envelopes追随 指标参数 均线周期 MaPeriod 默认21"},// 6
        {"", "", "13_Breakout箱体止损 参数 突破箱体时止损 参数是百分比  如 110 或者 带小数点 都可以"},// 7
        {"", "", "14_Breakout箱体止盈 参数 触及箱体边缘 止盈 参数是百分比  如 95 100 或者 带小数点 都可以 "},// 5
        {"", "", "Gann_averages追随 指标第二个参数 HighLowPeriod 周期 默认10"},// 6
        {"", "", "触及阻力均线开仓 均线参数  默认72 建议 9或72 "},// 7
        {"", "", "ptl 3.1 追随 参数 是否参考中间灰色K线平仓 默认0 false 不参考 忽略灰色K线 或 改为 1 true 出现灰色K线平仓 "},// 7
        {"", "", "重要数据发布暂停 参数 开始的小时数 本地时间 默认 8"},// 9
        {"", "", "开仓延迟设保本 参数 默认延迟 60 分钟"},// 8
        {"", "", "PPO指标参数 第一个 指定周期运行 默认0 当前周期"},// 8
        {"", "", "PPO平仓 PPO追随   共用平仓参数 运行时 如遇到第一个变色K线 可选择跳过 跳过的次数 默认0 不跳过 最大2 在大就没有必要了"},// 8
        {"", "", "22_Kingfisher's Net 指标第一个参数 period 周期 默认55"},// 7
        {"", "", "定时开启主开关 参数 本地时间 时钟的 分钟值 当到了 这个时间时  开启主开关 设置参数 0-60 默认-1不生效"},// 7
        {"", "", "24_candles+v跟随 指标第一个参数 指标运行周期  默认0 当前周期 可以不参考当前图表周期 可选 分钟数 1 5 15 60  但基本不需要修改 除非使用多周期组合策略"},// 7
        {"", "", "出现正向K线计数平 参数 只计数正向K线 达到多少个后 平仓 默认5 正整数 没有上限 可以10 20   "},// 7
        {"", "", "连续正向K线止盈平 参数 默认3 当最近三根K线与订单方向相同时 止盈平仓 可选参数 1 2 3 4 5 最大值只能是5  "},// 7
     } ;

   string ostr_b[zs63][3] =//
     {

        {"", "", "全局 自动追随 自动化 参考指标开指引方向的第一单 止盈点数 默认0 开仓时不设置止盈 测试"},// 0
        {"", "", "全局 自动追随 追随开仓 第一列通用 开仓时 止盈点数 默认0 开仓时不设置止盈"},// 1
        {"", "", "开仓最近K线止损 参数 计算最近多少根K线 确定最高最低点 默认7根"},// 2
        {"", "", " PZ_SwingTrading追随 指标 第三个参数 SwingPeriod 默认 120"},// 3
        {"", "", "NeuroShell追随 指标参数 Signal Sensitivity 默认 4.0"},// 4
        {"", "", "LevelStop_Reverse追随 指标第四个参数 Atr Multiplier 默认3.0"},// 5
        {"", "", "SuperTrend nrp追随 指标参数 multiplier  倍数 默认2.0 不是指标默认参数  指标实际时参考ATR的变种 这里就是止损位 ATR的倍数"},// 6
        {"", "", "Tani Forex追随 指标第一个参数 ATRMode ATR模式 默认启动 1 ture 或 0 false 改0时 使用后一个c7 的止损参数  "},// 7
        {"", "", "每日盈利目标 百分比 亏损极限参数 整数1-100 默认100% 不启用"},// 8
        {"", "", "每日盈利目标 金额 亏损极限参数 整数 默认999"},// 9
        {"", "", "Buy Sell Magic追随 指标第二个参数 ArrowPeriod 默认2"},// 4
        {"", "", "super trend 追随 指标第三个参数 Ma type 均线方法 默认14 EMA "},// 8
        {"", "", "Trend envelopes追随 指标参数 均线方法 MaMethod 默认6 数字6是怎么得来的 是从0开始按顺序 包含0 从上往下数出来的 不精通尽量不要修改哈"},// 6
        {"", "", "12_Breakout延迟止损 参数 突破箱体时  等待多少秒，再检测一次，如果价格不回来，止损出局，防止假突破 "},// 7
        {"", "", "15_Breakout止盈反手 参数 触及箱体边缘 止盈后反手 参数是百分比  如 96 100 110 或者 带小数点 都可以 "},// 5
        {"", "", "Gann_averages追随 指标第三个参数 ClosePeriod 周期 默认5"},// 6
        {"", "", "触及阻力均线开仓 开仓个数  默认 5 次"},// 7
        {"", "", "ptl 3.1 追随 指标参数 PTL settings  SlowLength 默认 7"},// 7
        {"", "", "重要数据发布暂停 参数 开始的分钟数 本地时间 默认 30"},// 9
        {"", "", "参数 可编辑"},// 8
        {"", "", "PPO指标参数 第2个 FastPeriod 默认9"},// 8
        {"", "", "PPO追随 参数 当柱体颜色变换时 变换颜色的那根K线值必须大于多少 才追随开仓 防止窄幅震荡 默认0.0002"},// 8
        {"", "", "22_Kingfisher's Net 指标第二个参数 smooth 周期 默认11"},// 8
        {"", "", "出现反向K线计数平 参数 只计数反向K线 达到多少个后 平仓 默认3 正整数 没有上限 可以10 20"},// 8
        {"", "", "24_candles+v跟随 指标第二个 关键参数 默认8 x3的那个 不使用指标默认值  加载指标时需调整 选带extra smoothed 字样的 可以调整下两个参数 以使用更高级功能\n 参数值是从0开始数数 增加而来"},// 8
     } ;

   string ostr_c[zs63][3] =//
     {

        {"", "", "全局参数 允许开仓的时间 从几点开始 包含参数的那个小时  自动化追随通用 使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题"},// 0
        {"", "", "全局参数 允许开仓的时间 从几点开始 包含参数的那个小时  第一列开仓通用 使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题 "},// 1
        {"", "", "自动化最近K线止损 开仓最近K线止损 共用参数 计算出K线最高最低点后加上多少偏移 最小的基点pips 默认20"},// 2
        {"", "", "平均K线图 追随 上升或下降途中 遇到第一个反向K线 忽略一次 计数 最大忽略2次 再大就没有意义了 "},// 3
        {"", "", "参数 可编辑"},// 4
        {"", "", "LevelStop_Reverse追随 指标第五个参数 Smoothing Period 默认10"},// 5
        {"", "", "SuperTtrend试验追随 指标第二个参数  period 默认 66"},// 6
        {"", "", "Tani Forex追随 指标第二个参数 StopPips 不使用ATR模式时 固定止损点数来变换信号 默认 80 是最小基点 "},// 7
        {"", "", "8_rsx_nrp_MBFX追随 参数  在中间区间变色时 是否允许平仓 默认0 允许平仓 改1 不允许平仓  但这个只能在仅平仓模式时有效 由后面g8 控制 是它的一个辅助参数 "},// 8
        {"", "", "参数 可编辑"},// 9
        {"", "", "Jurik half trend追随 指标第一个参数 Period 默认 2 "},// 4
        {"", "", "super trend 追随 指标第五个参数 Ma price 计算使用的均线价格 默认0 Close"},// 5
        {"", "", "HalfTrend追随2 指标第二个参数 Amplitude 默认 2.0"},// 6
        {"", "", "13_!XPS v8追随 参数 当K线 颜色 变成 中性 颜色 时  是否平仓 默认 0 不平 改为1 平仓"},// 7
        {"", "", "16_Breakout挂横线追B 17_Breakout挂横线追S 百分比参数 回撤到 多少挂单 默认90  "},// 8
        {"", "", "Gann_averages追随 指标第四个参数 MaMethod  均线方法 使用14 LWMA 不是默认参数 加载指标时 记得修改"},// 6
        {"", "", "触及阻力均线开仓 开仓间隔 等待时间  默认 60 秒"},// 7
        {"", "", "ptl 3.1 追随 指标参数 PTL settings  SlowPipDisplace 默认 0.0"},// 7
        {"", "", "重要数据发布暂停 参数 触发暂停后 等待多少分钟 重新启动 自动交易 默认 60 分钟"},// 9
        {"", "", "参数 可编辑"},// 8
        {"", "", "PPO指标参数 第3个 SlowPeriod 默认26"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "22_Kingfisher's Net 指标第三个参数 UseHTFFisher 是否使用多周期共振 1默认启用  0关闭 "},// 9
        {"", "", "参数 可编辑"},// 8
        {"", "", "24_candles+v跟随 指标第四个 参数 Ma period  默认1 当前面的参数  选择 带extra smoothed 字样的时 才需要修改 "},// 8
     } ;

   string ostr_d[zs63][3] =//
     {

        {"", "", "全局参数 允许开仓的时间 结束于几点 包含参数的那个小时  自动化追随通用 使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题"},// 0
        {"", "", "全局参数 允许开仓的时间 结束于几点 包含参数的那个小时  第一列开仓通用 使用的是GMT+ 0 永远和北京时间相差8个小时 \n注意参考的不是服务器时间 方便统一不同外汇平台服务器时间不同的问题 "},// 1
        {"", "", "Price_Channel追随 第二列第一个参数 指标第一个参数 默认21 "},// 2
        {"", "", "3_X-CCI TREND止盈 参数 指标值大于 多少时 止盈平仓  默认 200 正负已自动计算 填正整数"},// 3
        {"", "", "默认 启用 指标限制时  使用 的周期 指标限制 没有单独可以设置周期时 使用这个参数 风控通用 默认0   当前图表周期 可以不使用EA所在的图表周期  改为 5 15  30 60 指定周期"},// 4
        {"", "", "LevelStop_Reverse追随 指标第六个参数 Smoothing Period的均线方法  默认20  数字20是怎么得来的 是从0开始按顺序 包含0 从上往下数出来的 不精通尽量不要修改哈"},// 5
        {"", "", "SuperTtrend试验追随 指标第三个参数  multiplier 默认 2.236"},// 6
        {"", "", "Tani Forex追随 指标第三个参数 ATRPeriod  周期 默认 9"},// 7
        {"", "", "当日亏损次数 暂停 参数 亏损次数 默认2次  亏损2次就暂停交易"},// 8
        {"", "", "当日连续亏损次数 暂停 参数 亏损次数 默认2次  连亏2次就暂停交易"},// 9
        {"", "", "参数 可编辑"},// 6
        {"", "", "super trend 追随 指标第六个参数 Calculate using 使用那种预测方法 它生成的止损线和前面的均线 交叉时 就会反转信号 默认6  "},// 7
        {"", "", "Instantaneous Trend 追随 指标第二个参数 价格方法 默认 4 值是数出来的 从0开始数"},// 8
        {"", "", "震荡突破 限制 兜底 参数 指标运行周期 默认0 当前图表周期 可以不使用EA所在的图表周期  改为 5 15  30 60 指定周期"},// 9
        {"", "", "NeuroShell限制 参数 指标运行周期 默认0 当前图表周期 可以不使用EA所在的图表周期  改为 5 15  30 60 指定周期"},// 8
        {"", "", "Gann_averages追随 指标第五个参数 Double smoothed average 默认0 false  1表示true"},// 6
        {"", "", "触及阻力均线开仓 开仓距离均线位置的偏移点数 默认 0 不偏移 正整数 靠近现价 负整数 远离现价 "},// 7
        {"", "", "ptl 3.1 追随 指标参数 PTL settings  FastLength 默认 3"},// 7
        {"", "", "Wilders Trailing限制 参数 指标运行周期 默认0 当前图表周期 可以不使用EA所在的图表周期  改为 5 15  30 60 指定周期"},// 6
        {"", "", "参数 可编辑"},// 8
        {"", "", "PPO指标参数 第4个 SignPeriod 默认9"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "22_Kingfisher's Net指标第四个参数userHTF 多周期共振的周期 大周期过滤 指标默认参数是60 加载指标时参数需改为比当前周期大一个的周期 可以填周期的分钟数 如15 30 60 240\n默认100001 表示使用比当前周期大一个的周期 如果填100002 表示使用比当前周期大二个的周期 "},// 8
        {"", "", "afl_winner剥头皮 参数 平仓模式 默认0 信号转换时平仓 改1 指定指标数值超过多少就平仓 参数在后两个 改2 不显示柱体时平 不用等信号反转 参数在i23 "},// 8
        {"", "", "24_candles+v跟随 指标第五个 参数 Ma type  默认0 当前面的参数选择 带extra smoothed 字样的时 才需要修改"},// 8
     } ;

   string ostr_e[zs63][3] =//
     {

        {"", "", "自动化ATR止盈止损 开仓止损参数 计算当时ATR值的多少倍 倍数 如果参数是0 即不启用ATR止损 原理是定时修改前面全局的 止损止盈点数 "},// 2
        {"", "", "开仓ATR止盈止损 开仓止损参数 计算当时ATR值的多少倍 倍数 如果参数是0 即不启用ATR止损 原理是定时修改前面全局的 止损止盈点数"},// 2
        {"", "", "自动化ATR止盈止损 ATR参数 默认14 "},// 2
        {"", "", "SuperTrend nrp限制 参数 使用哪个图表周期的 SuperTrend nrp追随 的值 默认5 使用5分钟周期的指标值"},// 5
        {"", "", "参数 可编辑"},// 6
        {"", "", "LevelStop_Reverse追随 指标第九个参数 Filter to use 默认0.0"},// 7
        {"", "", "SuperTtrend试验追随 指标第四个参数  mid Price Period 默认 10"},// 8
        {"", "", "Tani Forex追随 指标第四个参数 ATRmultiple  ATR倍数 默认 3.0"},// 9
        {"", "", "当日亏损次数 暂停 参数 是否开启只暂停一段时间  晚上继续恢复交易  默认0 false 改为 1 true 开启 "},// 6
        {"", "", "当日连续亏损次数 暂停 参数 是否开启只暂停一段时间  晚上继续恢复交易  默认0 false 改为 1 true 开启"},// 7
        {"", "", "#MT TrendLine主追随 副追随 共用参数 信号转换后 开仓的次数限制 主要用于用止盈参数的情况 "},// 8
        {"", "", "super trend 追随 指标第七个参数 Calculate period 周期 默认5"},// 9
        {"", "", "Instantaneous Trend 追随 指标第三个参数 Alpha 默认 0.07"},// 6
        {"", "", "震荡突破 限制 兜底 参数  最近几根K线指标值 都小于多少时  判断行情进入了 窄幅震荡 限制双向开仓 默认3 如为1 只参考当前收盘K线 0不执行\n 3和1的区别是 3时 需要最近三根单向指标值都进入预设值 才开始限制开仓 当只有一根反转信号时 无论值多小 都不限制 "},// 8
        {"", "", "NeuroShell限制 指标第一个参数 period 指标默认30 "},// 9
        {"", "", "Gann_averages追随 指标第六个参数 Filter 默认0.0 这个是过滤器 如果不想变换信号频繁 可以增加这个值"},// 6
        {"", "", "触及阻力均线开仓 均线方法  默认使用 1 EMA  0是 SMA  2 SMMA 3 LWMA"},// 7
        {"", "", "ptl 3.1 追随 指标参数 PTL settings  FastPipDisplace 默认 0.0"},// 7
        {"", "", "震荡突破反转追随 参数 指标突破 虚线水平线后又回到0水平面反转时 统计 经过多少根K线 超过设定值 就不开仓 默认10  "},// 8
        {"", "", "AMA_bands追随 参数 默认0 等待反转箭头平仓 改为1 出现 X 直接平仓"},// 8
        {"", "", "PPO指标参数 第5个 Price  默认0 Close"},// 8
        {"", "", ""},// 8
        {"", "", "22_Kingfisher's Net 指标第五个参数HTFperiod 大周期过滤 使用的指标参数 默认同上 55"},// 8
        {"", "", "afl_winner剥头皮 参数 Buy单 指定指标值超过多少就平仓   默认值 95   范围 1 - 100 正整数"},// 8
        {"", "", "布林带止盈止损参数  图表周期 默认0 当前图表周期 可以指定 5 15 30 60 240"},// 8
     } ;

   string ostr_f[zs63][3] =//
     {

        {"", "", "自动化ATR止盈止损 开仓止盈参数 计算当时ATR值的多少倍 倍数 如果参数是0 即不启用ATR止盈 "},// 2
        {"", "", "开仓ATR止盈止损 开仓止盈参数 计算当时ATR值的多少倍 倍数 如果参数是0 即不启用ATR止盈"},// 2
        {"", "", "开仓ATR止盈止损 ATR参数 默认14 "},// 2
        {"", "", "88_filter平仓 参数  指标值超过多少开始平默认6 这个值看你交易的品种和周期 改成合适的 \n不用整数 可以使用一位小数点"},// 5
        {"", "", "Peak平仓 参数  指标值超过多少开始平仓 默认25 这个值看你交易的品种和周期 改成合适的 \n不用整数 可以使用一位小数点"},// 6
        {"", "", "LevelStop_Reverse追随 指标第十个参数 Filter Period 默认0"},// 7
        {"", "", "SuperTtrend试验追随 指标第五个参数 Calculate using? 默认0"},// 8
        {"", "", "Tani Forex追随 指标第五个参数 ATRSmoothing   默认 0"},// 9
        {"", "", "当日亏损次数 暂停 参数  只暂停一段时间  晚上 几点 再恢复交易 参数是 服务器时间 小时数 默认14"},// 7
        {"", "", "当日连续亏损次数 暂停 参数  只暂停一段时间  晚上 几点 再恢复交易 参数是 服务器时间 小时数 默认14"},// 8
        {"", "", "盈利目标达到后 重置 参数 默认单次有效 0 false 如改为 1 true 每日没有亏损订单时 都会重置一次 "},// 9
        {"", "", "super trend 追随 指标第八个参数 Calculate deviation 偏差  默认2.0"},// 6
        {"", "", "参数 可编辑"},// 7
        {"", "", "震荡突破 限制 兜底 参数  最近几根K线指标值 都小于多少时  判断行情进入了窄幅震荡 限制双向开仓 指标值小于多少  正数 绝对值 默认0.02  "},// 8
        {"", "", "NeuroShell限制 指标第二个参数 Signal 指标默认4.0"},// 7
        {"", "", "Gann_averages追随 指标第七个参数 Filter 计算的方法 默认0 "},// 6
        {"", "", "触及阻力均线开仓 均线使用的价格   默认使用 0 CLOSE 共可选 0 ~ 6  "},// 7
        {"", "", "17_cCandle_Shadow追随 指标参数 MaMetod 均线方法 默认3"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "19_#FS30_8追随 指标第一个参数 均线方法 默认2"},// 8
        {"", "", "PPO指标参数 第6个 Color Change On 默认0 第一个"},// 8
        {"", "", "21_divergence回踩开 参数 行情出现延缓有回踩迹象时  出现的变亮色的柱体 值 必须大于多少 才允许开一单  默认值0.0001 正负已自动计算   "},// 8
        {"", "", "22_Kingfisher's Net 指标第6个参数HTFsmooth 大周期过滤 使用的指标参数 默认同上 11"},// 8
        {"", "", "afl_winner剥头皮 参数 Sell单 指定指标值低于多少就平仓   默认值 5   范围 1 - 100 正整数"},// 8
        {"", "", "布林带止盈止损参数  获取第几个K线的指标值 默认1 最近的收盘K线 可以指定 0 当前未收盘K线 指标值"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},//8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8

     } ;
   string ostr_g[zs63][3] =//
     {
        {"", "", "限制类指标 指定运行的时间周期 默认0 参考EA当前运行的周期  可以指定如 5 15 30 60  这个参数是 t10那一列通用参数 特殊说明的 按钮除外"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "生成止损箭头参数 触及箭头时 等待60秒 还是等 K线收盘后 K线没收回来 开始平仓  1表示等60秒 0表示等收K线 60秒可以改 在主参数g0"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "2xMA均线追随  指标参数 第二个参数 Fast ma period 快周期均线 默认5 不是指标默认参数 注意修改 使用的是 A_MT4持仓助手_2xMA均线模板.tpl 模版参数"},// 8
        {"", "", "盈利后保本 参数 平均价 盈利多少个点后 把止损线 移动到保本处 最小的基点 正整数 默认200"},// 8
        {"", "", "7_dss_oscillator追随 参数 开仓下限 默认30 在中间段不开仓  "},// 8
        {"", "", "8_rsx_nrp_MBFX追随  是否启动 参考指标颜色平仓 默认1 启动 改0不启动 参数在后面h8 i8 下一行g9和这个参数 必须有一个是启动的 可以同时启动"},// 8
        {"", "", "8_rsx_nrp_MBFX追随  是否启动 参考指标数值平仓 默认0 不启动 改为1启动  参数在后面 h9 i9 "},// 8
        {"", "", "10_供需区域止损 参数 有订单时 是否更新距 现价 最近矩形的价格 默认1 更新 当产生新的矩形时 把止损价格移到这个矩形 改0 不移动止损价格 只参考 最早的订单生成时 计算的一次止损价格 空仓时重置"},// 8
        {"", "", "11_shved供需止损 参数 有订单时 是否更新距 现价 最近矩形的价格 默认1 更新 当产生新的矩形时 把止损价格移到这个矩形 改0 不移动止损价格 只参考 最早的订单生成时 计算的一次止损价格 空仓时重置"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "13_Breakout箱体止损 止盈  参数  XU v6-Breakout.ex4 指标的 boxbarperiods 参数 计算最近几个K线 指标默认16根 包含当前K线"},// 8
        {"", "", "15_adx_trend追随 参数 0 默认以0轴线区分多空信号 不参考 柱体的粗细 改为1 参考 柱体粗细 区分多空信号  信号变换更频繁 慎用 "},// 8
        {"", "", "16_Hama Jurik暂缓止盈 参数 柱体 出现 并排情况 当并排柱体个数大于多少时 平仓 默认5 只计算 离当前趋势方向远的 柱体一端并排情况"},// 8
        {"", "", "17_cCandle_Shadow追随 指标参数 MaPeriod 均线周期 默认10"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "19_#FS30_8追随 指标第二个参数 均线周期 默认6 "},// 8
        {"", "", "20_cynthias_trend追随 参数 默认0 不跳过 改为1 当遇到第一根变色K线时 可选择忽略跳过  建议参数不要大于2 跳过太多k线 指标就失去了意义  "},// 8
        {"", "", " 参数  可编辑"},// 8
        {"", "", "22_Kingfisher's Net 指标第7个参数 MainFisherSmoothing 主均线方法 默认0  0是按顺序数出来的 可以选 0 1 2"},// 8
        {"", "", "23_afl_winner剥头皮 参数 Buy单开仓限制 当大于多少时  信号转换也 不允许开多单  默认50   范围 1 - 100 正整数"},// 8
        {"", "", "布林带止盈止损参数  布林带指标的参数 周期 默认20 "},// 7

     } ;
   string ostr_h[zs63][3] =//
     {
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "生成止损箭头参数  平仓时 是平箭头之后开的订单 还是平货币对全部的订单  1表示平箭头之后开的订单 0表示全平订单"},// 8
        {"", "", "4_CCI_NUF_v5止盈 参数 超过设定值 止盈平仓 默认200 正负已自动计算 正整数"},// 8
        {"", "", "2xMA均线追随  指标参数  Slow ma period 慢周期均线 默认13 不是指标默认参数 注意修改 使用的是 A_MT4持仓助手_2xMA均线模板.tpl 模版参数"},// 8
        {"", "", "盈利后保本 参数 平均价 盈利多少个点后 先平总仓位的百分之多少  再设置保本 0-100 %  默认0 不平部分仓位"},// 8
        {"", "", "7_dss_oscillator追随 参数 开仓上限 默认70 在中间段不开仓  "},// 8
        {"", "", "8_rsx_nrp_MBFX追随 参数 开仓下限 默认20 在中间区间时不会开仓 ,如果在中间时 变色也不想平仓时 可以修改前面c8 的参数实现 但这个只能在仅平仓模式时有效    "},// 8
        {"", "", "8_rsx_nrp_MBFX追随 参数  指标值 低于多少时平仓   默认8  当前面g9启动时 参数才有效"},// 8
        {"", "", "10_供需区域止损 参数 当前面g10参数为1时生效 允许跳过距现价太近产生矩形被打止损的 数量 默认1 跳过一次 止损价格暂时不移动到这个矩形 建议最大跳过2次 不然就失去了意义 空仓时重置 "},// 8
        {"", "", "11_shved供需止损 参数 当前面g11参数为1时生效 允许跳过距现价太近产生矩形被打止损的 数量 默认1 跳过一次 止损价格暂时不移动到这个矩形 建议最大跳过2次 不然就失去了意义 空仓时重置 "},// 8
        {"", "", "12_XARDg_RSI交叉开 参数 开仓 下限 默认20"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "13_Breakout箱体止损 止盈  参数  XU v6-Breakout.ex4 指标的 boxbarmode 不同模式 具体是什么，我也没有测试，默认1 如果不清楚尽量不要改 "},// 8
        {"", "", "15_Chaos_Visual顶底平 参数 指标值 超过多少时 平仓 顶部用 默认30 可以有小数点 "},// 8
        {"", "", "16_Hama Jurik暂缓止盈 参数 柱体出现了并排情况 默认 0立即平仓 1柱体上下端 利润大的一端平仓  2柱体上下端 利润小的一端平仓 "},// 8
        {"", "", "17_FOREX_FVG反转止盈 参数 指标的第二个参数 指标默认是10个基点 可以调大或调小 改变信号出现的频率 "},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "19_#FS30_8追随 指标第三个参数 均线2方法 默认3 "},// 8
        {"", "", "20_THV3快线追随 参数 开仓上限 中间不开仓 默认 0.00004 注意小数点位数 "},// 8
        {"", "", " 参数  可编辑"},// 8
        {"", "", "22_Kingfisher's Net 指标第8个参数 HTFFisherSmoothing 大周期共振 均线方法 默认0  0是按顺序数出来的 可以选 0 1 2"},// 8
        {"", "", "23_afl_winner剥头皮 参数 Sell单开仓限制 当小于多少时  信号转换也 不允许开空单  默认50   范围 1 - 100 正整数"},// 8
        {"", "", "布林带止盈止损参数  获取到指标值后 再偏移一点 以便更好的的止盈 止盈偏移点数 最小的基点  正数 有利的偏移 负数 不利的偏移 默认0 点差比较大的货币对 需要调整 不然对空单有影响"},// 9
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},//8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8
     } ;
   string ostr_i[zs63][3] =//
     {
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "ama_slope止盈 参数 大于这个值 止盈平仓 参数一定要调整后 再开启按键 不同货币对 差别很多"},// 8
        {"", "", "生成止损箭头参数 偏移量  根据指标 提示的位置  加上这个偏移量 生成止损箭头 最小的基点 Pips 正负已自动计算 如果是负值 表示靠近当前价格偏移"},// 8
        {"", "", "4_CCI_NUF_v5止盈 参数 默认1 参考次K线指标值平仓  改0 参考当前未收盘K线指标值 "},// 8
        {"", "", "2xMA均线追随  指标参数  第3个和第11个 参数  均线方法 EMA 默认6 数字6是怎么得来的 是从0开始按顺序 包含0 从上往下数出来的 不精通尽量不要修改哈"},// 8
        {"", "", "盈利后保本 参数 1 默认 每分钟检测一次 改为0 实时检测 会更加消耗系统资源 不是超短线操作 不建议改为 0"},// 8
        {"", "", "7_BB_bars止盈 参数   默认1 参考 次K线触及上下轨平仓 一分钟检测一次   可改为 0 参考当前K线 实时运行 指标会重绘最近三根K线 不建议实时运行"},// 8
        {"", "", "8_rsx_nrp_MBFX追随 参数 开仓上限  默认80 在中间区间时不会开仓 如果在中间时 变色也不想平仓时 可以修改前面c8 的参数 实现  但这个只能在仅平仓模式时有效"},//8
        {"", "", "8_rsx_nrp_MBFX追随 参数  指标值 高于多少时平仓   默认92  当g9启动时 参数才有效"},// 8
        {"", "", "10_供需区域止盈 11_shved供需止盈 共用参数 是否实时运行 默认0  实时运行  改为1 60秒运行一次"},// 8
        {"", "", "60s_trading剥头皮 参数 默认0 开仓时 不带止损  改为1 当自动化全局止损设置为0时 开仓止损点 在信号处"},//8
        {"", "", "12_XARDg_RSI交叉开 参数 开仓 上限 默认80"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "13_Breakout箱体止损 止盈  参数  XU v6-Breakout.ex4 指标的 boxbaroffset 参数 计算时 忽略最近的几根K线 默认0 就是包含当前K线 改1 当前K线就不计算了"},//8
        {"", "", "15_Chaos_Visual顶底平 参数 指标值 低于多少时 平仓 底部用 默认30 可以有小数点 不需要前面加负号 已自动计算"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "参数  可编辑"},//8
        {"", "", "参数 可编辑"},// 8
        {"", "", "19_#FS30_8追随 指标第四个参数 均线2周期 默认2 "},// 8
        {"", "", "20_THV3快线追随 参数 开仓下限 中间不开仓 默认 0.00004 注意小数点位数 已自动计算正负 前面不用带 负号"},// 8
        {"", "", "参数 可编辑"},// 8
        {"", "", "22_Kingfisher's Net 指标第最后一个参数 ATRMultiplier ATR倍数 默认1.4"},//8
        {"", "", "23_afl_winner剥头皮 参数 前面d23 改2时 启用 这个参数是 柱体不显示时 信号的差值 不同货币对需要手动计算 默认0.2 加载指标 Ctrl+ D 查看不同K线指标的输出值 你就知道怎么计算了 "},// 8
        {"", "", "布林带止盈止损参数  获取到指标值后 再偏移一点 以便更好的的止损 止损偏移点数 最小的基点  正数 有利的偏移 负数 不利的偏移 默认0 点差比较大的货币对 需要调整 不然对空单有影响"},// 9
     } ;
////////////////////////////////
   double h = gh, x1 = X[inx], x = x1, y = Y[inx], w = h;
///////////////
   if(B[inx] && B63)//移动子菜单到屏幕外 不删除物件 以在后台能获取到 参数值
     {
      ObjectsDeleteAll(0, p2);
      y = Y[inx];
      B63=false;
     }

   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      if(!B63)
        {
         B63=true;
         y=10000;
         B[inx]=true;
        }
     }
/////////////////////
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(w);//坐标轴移动到 新生成物件的右边
   w = 3;//待生成物件的宽度 如和上一个物件一样 可忽略
   Edit(B[inx], p2 + "lot", ds2(d63lot), "下单手数",  x, y, w, h, false);//false 可编辑
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "shou", "手", "手",  x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "m", "自动跟随", "自动跟随 需要单一方向的订单指引 会多空都跟随 也可以限制跟一个方向 前提是开启前 至少有一个订单 不能多空都有订单\n 窗口隐藏 快捷键 右边的Ctrl左边的那个按键 ",  x, y, w, h);
   x += d(w);
   xm(inx);;//加深 可拖动标题的背景色 和 改变 关闭按键 X Wingdings
   w = 7;
   Edit(B[inx], p2 + "k", (b63zhu) ? "主开关 启用√" : "主开关 停止×", "主开关  ",  x, y, w, h);
   obg(p2 + "k", (b63zhu) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "oc", (b63oc) ? "仅平仓模式√" : "仅平仓模式×", "禁止自动开仓 仅参考信号用来辅助平仓 ",  x, y, w, h);
   obg(p2 + "oc", (b63oc) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "zd", (b63zuiduo) ? "跟多 启用√" : "跟多 停止×", "限制开仓方向 跟多  可以关闭后运行主开关 配合前面的追多 追空 用来辅助平仓 ",  x, y, w, h);
   obg(p2 + "zd", (b63zuiduo) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "zk", (b63zuikong) ? "跟空 启用√" : "跟空 停止×", "限制开仓方向 跟空  可以关闭后运行主开关 配合前面的追多 追空 用来辅助平仓 ",  x, y, w, h);
   obg(p2 + "zk", (b63zuikong) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "fd", (b63buy_RC) ? "风控多单 启用√" : "风控多单 停止×", "对Buy单 启动风控 关闭后 下面 追随类会禁止平Buy仓  风控类 功能的按钮只对Sell单有效 早期风控类按钮 可能还无法控制 等待完善代码  ",  x, y, w, h);
   obg(p2 + "fd", (b63buy_RC) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "fk", (b63sell_RC) ? "风控空单 启用√" : "风控空单 停止×", "对Sell单 启动风控 关闭后 下面 追随类禁止平Sell仓  风控类 功能的按钮只对Buy单有效 早期风控类按钮 可能还无法控制 等待完善代码 ",  x, y, w, h);
   obg(p2 + "fk", (b63sell_RC) ? cr : c0);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "max_lots", (b63_max_lots) ? "总仓位限制 启用√" : "总仓位限制 停止×", "开启后 当仓位 超出设定值时 会限制 所有 短线追单下的 开仓行为 参数在 主EA参数f20  仓位减少后不会自动恢复需手动恢复对应按钮\n 此按钮不受 主开关 控制 它计算 单边的仓位量  超了 就分别限制开仓 主要用途是 开启 第一列 自动开仓 的按钮时 限制开仓总量 ",  x, y, w, h);
   obg(p2 + "max_lots", (b63_max_lots) ? cr : c0);
/////////
   x += d(w);
   Edit(B[inx], p2 + "zd1", (b63zuiduo1) ? "自动切换跟多中..." : "自动切换禁止跟多", "程序 限制开仓 方向 提示... 无法手动切换 一分钟更新一次当前状态",  x, y, w, h);
   obg(p2 + "zd1", (b63zuiduo1) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "zk1", (b63zuikong1) ? "自动切换跟空中..." : "自动切换禁止跟空", "程序 限制开仓 方向 提示... 无法手动切换 一分钟更新一次当前状态",  x, y, w, h);
   obg(p2 + "zk1", (b63zuikong1) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "ATRz", (ATR_true_b) ? "自动化ATR限制解除" : "自动化ATR限制开仓", "自动化ATR开仓限制 状态 提示牌... 无法手动切换 一分钟更新一次当前状态",  x, y, w, h);
   obg(p2 + "ATRz", (ATR_true_b) ? cr : c0);
   x += d(w);
   Edit(B[inx], p2 + "ATRk", (ATR_true_1_b) ? "开仓ATR限制解除" : "开仓ATR限制开仓", "开仓  ATR开仓限制  状态 提示牌... 无法手动切换 一分钟更新一次当前状态",  x, y, w, h);
   obg(p2 + "ATRk", (ATR_true_1_b) ? cr : c0);
/////////////////
   x = x1;//X坐标轴 移到最左边 准备换行
   y += d(h);//Y坐标轴 下移一个物件高度 换行 重新准备生成物件
   w = 8;//待生成物件的宽度 如和上一个物件一样 可忽略 下面是循环 宽度是这个参数控制的
   Edit(B[inx], p2 + "t1", "开仓 t1", "注释 ",  x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "t2", "自动化 测试一 t2", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t3", "自动化 测试二 t3", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t4", "自动化 测试三 t4", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t11", "自动化 测试四 t11", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t7", "自动化 测试五 t7", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t8", "风控一 止损 t8", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t9", "风控二 平仓 t9", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t10", "风控三 t10", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t6", "风控四 限制 t6", "注释 ",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "t5", "风控五 综合 t5", "注释 ",  x, y, w, h);
   x += d(w);
   w = 16;//控制 参数设置 参数的宽度 下面还需要改一个
   Edit(B[inx], p2 + "config", "参数设置", "注释 ",  x, y, w, h);
   for(int i=0; i<zs63; i++)
     {
      x = x1;//X坐标轴 移到最左边 准备换行
      y += d(h);//Y坐标轴 下移一个物件高度 换行 重新准备生成物件
      w = 8;//待生成物件的宽度 如和上一个物件一样 可忽略
      Edit(B[inx], p2 +"t1_"+IntegerToString(i), table[i][1], table[i][2],  x, y, w, h);
      x += d(w);
      w = 10;
      Edit(B[inx], p2 + "t2_"+IntegerToString(i), table2[i][1], table2[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t3_"+IntegerToString(i), table3[i][1], table3[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t4_"+IntegerToString(i), table4[i][1], table4[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t11_"+IntegerToString(i), table11[i][1], table11[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t7_"+IntegerToString(i), table7[i][1], table7[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t8_"+IntegerToString(i), table8[i][1], table8[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t9_"+IntegerToString(i), table9[i][1], table9[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t10_"+IntegerToString(i), table10[i][1], table10[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t6_"+IntegerToString(i), table6[i][1], table6[i][2],  x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 + "t5_"+IntegerToString(i), table5[i][1], table5[i][2],  x, y, w, h);
      x += d(w);
      w = 16;//待生成物件的宽度 如和上一个物件一样 可忽略 控制参数的宽度
      Edit(B[inx], p2 + "a"+IntegerToString(i), ostr_a[i][1], ostr_a[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "b"+IntegerToString(i), ostr_b[i][1], ostr_b[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "c"+IntegerToString(i), ostr_c[i][1], ostr_c[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "d"+IntegerToString(i), ostr_d[i][1], ostr_d[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "e"+IntegerToString(i), ostr_e[i][1], ostr_e[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "f"+IntegerToString(i), ostr_f[i][1], ostr_f[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "g"+IntegerToString(i), ostr_g[i][1], ostr_g[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "h"+IntegerToString(i), ostr_h[i][1], ostr_h[i][2],  x, y, w/9, h, false);
      x += d(w)/9;
      Edit(B[inx], p2 + "i"+IntegerToString(i), ostr_i[i][1], ostr_i[i][2],  x, y, w/9, h, false);
     }
   config_R_63();
//////////////////////////////////
   if(otxt("p_63_a13")=="")
      otxt("p_63_a13", "110");
   if(otxt("p_63_b13")=="")
      otxt("p_63_b13", "60");
   if(otxt("p_63_a14")=="")
      otxt("p_63_a14", "95");
   if(otxt("p_63_b14")=="")
      otxt("p_63_b14", "96"); 
   if(otxt("p_63_c14")=="")
      otxt("p_63_c14", "90");             
   if(otxt("p_63_g14")=="")
      otxt("p_63_g14", "16");
   if(otxt("p_63_h14")=="")
      otxt("p_63_h14", "1");
   if(otxt("p_63_i14")=="")
      otxt("p_63_i14", "0");

   if(otxt("p_63_c13")=="")
      otxt("p_63_c13", "0");
      
   if(otxt("p_63_i23")=="")
      otxt("p_63_i23", "0.2");
   if(otxt("p_63_g0")=="")
      otxt("p_63_g0", "0");
   if(otxt("p_63_g16")=="")
      otxt("p_63_g16", "5");
   if(otxt("p_63_h16")=="")
      otxt("p_63_h16", "0");
   if(otxt("p_63_h17")=="")
      otxt("p_63_h17", "10");

   if(otxt("p_63_a19")=="")
      otxt("p_63_a19", "60");
   if(otxt("p_63_a24")=="")
      otxt("p_63_a24", "0");
   if(otxt("p_63_b24")=="")
      otxt("p_63_b24", "8");
   if(otxt("p_63_c24")=="")
      otxt("p_63_c24", "1");
   if(otxt("p_63_d24")=="")
      otxt("p_63_d24", "0");

   if(otxt("p_63_g7")=="")
      otxt("p_63_g7", "30");
   if(otxt("p_63_h7")=="")
      otxt("p_63_h7", "70");

   if(otxt("p_63_c8")=="")
      otxt("p_63_c8", "0");


   if(otxt("p_63_f21")=="")
      otxt("p_63_f21", "0.0001");

   if(otxt("p_63_h20")=="")
      otxt("p_63_h20", "0.00004");
   if(otxt("p_63_i20")=="")
      otxt("p_63_i20", "0.00004");

   if(otxt("p_63_g12")=="")
      otxt("p_63_g12", "0");
   if(otxt("p_63_h12")=="")
      otxt("p_63_h12", "20");
   if(otxt("p_63_i12")=="")
      otxt("p_63_i12", "80");

   if(otxt("p_63_g13")=="")
      otxt("p_63_g13", "0");
   if(otxt("p_63_i13")=="")
      otxt("p_63_i13", "80");
   if(otxt("p_63_h13")=="")
      otxt("p_63_h13", "20");
   if(otxt("p_63_i13")=="")
      otxt("p_63_i13", "80");

   if(otxt("p_63_h8")=="")
      otxt("p_63_h8", "20");
   if(otxt("p_63_i8")=="")
      otxt("p_63_i8", "80");

   if(otxt("p_63_h9")=="")
      otxt("p_63_h9", "8");
   if(otxt("p_63_i9")=="")
      otxt("p_63_i9", "92");

   if(otxt("p_63_g8")=="")
      otxt("p_63_g8", "1");
   if(otxt("p_63_g9")=="")
      otxt("p_63_g9", "0");

   if(otxt("p_63_g10")=="")
      otxt("p_63_g10", "1");
   if(otxt("p_63_h10")=="")
      otxt("p_63_h10", "1");
   if(otxt("p_63_i10")=="")
      otxt("p_63_i10", "0");

   if(otxt("p_63_c3")=="")
      otxt("p_63_c3", "1");
   if(otxt("p_63_a0")=="")
      otxt("p_63_a0", "0");
   if(otxt("p_63_b0")=="")
      otxt("p_63_b0", "0");

   if(otxt("p_63_d3")=="")
      otxt("p_63_d3", "200");

   if(otxt("p_63_g20")=="")
      otxt("p_63_g20", "0");

   if(otxt("p_63_a1")=="")
      otxt("p_63_a1", "0");
   if(otxt("p_63_b1")=="")
      otxt("p_63_b1", "0");
   if(otxt("p_63_i2")=="")
      otxt("p_63_i2", "0.0003");


   if(otxt("p_63_a2")=="")
      otxt("p_63_a2", "7");
   if(otxt("p_63_b2")=="")
      otxt("p_63_b2", "7");
   if(otxt("p_63_c2")=="")
      otxt("p_63_c2", "20");

   if(otxt("p_63_f17")=="")
      otxt("p_63_f17", "3");

   if(otxt("p_63_g17")=="")
      otxt("p_63_g17", "10");

   if(otxt("p_63_c0")=="")
      otxt("p_63_c0", "6");
   if(otxt("p_63_d0")=="")
      otxt("p_63_d0", "18");
   if(otxt("p_63_i7")=="")
      otxt("p_63_i7", "1");

   if(otxt("p_63_e0")=="")
      otxt("p_63_e0", "10");
   if(otxt("p_63_f0")=="")
      otxt("p_63_f0", "5");
   if(otxt("p_63_e1")=="")
      otxt("p_63_e1", "10");
   if(otxt("p_63_f1")=="")
      otxt("p_63_f1", "5");
   if(otxt("p_63_e2")=="")
      otxt("p_63_e2", "14");
   if(otxt("p_63_f2")=="")
      otxt("p_63_f2", "14");

   if(otxt("p_63_d12")=="")
      otxt("p_63_d12", "4");
   if(otxt("p_63_e12")=="")
      otxt("p_63_e12", "0.07");

   if(otxt("p_63_h4")=="")
      otxt("p_63_h4", "200");
   if(otxt("p_63_i4")=="")
      otxt("p_63_i4", "1");

   if(otxt("p_63_h15")=="")
      otxt("p_63_h15", "30");
   if(otxt("p_63_i15")=="")
      otxt("p_63_i15", "30");

   if(otxt("p_63_e18")=="")
      otxt("p_63_e18", "10");

   if(otxt("p_63_c1")=="")
      otxt("p_63_c1", "2");
   if(otxt("p_63_d1")=="")
      otxt("p_63_d1","18");

   if(otxt("p_63_a8")=="")
      otxt("p_63_a8", "1");
   if(otxt("p_63_a9")=="")
      otxt("p_63_a9", "100");

   if(otxt("p_63_b8")=="")
      otxt("p_63_b8", "100");
   if(otxt("p_63_b9")=="")
      otxt("p_63_b9", "999");

   if(otxt("p_63_a4")=="")
      otxt("p_63_a4", "30");
   if(otxt("p_63_b4")=="")
      otxt("p_63_b4", "4.0");

   if(otxt("p_63_a18")=="")
      otxt("p_63_a18", "8");
   if(otxt("p_63_b18")=="")
      otxt("p_63_b18", "30");
   if(otxt("p_63_c18")=="")
      otxt("p_63_c18", "60");
   if(otxt("p_63_f10")=="")
      otxt("p_63_f10", "0");

   if(otxt("p_63_a7")=="")
      otxt("p_63_a7", "24");
   if(otxt("p_63_b23")=="")
      otxt("p_63_b23", "3");      
   if(otxt("p_63_a25")=="")
      otxt("p_63_a25", "5");
   if(otxt("p_63_a26")=="")
      otxt("p_63_a26", "3");
   if(otxt("p_63_e19")=="")
      otxt("p_63_e19", "0");

   if(otxt("p_63_a10")=="")
      otxt("p_63_a10", "8");
   if(otxt("p_63_b10")=="")
      otxt("p_63_b10", "2");

   if(otxt("p_63_a12")=="")
      otxt("p_63_a12", "21");
   if(otxt("p_63_b12")=="")
      otxt("p_63_b12", "6");

   if(otxt("p_63_g15")=="")
      otxt("p_63_g15", "0");

   if(otxt("p_63_a6")=="")
      otxt("p_63_a6", "10");
   if(otxt("p_63_b6")=="")
      otxt("p_63_b6", "2.0");
   if(otxt("p_63_e3")=="")
      otxt("p_63_e3", "5");
   if(otxt("p_63_e4")=="")
      otxt("p_63_e4", "0");

   if(otxt("p_63_d4")=="")
      otxt("p_63_d4", "0");
   if(otxt("p_63_g11")=="")
      otxt("p_63_g11", "1");

   if(otxt("p_63_h11")=="")
      otxt("p_63_h11", "1");

   if(otxt("p_63_i11")=="")
      otxt("p_63_i11", "0");

   if(otxt("p_63_a3")=="")
      otxt("p_63_a3", "200");
   if(otxt("p_63_b3")=="")
      otxt("p_63_b3", "120");

   if(otxt("p_63_e10")=="")
      otxt("p_63_e10", "1");

   if(otxt("p_63_d18")=="")
      otxt("p_63_d18", "0");

   if(otxt("p_63_a5")=="")
      otxt("p_63_a5", "10");
   if(otxt("p_63_b5")=="")
      otxt("p_63_b5", "3.0");
   if(otxt("p_63_c5")=="")
      otxt("p_63_c5", "10");
   if(otxt("p_63_d5")=="")
      otxt("p_63_d5", "20");
   if(otxt("p_63_e5")=="")
      otxt("p_63_e5", "0.0");
   if(otxt("p_63_f5")=="")
      otxt("p_63_f5", "0");

   if(otxt("p_63_a20")=="")
      otxt("p_63_a20", "0");
   if(otxt("p_63_b20")=="")
      otxt("p_63_b20", "9");
   if(otxt("p_63_c20")=="")
      otxt("p_63_c20", "26");
   if(otxt("p_63_d20")=="")
      otxt("p_63_d20", "9");
   if(otxt("p_63_e20")=="")
      otxt("p_63_e20", "0");
   if(otxt("p_63_f20")=="")
      otxt("p_63_f20", "0");
   if(otxt("p_63_a21")=="")
      otxt("p_63_a21", "0");
   if(otxt("p_63_b21")=="")
      otxt("p_63_b21", "0.0002");

   if(otxt("p_63_d13")=="")
      otxt("p_63_d13", "0");
   if(otxt("p_63_e13")=="")
      otxt("p_63_e13", "3");
   if(otxt("p_63_f13")=="")
      otxt("p_63_f13", "0.02");

   if(otxt("p_63_d14")=="")
      otxt("p_63_d14", "0");
   if(otxt("p_63_e14")=="")
      otxt("p_63_e14", "30");
   if(otxt("p_63_f14")=="")
      otxt("p_63_f14", "4.0");

   if(otxt("p_63_d8")=="")
      otxt("p_63_d8", "2");
   if(otxt("p_63_e8")=="")
      otxt("p_63_e8", "0");
   if(otxt("p_63_f8")=="")
      otxt("p_63_f8", "14");

   if(otxt("p_63_d9")=="")
      otxt("p_63_d9", "2");
   if(otxt("p_63_e9")=="")
      otxt("p_63_e9", "0");
   if(otxt("p_63_f9")=="")
      otxt("p_63_f9", "14");

   if(otxt("p_63_d23")=="")
      otxt("p_63_d23", "0");
   if(otxt("p_63_e23")=="")
      otxt("p_63_e23", "95");
   if(otxt("p_63_f23")=="")
      otxt("p_63_f23", "5");
   if(otxt("p_63_g23")=="")
      otxt("p_63_g23", "50");
   if(otxt("p_63_h23")=="")
      otxt("p_63_h23", "50");

   if(otxt("p_63_e24")=="")
      otxt("p_63_e24", "0");
   if(otxt("p_63_f24")=="")
      otxt("p_63_f24", "1");
   if(otxt("p_63_g24")=="")
      otxt("p_63_g24", "20");
   if(otxt("p_63_h24")=="")
      otxt("p_63_h24", "0");
   if(otxt("p_63_i24")=="")
      otxt("p_63_i24", "0");

   if(otxt("p_63_c6")=="")
      otxt("p_63_c6", "66");
   if(otxt("p_63_d6")=="")
      otxt("p_63_d6", "2.236");
   if(otxt("p_63_e6")=="")
      otxt("p_63_e6", "10");
   if(otxt("p_63_f6")=="")
      otxt("p_63_f6", "0");

   if(otxt("p_63_i6")=="")
      otxt("p_63_i6", "1");

   if(otxt("p_63_b7")=="")
      otxt("p_63_b7", "1");
   if(otxt("p_63_c7")=="")
      otxt("p_63_c7", "80");
   if(otxt("p_63_d7")=="")
      otxt("p_63_d7", "9");
   if(otxt("p_63_e7")=="")
      otxt("p_63_e7", "3.0");
   if(otxt("p_63_f7")=="")
      otxt("p_63_f7", "0");

   if(otxt("p_63_a11")=="")
      otxt("p_63_a11", "8");
   if(otxt("p_63_b11")=="")
      otxt("p_63_b11", "14");
   if(otxt("p_63_c11")=="")
      otxt("p_63_c11", "0");
   if(otxt("p_63_d11")=="")
      otxt("p_63_d11", "6");
   if(otxt("p_63_e11")=="")
      otxt("p_63_e11", "5");
   if(otxt("p_63_f11")=="")
      otxt("p_63_f11", "2.0");

   if(otxt("p_63_a15")=="")
      otxt("p_63_a15", "10");
   if(otxt("p_63_b15")=="")
      otxt("p_63_b15", "5");
   if(otxt("p_63_c15")=="")
      otxt("p_63_c15", "14");
   if(otxt("p_63_d15")=="")
      otxt("p_63_d15", "0");
   if(otxt("p_63_e15")=="")
      otxt("p_63_e15", "0.0");
   if(otxt("p_63_f15")=="")
      otxt("p_63_f15", "0");

   if(otxt("p_63_a16")=="")
      otxt("p_63_a16", "72");
   if(otxt("p_63_b16")=="")
      otxt("p_63_b16", "5");
   if(otxt("p_63_c16")=="")
      otxt("p_63_c16", "60");
   if(otxt("p_63_d16")=="")
      otxt("p_63_d16", "0");
   if(otxt("p_63_e16")=="")
      otxt("p_63_e16", "1");
   if(otxt("p_63_f16")=="")
      otxt("p_63_f16", "0");

   if(otxt("p_63_a17")=="")
      otxt("p_63_a17", "0");
   if(otxt("p_63_b17")=="")
      otxt("p_63_b17", "7");
   if(otxt("p_63_c17")=="")
      otxt("p_63_c17", "0.0");
   if(otxt("p_63_d17")=="")
      otxt("p_63_d17", "3");
   if(otxt("p_63_e17")=="")
      otxt("p_63_e17", "0.0");


   if(otxt("p_63_f3")=="")
      otxt("p_63_f3", "6");
   d63_Profit_bfb=otxtd("p_63_a8");
   d63_Profit=otxtd("p_63_a9");
   if(otxt("p_63_f4")=="")
      otxt("p_63_f4", "25");
   if(otxt("p_63_d2")=="")
      otxt("p_63_d2", "21");

   if(otxt("p_63_c10")=="")
      otxt("p_63_c10", "2");
   if(otxt("p_63_c12")=="")
      otxt("p_63_c12", "2.0");

   if(otxt("p_63_g3")=="")
      otxt("p_63_g3", "1");
   if(otxt("p_63_h3")=="")
      otxt("p_63_h3", "1");
   if(otxt("p_63_i3")=="")
      otxt("p_63_i3", "0");

   if(otxt("p_63_g5")=="")
      otxt("p_63_g5", "5");
   if(otxt("p_63_h5")=="")
      otxt("p_63_h5", "13");
   if(otxt("p_63_i5")=="")
      otxt("p_63_i5", "6");

   if(otxt("p_63_g6")=="")
      otxt("p_63_g6", "200");
   if(otxt("p_63_h6")=="")
      otxt("p_63_h6", "0");

   if(otxt("p_63_f19")=="")
      otxt("p_63_f19", "2");
   if(otxt("p_63_g19")=="")
      otxt("p_63_g19", "6");
   if(otxt("p_63_h19")=="")
      otxt("p_63_h19", "3");
   if(otxt("p_63_i19")=="")
      otxt("p_63_i19", "2");

   if(otxt("p_63_a23")=="")
      otxt("p_63_a23", "-1");

   if(otxt("p_63_a22")=="")
      otxt("p_63_a22", "55");
   if(otxt("p_63_b22")=="")
      otxt("p_63_b22", "11");
   if(otxt("p_63_c22")=="")
      otxt("p_63_c22", "1");
   if(otxt("p_63_d22")=="")
      otxt("p_63_d22", "100001");
   if(otxt("p_63_e22")=="")
      otxt("p_63_e22", "55");
   if(otxt("p_63_f22")=="")
      otxt("p_63_f22", "11");
   if(otxt("p_63_g22")=="")
      otxt("p_63_g22", "0");
   if(otxt("p_63_h22")=="")
      otxt("p_63_h22", "0");
   if(otxt("p_63_i22")=="")
      otxt("p_63_i22", "1.4");
////////////////////////////////////////////重绘后 循环查找按下的按钮 并改变背景色  更新同步到的60s运行一次的代码
   for(int i = 0; i < zs63; i++)
     {
      obg(p2 + "t1_"+IntegerToString(i), (mzs63_t1[i]) ? cr : c0);
      obg(p2 + "t2_"+IntegerToString(i), (mzs63_t2[i]) ? cr : c0);
      obg(p2 + "t3_"+IntegerToString(i), (mzs63_t3[i]) ? cr : c0);
      obg(p2 + "t4_"+IntegerToString(i), (mzs63_t4[i]) ? cr : c0);
      obg(p2 + "t5_"+IntegerToString(i), (mzs63_t5[i]) ? cr : c0);
      obg(p2 + "t6_"+IntegerToString(i), (mzs63_t6[i]) ? cr : c0);
      obg(p2 + "t7_"+IntegerToString(i), (mzs63_t7[i]) ? cr : c0);
      obg(p2 + "t8_"+IntegerToString(i), (mzs63_t8[i]) ? cr : c0);
      obg(p2 + "t9_"+IntegerToString(i), (mzs63_t9[i]) ? cr : c0);
      obg(p2 + "t10_"+IntegerToString(i), (mzs63_t10[i]) ? cr : c0);
      obg(p2 + "t11_"+IntegerToString(i), (mzs63_t11[i]) ? cr : c0);
     }
/////////////////////////////////////////////
   if(B63)
      B[inx]=false;
//////////
  }
////////////////////
void config_W_63()//写入配置文件
  {
   string m_FileName = "MT4PositionHelper\\config_63.txt";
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
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_a"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_b"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_c"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_d"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_e"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_f"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_g"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_h"+is(i)));
      for(int i = 0; i < zs63; i++)//
         FileWrite(fh, otxt("p_63_i"+is(i)));

      ////////////////////////
      FileClose(fh);//关闭文件
     }
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_R_63()//读取配置文件
  {
   string m_FileName = "MT4PositionHelper\\config_63.txt";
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
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_a"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_b"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_c"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_d"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_e"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_f"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_g"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_h"+is(i), FileReadString(fh));
         for(int i = 0; i < zs63; i++)//
            otxt("p_63_i"+is(i), FileReadString(fh));
        }
      FileClose(fh);//关闭文件
     }
  }
//+------------------------------------------------------------------+
/*
void OnTick61()//需要在OnTick里运行的代码 需要把函数放到主EA的OnTick里
  {

  }
//+------------------------------------------------------------------+
void OnTimer61()//需要在OnTimer里运行的代码 需要把函数放到主EA的OnTimer里
  {

  }*/
//+------------------------------------------------------------------+
