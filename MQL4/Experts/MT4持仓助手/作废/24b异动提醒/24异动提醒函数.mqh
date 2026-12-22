//
int  timeMinute  = 20; //关键点报警 间隔时间
int  timeMinute2  = PERIOD_H1 / 60; //异动警报 间隔1小时
int  timeMinute3  = PERIOD_H4 / 60; //比特币 间隔4小时
datetime  g_time_limit, g_time_limit2, g_time_limit3; //重复时间限制
//例egSendInfo("有新订单入场",true,false,false);
void egSendInfo(int int_f = 1, string myInfo = "", bool my_Alert = true, bool my_APP = false, bool my_EMail = true)
  {
   if(int_f == 1)
      g_time_limit = TimeLocal() + timeMinute * 60; //之前报警时间 间隔 30分钟*60秒
   if(int_f == 2)
      g_time_limit2 = TimeLocal() + timeMinute2 * 60; //之前报警时间 间隔 30分钟*60秒
   if(int_f == 3)
      g_time_limit3 = TimeLocal() + timeMinute3 * 60; //之前报警时间 间隔 30分钟*60秒
   Comment("\n\n ", myInfo, "\n\n下次报警时间:", g_time_limit, "\n\n间隔分钟:", timeMinute);
   if(my_Alert)
      Alert(myInfo);
   if(my_EMail)
      SendMail(myInfo, "");//邮箱标题
   if(my_APP)
      SendNotification(myInfo);
//Logging(myInfo);//写入日志文件
  }
//穿越关键点
void 穿越关键点2(int f_int = 1, string Symbol_tmp = NULL, double key_tem = 0, string tem_str = "")
  {
   string dk, txt;
   if(iHigh(Symbol_tmp, PERIOD_M1, iHighest(Symbol_tmp, PERIOD_M1, MODE_HIGH, 2, 0)) > key_tem && iLow(Symbol_tmp, PERIOD_M1, iLowest(Symbol_tmp, PERIOD_M1, MODE_LOW, 2, 0)) < key_tem) //,视为穿越
     {
      double bid = SymbolInfoDouble(Symbol_tmp, SYMBOL_BID);
      if(bid >= key_tem)
         dk = " 多";
      else
         dk = " 空";
      txt = Symbol_tmp + " 穿越" + tem_str + dk;
      egSendInfo(f_int, txt,B24[0],B24[1],B24[2]);
     }
  }
//接近关键点22
void 接近关键点2(int f_int = 1, string Symbol_tmp = NULL, double key_tem = 0, string tem_str = "")
  {
   string dk, txt;
   double Pca5 = iATR(Symbol_tmp, PERIOD_M1, 60, 1) ; //1分钟长度
   double bid = SymbolInfoDouble(Symbol_tmp, SYMBOL_BID);
   if((MathAbs(bid - key_tem) < Pca5))
     {
      if(bid >= key_tem)
         dk = " 多";
      else
         dk = " 空";
      txt = Symbol_tmp + " 接近" + tem_str + dk;
      egSendInfo(f_int, txt,B24[0],B24[1],B24[2]);
     }
  }
//+------------------------------------------------------------------+
void 关键点报警(int f_int = 1, string Symbol_tmp = NULL)
  {
   if(TimeLocal() < g_time_limit)//限定时间内不重复报警
      return;
   double key_f = 0;
   string txt_f = "";
   key_f = iHigh(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日高点";
   穿越关键点2(f_int, Symbol_tmp, key_f, txt_f);
   key_f = iLow(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日低点";
   穿越关键点2(f_int, Symbol_tmp, key_f, txt_f);
   key_f = iOpen(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日开盘价";
   穿越关键点2(f_int, Symbol_tmp, key_f, txt_f);
   key_f = iClose(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日收盘价";
   穿越关键点2(f_int, Symbol_tmp, key_f, txt_f);
   key_f = iHigh(Symbol_tmp, PERIOD_H4, 1);
   txt_f = "4小时高点";
   穿越关键点2(f_int, Symbol_tmp, key_f, txt_f);
   key_f = iLow(Symbol_tmp, PERIOD_H4, 1);
   txt_f = "4小时低点";
   穿越关键点2(f_int, Symbol_tmp, key_f, txt_f);
   double MA60H = iMA(Symbol_tmp, PERIOD_H1, 60, 0, MODE_SMA, PRICE_CLOSE, 0);//固定小时周期60均线
   double MA14D = iMA(Symbol_tmp, PERIOD_D1, 14, 0, MODE_SMA, PRICE_CLOSE, 0);//固定小时周期60均线
   double MA60D = iMA(Symbol_tmp, PERIOD_D1, 60, 0, MODE_SMA, PRICE_CLOSE, 0);//固定小时周期60均线
   txt_f = "4小时图60均线";
   接近关键点2(f_int, Symbol_tmp, MA60H, txt_f);
   txt_f = "日图14均线";
   接近关键点2(f_int, Symbol_tmp, MA14D, txt_f);
   txt_f = "日图60均线";
   接近关键点2(f_int, Symbol_tmp, MA60D, txt_f);
  }
//+------------------------------------------------------------------+
void 穿越比特币(string Symbol_tmp = NULL)
  {
   if(TimeLocal() < g_time_limit3)//限定时间内不重复报警
      return;
   double key_f = 0;
   string txt_f = "";
   key_f = iHigh(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日高点";
   穿越关键点2(3, Symbol_tmp, key_f, txt_f);
   key_f = iLow(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日低点";
   穿越关键点2(3, Symbol_tmp, key_f, txt_f);
   key_f = iOpen(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日开盘价";
   穿越关键点2(3, Symbol_tmp, key_f, txt_f);
   key_f = iClose(Symbol_tmp, PERIOD_D1, 1);
   txt_f = "前日收盘价";
   穿越关键点2(3, Symbol_tmp, key_f, txt_f);
  }
//异动警报
void 点差警报()
  {
   if(TimeLocal() < g_time_limit2)//限定时间内不重复报警
      return;
   string txt_f;
   int vspread = (int)MarketInfo("XAUUSDm", MODE_SPREAD);//Symbol()当前图表货币名，也可用Symbol_tmp//点差
   if((vspread > 200))
     {
      txt_f = "黄金点差" + (string)vspread;
      egSendInfo(2, txt_f,B24[0],B24[1],B24[2]);
     }
   vspread = (int)MarketInfo("GBPUSDm", MODE_SPREAD);//Symbol()当前图表货币名，也可用Symbol_tmp//点差
   if((vspread > 12))
     {
      txt_f = "英镑点差" + (string)vspread;
      egSendInfo(2, txt_f,B24[0],B24[1],B24[2]);
     }
  }
//+------------------------------------------------------------------+
void 放量警报(string Symbol_tmp = NULL)
  {
   if(TimeLocal() < g_time_limit2)//限定时间内不重复报警
      return;
   string txt_f;
   if(iATR(NULL, PERIOD_M1, 2, 0) > iATR(NULL, PERIOD_M1, 60, 2) * 2)
     {
      txt_f = Symbol_tmp + " 放量 " + DoubleToStr(iATR(Symbol_tmp, PERIOD_M1, 2, 0));
      egSendInfo(2, txt_f,B24[0],B24[1],B24[2]);
     }
//if((iVolume(NULL, PERIOD_M1, 0) > iVolume(Symbol_tmp, PERIOD_M1, 1) * 1) && TimeSeconds(TimeCurrent()) < 16)
//  {
//   txt_f = Symbol_tmp + "成交量放大" + TimeToStr(TimeCurrent(), TIME_MINUTES);
//   egSendInfo(2, txt_f);
//  }
  }
