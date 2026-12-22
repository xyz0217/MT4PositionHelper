//+------------------------------------------------------------------+
//|                                         MQL45LibraryFunction.mqh |
//|                                          Copyright 2023, xyz0217 |
//|                                                   xyz0217@qq.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2023, xyz0217"
#property link      "https://github.com/xyz0217/MT4PositionHelper/blob/main/MQL45LibraryFunction.mqh"
#property version   "1.00"
#property strict


#ifdef __MQL5__
#include <WinAPI\winapi.mqh>
#else
#include <WinUser32.mqh>
#import "user32.dll"
int      GetAsyncKeyState(int vKey);//获取硬件 键盘按键的 按下状态
int      GetKeyState(int nVirtKey);//获取虚拟按键的 状态
int      GetForegroundWindow();//返回 当前主窗口的 句柄
int      MessageBeep(int uType);//发出声音
int      GetSystemMetrics(int nIndex);//返回各种系统信息
int      SetCursorPos(int x, int y); //移动鼠标到坐标轴
#import
#endif
#import  "shell32.dll"
int ShellExecuteW(int hwnd, string Operation, string  File, string Parameters, string Directory, int ShowCmd);
#import      //ShellExecuteW(0,"Open","http://www.baidu.com","","",0);// 打开某网站

#import "kernel32.dll"
int      GetVersion(); //获取系统版本 返回的信息 还需要处理
#import
//下面是 主程序需要使用的 变量 和这个库文件无关 没用到相关函数 可以忽略
int keyslippage=20;//键盘下单模式滑点数
int pingcangdingdanshu=1000;//主键盘0-9按下数字 处理最近的几单
int IsNewBar_Volume_i=1;
bool Beep_tone=true;
/*
//此代码是在GPL-3.0许可下发布的。 如引用文件或 部分函数 请保留原作者信息 尽量开源代码
//This code is released under the GPL-3.0 license.
//原作者 xyz0217 小鹏 https://zhuanlan.zhihu.com/p/619251599  QQ群 221696452

查看 函数说明 使用Alt+M 或者 请直接 向下搜索 vvv 在主程序调用函数后 想看函数的具体代码 光标放函数名字上 按Alt+G
自定义函数 我会尽量使用MQL4和MQL5都可以使用的代码 这样MT4和MT5都可以引用 如果有些不能引用 可能是有变量造成的 请单提取出函数 加入主程序
MQL5部分 我一般会先空着 等以后有机会补充 如果发现 在MQL5编译时 函数返回0 就是MQL5代码部分 没有写 我会开源到 github 如果你用更好用的自定义函数
或者对MQL5代码很熟悉 欢迎一起维护 作者对MQL5不熟悉 很多代码都只能空着哈。
引入文件时 经常会遇到 Magic EA和库文件 的名称 冲突 请改EA里的 Magic 为 MAGIC 选择全部替换时 不要忘了 打钩 仅有匹配的文字 区分大小写
之前的 MQL4 老自定义函数 也在这个文件里 搜索 vvvv 不建议 直接引用 大部分无法在MQL5中 运行

MT4编写EA或面板 引用这个库文件 编写规范建议 如果注意细节 您编写的代码 就可以在MT4 MT5上通用了 首先把下面一段代码 放到 EA的 OnTick函数里 放最靠上面位置 解决通用编译问题
1.可以继续使用 Ask Bid High[],Low[],Open[],Close[]，Time[]  预定义变量使用带下划线的 如  _Symbol 而不是Symbol()
2.有些Time 相关的函数 4 5 不一样 使用时 统一使用 比如 Hour() 换成  timeCurrent.hour timeLocal.hour 就可以通用编译了
3.账户相关的函数使用 AccountInfoDouble(ACCOUNT_PROFIT) 改括号里面的值
4.简单的下单 请使用 OrderSendPlus 函数

如果您有更多的建议 请继续增加...

/*编写EA或面板  引用这个文件  在MQL4或MQL5上编译时 需要把下面 这段 注释代码里的 代码 放到 EA的 OnTick函数里 放最靠上面位置 解决通用编译问题

////////////////////////////////////////// 下面这段是 MQL45LibraryFunction.mqh 使用 不是MQL5编译 请忽略
TimeToStruct(TimeCurrent(),timeCurrent);//Time 相关的函数 4 5 不一样 使用时 统一使用 比如 Hour() 换成  timeCurrent.hour timeLocal.hour 就可以通用编译了
TimeToStruct(TimeLocal(),timeLocal);
#ifdef __MQL5__  //MQL5编译时 把这段代码 放到 OnTick函数 最上面 模拟 MT4里的Bid Ask High[]等防止MT4上的EA改写到MT5时报错
   int Kbars=100;//在MQL5模拟High[] 为节约性能 只储存了 最近100根K线的数据 如果不够请修改参数 不要修改太高
   ArrayResize(High,Kbars,Kbars);//如果需要更大的数据量 请把它放到 OnInit 里 初始化 然后加上 IsNewBar 判断 只在新生成K线时更新一次  Close[0] 0K 改成实时更新
   ArrayResize(Low,Kbars,Kbars);
   ArrayResize(Open,Kbars,Kbars);
   ArrayResize(Close,Kbars,Kbars);
   ArrayResize(Time,Kbars,Kbars);
   ArrayResize(Volume,Kbars,Kbars);
   for(int i=0; i<Kbars-1; i++)
      High[i]=iHigh(NULL,0,i);
   for(int i=0; i<Kbars-1; i++)
      Low[i]=iLow(NULL,0,i);
   for(int i=0; i<Kbars-1; i++)
      Open[i]=iOpen(NULL,0,i);
   for(int i=0; i<Kbars-1; i++)
      Close[i]=iClose(NULL,0,i);
   for(int i=0; i<Kbars-1; i++)
      Time[i]=iTime(NULL,0,i);
   for(int i=0; i<Kbars-1; i++)
      Volume[i]=iVolume(NULL,0,i);

   if(SymbolInfoTick(_Symbol,last_tick1))//在MQL5上模拟Bid Ask
     {
      last_tick_time=last_tick1.time;//最新一个Tick的 time
      Bid=last_tick1.bid;// 最新一个Tick的 Bid
      Ask=last_tick1.ask;// 最新一个Tick的 Ask
      last_tick_last=last_tick1.last;
      last_tick_volume=last_tick1.volume;
     }
#endif
///////////////////////////////////////// MQL45LibraryFunction.mqh 使用 结束

*/////////////////////////// 代码开始 vvv
MqlDateTime timeCurrent;
MqlDateTime timeLocal;
#ifdef __MQL5__          //MQL5编译的代码
MqlTick last_tick1;
datetime last_tick_time;
double Bid, Ask, last_tick_last;
ulong last_tick_volume;
double High[], Low[], Open[], Close[];
datetime Time[];
long Volume[];
#include <Trade\AccountInfo.mqh>
CAccountInfo AccountInfo;
#include <Trade\Trade.mqh>
CTrade Trade;
enum TypeOfFilling //Filling Mode
  {
   FOK,//ORDER_FILLING_FOK
   RETURN,// ORDER_FILLING_RETURN
   IOC,//ORDER_FILLING_IOC
  };
TypeOfFilling  useORDER_FILLING_RETURN=FOK; //Execution mode
#else           //MQL4编译的代码

#endif          //选择性编译结束
/////
/*  函数模板
#ifdef __MQL5__ //MQL5编译的代码
return(0);
#else           //MQL4编译的代码

#endif          //选择性编译结束
*/
////
double GetiLowest(int Timeframe, int bars1, int beginbar=0, string symbol=NULL) //获取最近多少根K线的最低点的价格 vvv
  {
   double LowSL=iLow(symbol, Timeframe, iLowest(symbol, Timeframe, MODE_LOW, bars1, beginbar));
   return LowSL;
  }
//+------------------------------------------------------------------+
double GetiHighest(int Timeframe, int bars1, int beginbar=0, string symbol=NULL) //获取最近多少根K线的最高点的价格
  {
   double HighSL=iHigh(symbol, Timeframe, iHighest(symbol, Timeframe, MODE_HIGH, bars1, beginbar));
   return HighSL;
  }
/////////////////////////////////////////////
////////////////////////////
int GetCrucialBar(int bars1=12, int ATR_ma_period=14) //获取最近12根K线 实体最长的K线是哪一根 同时K线最高减最低的距离要大于ATR的值 这个是最近的关键K线 以他为基础做判断 找不到返回1000
  {
   double a=0;
   int res=1000;
#ifdef __MQL5__ //MQL5编译的代码
   return(1000);
#else           //MQL4编译的代码
   for(int i=0; i<bars1; i++)
     {
      if(MathAbs(Open[i]-Close[i])>a)
        {
         a=MathAbs(Open[i]-Close[i]);
         if(High[i]-Low[i]>=iATR(NULL, 0, ATR_ma_period, 0))
           {
            res=i;
           }
        }
     }
//Print(res," a=",a," ATR= ",iATR(NULL,0,ATR_ma_period,0));
#endif          //选择性编译结束
   return(res);//找不到满足条件的K线 返回 1000 引用时 加上判断=1000的情况
  }
////////////////////////////
double GetLastBuyPrice(int Magic)//获取Buy订单相关的 最近一个订单的价格 vvv
  {
#ifdef __MQL5__ //MQL5编译的代码
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
     {
      ulong orderTicket=OrderGetTicket(ti);
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
         continue;
      if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
         continue;
      return(OrderGetDouble(ORDER_PRICE_OPEN));
      break;
     }
   return(0);
#else           //MQL4编译的代码
   int total=OrdersTotal()-1;
   for(int cnt = total ; cnt >=0 ; cnt--)
     {
      int a=OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES);
      if(OrderMagicNumber() == Magic && OrderSymbol()==Symbol() && (OrderType()==OP_BUYSTOP || OrderType()==OP_BUY || OrderType()==OP_BUYLIMIT))
        {
         return(OrderOpenPrice());
         break;
        }
     }
   return(0);
#endif         //选择性编译结束
  }
///////////////////////////////////////////////
double GetLastBuyLot(int Magic)//获取Buy订单相关的 最近一个订单的手数 vvv
  {
#ifdef __MQL5__ //MQL5编译的代码
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
     {
      ulong orderTicket=OrderGetTicket(ti);
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
         continue;
      if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
         continue;
      return(OrderGetDouble(ORDER_VOLUME_CURRENT));
      break;
     }
   return(0);
#else           //MQL4编译的代码
   int total=OrdersTotal()-1;
   for(int cnt = total ; cnt >=0 ; cnt--)
     {
      int a=OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES);
      if(OrderMagicNumber() == Magic && OrderSymbol()==Symbol() && (OrderType()==OP_BUYSTOP || OrderType()==OP_BUY || OrderType()==OP_BUYLIMIT))
        {
         return(OrderLots());
         break;
        }
     }
   return(0);
#endif
  }
///////////////////////////////////////////////
double GetLastSellPrice(int Magic)//获取Sell订单相关的 最近一个订单的价格 vvv
  {
#ifdef __MQL5__ //MQL5编译的代码
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
     {
      ulong orderTicket=OrderGetTicket(ti);
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
         continue;
      if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
         continue;
      return(OrderGetDouble(ORDER_PRICE_OPEN));
      break;
     }
   return(0);
#else         //MQL4编译的代码
   int total=OrdersTotal()-1;
   for(int cnt = total ; cnt >=0 ; cnt--)
     {
      int a= OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES);
      if(OrderMagicNumber() == Magic && OrderSymbol()==Symbol() && (OrderType()==OP_SELLSTOP ||OrderType()==OP_SELL || OrderType()==OP_SELLLIMIT))
        {
         return(OrderOpenPrice());
         break;
        }
     }
   return(0);
#endif
  }
/////////////////////////////////////////////////
double GetLastSellLot(int Magic)//获取Sell订单相关的 最近一个订单的 手数 vvv
  {
#ifdef __MQL5__ //MQL5编译的代码
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
     {
      ulong orderTicket=OrderGetTicket(ti);
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
         continue;
      if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
         continue;
      return(OrderGetDouble(ORDER_VOLUME_CURRENT));
      break;
     }
   return(0);
#else //MQL4编译的代码
   int total=OrdersTotal()-1;
   for(int cnt = total ; cnt >=0 ; cnt--)
     {
      int a= OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES);
      if(OrderMagicNumber() == Magic && OrderSymbol()==Symbol() && (OrderType()==OP_SELLSTOP ||OrderType()==OP_SELL || OrderType()==OP_SELLLIMIT))
        {
         return(OrderLots());
         break;
        }
     }
   return(0);
#endif
  }
/////////////////////////////////////////////////
int GetOrdersTotal(int Magic)//获取魔术号 订单的总数 vvv
  {
#ifdef __MQL5__
   int i=0;
   int cntMyPos=PositionsTotal();
   for(int ti=cntMyPos-1; ti>=0; ti--)
     {
      if(PositionGetSymbol(ti)!=_Symbol)
         continue;
      if(Magic>0 && PositionGetInteger(POSITION_MAGIC)!=Magic)
         continue;
      i++;
     }
   return(i);
#else
   int c=0;
   int total  = OrdersTotal();
   for(int cnt = 0 ; cnt < total ; cnt++)
     {
      int a=OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES);
      if(OrderMagicNumber() == Magic && OrderSymbol()==Symbol())
        {
         c++;
        }
     }
   return(c);
#endif
  }

//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
double CheckTakeProfit(int Magic=0)//计算订单或者 魔术号订单的 利润  vvv
  {
   double curProfit=0;
   double profit=0;
#ifdef __MQL5__
   int cntMyPos=PositionsTotal();
   for(int ti=cntMyPos-1; ti>=0; ti--)
     {
      if(PositionGetSymbol(ti)!=_Symbol)
         continue;
      if(Magic>0 && PositionGetInteger(POSITION_MAGIC)!=Magic)
         continue;
      profit+=PositionGetDouble(POSITION_PROFIT);
      profit+=PositionGetDouble(POSITION_SWAP);
     }
#else
   int cntMyPos=OrdersTotal();
   if(cntMyPos>0)
     {
      for(int ti=cntMyPos-1; ti>=0; ti--)
        {
         if(OrderSelect(ti, SELECT_BY_POS, MODE_TRADES)==false)
            continue;
         if(OrderType()==OP_BUY || OrderType()==OP_SELL) {}
         else
           {
            continue;
           }
         if(OrderSymbol()!=_Symbol)
            continue;
         if(Magic>0 && OrderMagicNumber()!=Magic)
            continue;
         profit+=OrderCommission();
         profit+=OrderProfit();
         profit+=OrderSwap();
        }
     }
#endif
   return profit;
  }
//+------------------------------------------------------------------+

///////////////////
enum TypeOfPos
  {
   MY_BUY,
   MY_SELL,
   MY_BUYSTOP,
   MY_BUYLIMIT,
   MY_SELLSTOP,
   MY_SELLLIMIT,
  };
// vvv 下单函数 MQL4 5 通用 mytype= MY_  volume 手数 price=0是当前价 price可以省略 之后的都可以不用填 止盈止损是相对位置 计算的是 当前货币的最小基本点Point position MQL5上用的
// 设置 止盈 止损时  sl tp 传递过来的是整数时 是相对位置  如果sl tp 不是整数 默认 是真实的价格位置
bool OrderSendPlus(TypeOfPos mytype, double volume, double price=0, double sl=0, double tp=0, int Magic=0, string comment="", color col=clrNONE, string sym="", ulong position=0)
  {
   if(!StringLen(sym))
     {
      sym=_Symbol;
     }
   int curDigits=(int) SymbolInfoInteger(sym, SYMBOL_DIGITS);
#ifdef __MQL4__
#else
   MqlTick last_tick;
   double ask=0, bid=0;
   if(price!=0)
     {
      ask=price;
      bid=price;
     }
   if(price==0)
     {
      if(SymbolInfoTick(_Symbol, last_tick))
        {
         price=last_tick.last;
         ask=last_tick.ask;
         bid=last_tick.bid;
        }
     }
   if(sl>0 && NormalizeDouble(sl,0)==sl)
     {
      if(mytype==MY_BUY || mytype==MY_BUYLIMIT || mytype==MY_BUYSTOP)
        {
         sl=NormalizeDouble(ask-sl*Point(), curDigits);
        }
      if(mytype==MY_SELL || mytype==MY_SELLLIMIT || mytype==MY_SELLSTOP)
        {
         sl=NormalizeDouble(bid+sl*Point(), curDigits);
        }
     }
   if(tp>0  && NormalizeDouble(tp,0)==tp)
     {
      if(mytype==MY_BUY || mytype==MY_BUYLIMIT || mytype==MY_BUYSTOP)
        {
         tp=NormalizeDouble(ask+tp*Point(), curDigits);
        }
      if(mytype==MY_SELL || mytype==MY_SELLLIMIT || mytype==MY_SELLSTOP)
        {
         tp=NormalizeDouble(bid-tp*Point(), curDigits);
        }
     }
#endif
////////////////////////////////
#ifdef __MQL5__
   ENUM_TRADE_REQUEST_ACTIONS action=TRADE_ACTION_DEAL;
   ENUM_ORDER_TYPE type=ORDER_TYPE_BUY;
   switch(mytype)
     {
      case MY_BUY:
         action=TRADE_ACTION_DEAL;
         type=ORDER_TYPE_BUY;
         break;
      case MY_BUYSTOP:
         action=TRADE_ACTION_PENDING;
         type=ORDER_TYPE_BUY_STOP;
         break;
      case MY_BUYLIMIT:
         action=TRADE_ACTION_PENDING;
         type=ORDER_TYPE_BUY_LIMIT;
         break;
      case MY_SELL:
         action=TRADE_ACTION_DEAL;
         type=ORDER_TYPE_SELL;
         break;
      case MY_SELLSTOP:
         action=TRADE_ACTION_PENDING;
         type=ORDER_TYPE_SELL_STOP;
         break;
      case MY_SELLLIMIT:
         action=TRADE_ACTION_PENDING;
         type=ORDER_TYPE_SELL_LIMIT;
         break;
     }
   MqlTradeRequest mrequest;
   MqlTradeResult mresult;
   ZeroMemory(mrequest);
   mrequest.action = action;
   mrequest.sl = sl;
   mrequest.tp = tp;
   mrequest.symbol = sym;
   if(position>0)
     {
      mrequest.position = position;
     }
   if(StringLen(comment))
     {
      mrequest.comment=comment;
     }
   if(action!=TRADE_ACTION_SLTP)
     {
      if(price>0)
        {
         mrequest.price = price;
        }
      if(volume>0)
        {
         mrequest.volume = volume;
        }
      mrequest.type = type;
      mrequest.magic = Magic;
      switch(useORDER_FILLING_RETURN)
        {
         case FOK:
            mrequest.type_filling = ORDER_FILLING_FOK;
            break;
         case RETURN:
            mrequest.type_filling = ORDER_FILLING_RETURN;
            break;
         case IOC:
            mrequest.type_filling = ORDER_FILLING_IOC;
            break;
        }
      mrequest.deviation=100;
     }
   if(OrderSend(mrequest, mresult))
     {
      if(mresult.retcode==10009 || mresult.retcode==10008)
        {
         return true;
        }
      else
        {
         Print("GetLastError=   ", GetLastError());
        }
     }
#else
   int type=OP_BUY;
   switch(mytype)
     {
      case MY_BUY:
         type=OP_BUY;
         break;
      case MY_BUYSTOP:
         type=OP_BUYSTOP;
         break;
      case MY_BUYLIMIT:
         type=OP_BUYLIMIT;
         break;
      case MY_SELL:
         type=OP_SELL;
         break;
      case MY_SELLSTOP:
         type=OP_SELLSTOP;
         break;
      case MY_SELLLIMIT:
         type=OP_SELLLIMIT;
         break;
     }
   if(price==0)
     {
      if(type==OP_SELL)
         price=Ask;
      else
         price=Bid;
     }
// Print(__FUNCTION__," price=",price);
   int ticket=OrderSend(sym, type, volume, price, 20, 0, 0, comment, Magic, 0, col);
   if(ticket<0)
     {
      error1();
     }
   else
     {
      PlaySound1();
      double OpenPrice=Bid;
      if(OrderSelect(ticket, SELECT_BY_TICKET)==true)
        {
         OpenPrice=OrderOpenPrice();
        }
      if(sl>0 && sl==(int)sl)//是整数
        {
         if(mytype==MY_BUY || mytype==MY_BUYLIMIT || mytype==MY_BUYSTOP)
           {
            sl=NormalizeDouble(OpenPrice-sl*Point(), curDigits);
           }
         if(mytype==MY_SELL || mytype==MY_SELLLIMIT || mytype==MY_SELLSTOP)
           {
            sl=NormalizeDouble(OpenPrice+sl*Point(), curDigits);
           }
        }

      if(tp>0  && tp==(int)tp)
        {
         if(mytype==MY_BUY || mytype==MY_BUYLIMIT || mytype==MY_BUYSTOP)
           {
            tp=NormalizeDouble(OpenPrice+tp*Point(), curDigits);
           }
         if(mytype==MY_SELL || mytype==MY_SELLLIMIT || mytype==MY_SELLSTOP)
           {
            tp=NormalizeDouble(OpenPrice-tp*Point(), curDigits);
           }
        }
      if(sl>0 || tp>0)
        {
         if(!OrderModify(ticket, OrderOpenPrice(), sl, tp, 0))
            error1();
        }
      //////
      return true;
     }
#endif
   return false;
  }
////////////////////////////////
bool IsNewBar_Volume(int tf=0, int i=2) //当前周期 新的K线是否已经开始 true是开始了 只在K线开始时返回一次 vvv 无法复盘中使用 但可以确保代码执行 新生成K线时 有些数据还没有刷新出来 可能会出现各种问题
  {
   if(iVolume(NULL, tf, 0)==i)//引用时 如果程序 不需要运行在复盘模式 建议使用 IsNewBar_Volume i值可以增加 来延缓新K线生成后执行的时间 如果需要在复盘时测试 请使用 IsNewBar
     {
      return true;
     }
   return false;
  }
///////////////////////
bool IsNewBar(int tf=0) //当前周期 新的K线是否已经开始 true是开始了 只在K线开始时返回一次  vvv 注意此函数 只允许在OnTick模块运行  不能在定时器 ==1的值不能改 才可以用于复盘模式
  {
   long a[];
   if(CopyTickVolume(NULL, tf, 0, 1, a)>0)
     {
      if(a[0]==IsNewBar_Volume_i)
         return true;
     }
   return false;
   /*
   //此函数 如果 引用后 需要马上判断 Close[1] 的值 可能有时会 由于数据没刷新出来 而给你错误的值 正常引用时 在OnInit() 加入下面的代码 确保不在测试模式时 函数不会出错
    if(MQLInfoInteger(MQL_TESTER)==0)
     {
     IsNewBar_Volume_i=2;
     }
     */
  }
///////////////////////////////

///////////////////////////////
void CloseAllPos(int Magic=0, int tpye=2) //一键平仓 如果是锁仓订单时 有对冲平仓功能 会节约手续费 MQL4 MQL5都可以引用  vvv
// tpye 订单类型  默认2 不区分 0是Buy 1是Sell
  {
   if(tpye==2)
     {
      int magic=Magic;
      CloseByPos(magic);
     }
#ifdef __MQL5__
   int cntMyPos=PositionsTotal();
   for(int ti=cntMyPos-1; ti>=0; ti--)
     {
      if(PositionGetSymbol(ti)!=_Symbol)
         continue;
      if(Magic>0 && PositionGetInteger(POSITION_MAGIC)!=Magic)
         continue;
      if(tpye==0 && PositionGetInteger(POSITION_TYPE)!=POSITION_TYPE_BUY)
         continue;
      if(tpye==1 && PositionGetInteger(POSITION_TYPE)!=POSITION_TYPE_SELL)
         continue;
      Trade.PositionClose(PositionGetInteger(POSITION_TICKET));
     }
   /*
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
   {
    ulong orderTicket=OrderGetTicket(ti);
    if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
       continue;
    if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
       continue;

    Trade.OrderDelete(orderTicket);
   }*/
#else
   int cntMyPos=OrdersTotal();
   if(cntMyPos>0)
     {
      for(int ti=cntMyPos-1; ti>=0; ti--)
        {
         if(OrderSelect(ti, SELECT_BY_POS, MODE_TRADES)==false)
            continue;
         if(OrderSymbol()!=_Symbol)
            continue;
         if(Magic>0 && OrderMagicNumber()!=Magic)
            continue;
         if(tpye==0 && OrderType()!=OP_BUY)
            continue;
         if(tpye==1 && OrderType()!=OP_SELL)
            continue;
         if(OrderType()==OP_BUY)
           {
            if(!OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 10))
              {
               error1();
              }
           }
         if(OrderType()==OP_SELL)
           {
            if(!OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 10))
              {
               error1();
              }
           }
        }
      PlaySound("ok.wav");
     }
#endif
  }
///////////////////////////////// https://www.mql5.com/zh/articles/5596
void CloseAllPos_Order(int Magic=0)//一键平仓包含挂单 如果是锁仓订单时 有对冲平仓功能 会节约手续费 MQL4 MQL5都可以引用  vvv 不全平 建议使用 CloseAllPos
  {
   int magic=Magic;
   CloseByPos(magic);
#ifdef __MQL5__
   int cntMyPos=PositionsTotal();
   for(int ti=cntMyPos-1; ti>=0; ti--)
     {
      if(PositionGetSymbol(ti)!=_Symbol)
         continue;
      if(Magic>0 && PositionGetInteger(POSITION_MAGIC)!=Magic)
         continue;
      Trade.PositionClose(PositionGetInteger(POSITION_TICKET));
     }
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
     {
      ulong orderTicket=OrderGetTicket(ti);
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
         continue;
      if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
         continue;
      Trade.OrderDelete(orderTicket);
     }
#else
   int cntMyPos=OrdersTotal();
   if(cntMyPos>0)
     {
      for(int ti=cntMyPos-1; ti>=0; ti--)
        {
         if(OrderSelect(ti, SELECT_BY_POS, MODE_TRADES)==false)
            continue;
         if(OrderSymbol()!=_Symbol)
            continue;
         if(Magic>0 && OrderMagicNumber()!=Magic)
            continue;
         if(OrderType()==0 || OrderType()==1)
           {
            if(!OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), 10, CLR_NONE))
              {
               error1();
              }
           }
         else
           {
            if(!OrderDelete(OrderTicket()))
              {
               error1();
              }
           }
        }
      PlaySound("ok.wav");
     }
#endif
  }

//+------------------------------------------------------------------+
void CloseAllPendingOrder(int Magic=0)//一键平挂单  MQL4 MQL5都可以引用  vvv
  {
#ifdef __MQL5__
   int cntMyPosO=OrdersTotal();
   for(int ti=cntMyPosO-1; ti>=0; ti--)
     {
      ulong orderTicket=OrderGetTicket(ti);
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol)
         continue;
      if(Magic>0 && OrderGetInteger(ORDER_MAGIC)!=Magic)
         continue;
      Trade.OrderDelete(orderTicket);
     }
#else
   int cntMyPos=OrdersTotal();
   if(cntMyPos>0)
     {
      for(int ti=cntMyPos-1; ti>=0; ti--)
        {
         if(OrderSelect(ti, SELECT_BY_POS, MODE_TRADES)==false)
            continue;
         if(OrderSymbol()!=_Symbol)
            continue;
         if(Magic>0 && OrderMagicNumber()!=Magic)
            continue;
         if(OrderType()==0 || OrderType()==1)
            continue;
         if(!OrderDelete(OrderTicket()))
           {
            error1();
           }
        }
      PlaySound("ok.wav");
     }
#endif
  }

//+------------------------------------------------------------------+
void CloseByPos(int Magic=0)//一键平 对冲单 只留下 单一方向的订单 会节约手续费 vvv
  {
   bool repeatOpen=false;
#ifdef __MQL5__
   int cntMyPos=PositionsTotal();
   for(int ti=cntMyPos-1; ti>=0; ti--)
     {
      if(PositionGetSymbol(ti)!=_Symbol)
         continue;
      if(Magic>0 && PositionGetInteger(POSITION_MAGIC)!=Magic)
         continue;
      if(PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
        {
         long closefirst=PositionGetInteger(POSITION_TICKET);
         double closeLots=PositionGetDouble(POSITION_VOLUME);
         for(int ti2=cntMyPos-1; ti2>=0; ti2--)
           {
            if(PositionGetSymbol(ti2)!=_Symbol)
               continue;
            if(Magic>0 && PositionGetInteger(POSITION_MAGIC)!=Magic)
               continue;
            if(PositionGetInteger(POSITION_TYPE)!=POSITION_TYPE_SELL)
               continue;
            if(PositionGetDouble(POSITION_VOLUME)!=closeLots)
               continue;
            MqlTradeRequest request;
            MqlTradeResult  result;
            ZeroMemory(request);
            ZeroMemory(result);
            request.action=TRADE_ACTION_CLOSE_BY;
            request.position=closefirst;
            request.position_by=PositionGetInteger(POSITION_TICKET);
            if(Magic>0)
               request.magic=Magic;
            if(OrderSend(request, result))
              {
               repeatOpen=true;
               break;
              }
           }
         if(repeatOpen)
           {
            break;
           }
        }
     }
#else
   int cntMyPos=OrdersTotal();
   if(cntMyPos>0)
     {
      for(int ti=cntMyPos-1; ti>=0; ti--)
        {
         if(OrderSelect(ti, SELECT_BY_POS, MODE_TRADES)==false)
            continue;
         if(OrderSymbol()!=_Symbol)
            continue;
         if(Magic>0 && OrderMagicNumber()!=Magic)
            continue;
         if(OrderType()==OP_BUY)
           {
            int closefirst=OrderTicket();
            double closeLots=OrderLots();
            for(int ti2=cntMyPos-1; ti2>=0; ti2--)
              {
               if(OrderSelect(ti2, SELECT_BY_POS, MODE_TRADES)==false)
                  continue;
               if(OrderSymbol()!=_Symbol)
                  continue;
               if(Magic>0 && OrderMagicNumber()!=Magic)
                  continue;
               if(OrderType()!=OP_SELL)
                  continue;
               if(OrderLots()<closeLots)
                  continue;
               if(OrderCloseBy(closefirst, OrderTicket()))
                 {
                  repeatOpen=true;
                  break;
                 }
              }
            if(repeatOpen)
              {
               break;
              }
           }
        }
      // PlaySound("ok.wav");
     }
#endif
// if we closed a position by an opposite one,
// launch the closeByPos function again
   if(repeatOpen)
     {
      CloseByPos();
     }
  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string error1()//获取最后一次错误信息 输出中文错误信息 vvv
  {
   int myErrorNum = GetLastError();
   if(myErrorNum <= 0)
     {
      return("");
     }
   string myLastErrorStr;
   switch(myErrorNum)
     {
      case 0 :
         myLastErrorStr = "交易报错:0 没有错误返回";
         break;
      case 1 :
         myLastErrorStr = "交易报错:1 没有返回错误，可能是反复同价修改";
         break;
      case 2 :
         myLastErrorStr = "交易报错:2 一般错误";
         break;
      case 3 :
         myLastErrorStr = "交易报错:3 交易参数出错";
         break;
      case 4 :
         myLastErrorStr = "交易报错:4 交易服务器繁忙";
         break;
      case 5 :
         myLastErrorStr = "交易报错:5 客户终端软件版本太旧";
         break;
      case 6 :
         myLastErrorStr = "交易报错:6 没有连接交易服务器";
         break;
      case 7 :
         myLastErrorStr = "交易报错:7 操作权限不够";
         break;
      case 8 :
         myLastErrorStr = "交易报错:8 交易请求过于频繁";
         break;
      case 9 :
         myLastErrorStr = "交易报错:9 交易操作故障";
         break;
      case 64 :
         myLastErrorStr = "交易报错:64 账户被禁用";
         break;
      case 65 :
         myLastErrorStr = "交易报错:65 无效账户";
         break;
      case 128 :
         myLastErrorStr = "交易报错:128 交易超时";
         break;
      case 129 :
         myLastErrorStr = "交易报错:129 无效报价";
         break;
      case 130 :
         myLastErrorStr = "交易报错:130 止盈止损错误,距离当前价格太近.";
         break;
      case 131 :
         myLastErrorStr = "交易报错:131 交易量错误";
         break;
      case 132 :
         myLastErrorStr = "交易报错:132 休市";
         break;
      case 133 :
         myLastErrorStr = "交易报错:133 禁止交易,可能是临时休市";
         break;
      case 134 :
         myLastErrorStr = "交易报错:134 资金不足";
         break;
      case 135 :
         myLastErrorStr = "交易报错:135 报价发生改变";
         break;
      case 136 :
         myLastErrorStr = "交易报错:136 建仓价过期 或 有数据发布 保证金不足 exness外汇平台";
         break;
      case 137 :
         myLastErrorStr = "交易报错:137 经纪商很忙";
         break;
      case 138 :
         myLastErrorStr = "交易报错:138 报价使用错误，检查 Ask、Bid";
         break;
      case 139 :
         myLastErrorStr = "交易报错:139 定单被锁定";
         break;
      case 140 :
         myLastErrorStr = "交易报错:140 只允许做买入类型操作";
         break;
      case 141 :
         myLastErrorStr = "交易报错:141 请求过多";
         break;
      case 145 :
         myLastErrorStr = "交易报错:145 过于接近报价，禁止修改";
         break;
      case 146 :
         myLastErrorStr = "交易报错:146 交易繁忙";
         break;
      case 147 :
         myLastErrorStr = "交易报错:147 交易期限被经纪商取消";
         break;
      case 148 :
         myLastErrorStr = "交易报错:148 持仓单数量超过经纪商的规定";
         break;
      case 149 :
         myLastErrorStr = "交易报错:149 禁止对冲";
         break;
      case 150 :
         myLastErrorStr = "交易报错:150 FIFO 禁则";
         break;
      case 4000:
         myLastErrorStr = "运行报错:4000 没有错误返回";
         break;
      case 4001:
         myLastErrorStr = "运行报错:4001 函数指针错误";
         break;
      case 4002:
         myLastErrorStr = "运行报错:4002 数组越界";
         break;
      case 4003:
         myLastErrorStr = "运行报错:4003 调用栈导致内存不足";
         break;
      case 4004:
         myLastErrorStr = "运行报错:4004 递归栈溢出";
         break;
      case 4005:
         myLastErrorStr = "运行报错:4005 堆栈参数导致内存不足";
         break;
      case 4006:
         myLastErrorStr = "运行报错:4006 字符串参数导致内存不足";
         break;
      case 4007:
         myLastErrorStr = "运行报错:4007 临时字符串导致内存不足";
         break;
      case 4008:
         myLastErrorStr = "运行报错:4008 字符串变量缺少初始化赋值";
         break;
      case 4009:
         myLastErrorStr = "运行报错:4009 字符串数组缺少初始化赋值";
         break;
      case 4010:
         myLastErrorStr = "运行报错:4010 字符串数组空间不够";
         break;
      case 4011:
         myLastErrorStr = "运行报错:4011 字符串太长";
         break;
      case 4012:
         myLastErrorStr = "运行报错:4012 因除数为零导致的错误";
         break;
      case 4013:
         myLastErrorStr = "运行报错:4013 除数为零";
         break;
      case 4014:
         myLastErrorStr = "运行报错:4014 错误的命令";
         break;
      case 4015:
         myLastErrorStr = "运行报错:4015 错误的跳转";
         break;
      case 4016:
         myLastErrorStr = "运行报错:4016 数组没有初始化";
         break;
      case 4017:
         myLastErrorStr = "运行报错:4017 禁止调用 DLL ";
         break;
      case 4018:
         myLastErrorStr = "运行报错:4018 库文件无法调用";
         break;
      case 4019:
         myLastErrorStr = "运行报错:4019 函数无法调用";
         break;
      case 4020:
         myLastErrorStr = "运行报错:4020 禁止调用智 EA 函数";
         break;
      case 4021:
         myLastErrorStr = "运行报错:4021 函数中临时字符串返回导致内存不够";
         break;
      case 4022:
         myLastErrorStr = "运行报错:4022 系统繁忙";
         break;
      case 4023:
         myLastErrorStr = "运行报错:4023 DLL 函数调用错误";
         break;
      case 4024:
         myLastErrorStr = "运行报错:4024 内部错误";
         break;
      case 4025:
         myLastErrorStr = "运行报错:4025 内存不够";
         break;
      case 4026:
         myLastErrorStr = "运行报错:4026 指针错误";
         break;
      case 4027:
         myLastErrorStr = "运行报错:4027 过多的格式定义";
         break;
      case 4028:
         myLastErrorStr = "运行报错:4028 参数计数器越界";
         break;
      case 4029:
         myLastErrorStr = "运行报错:4029 数组错误";
         break;
      case 4030:
         myLastErrorStr = "运行报错:4030 图表没有响应";
         break;
      case 4050:
         myLastErrorStr = "运行报错:4050 参数无效";
         break;
      case 4051:
         myLastErrorStr = "运行报错:4051 错误订单序列号,由于订单总数已变化";
         break;
      case 4052:
         myLastErrorStr = "运行报错:4052 字符串函数内部错误";
         break;
      case 4053:
         myLastErrorStr = "运行报错:4053 数组错误";
         break;
      case 4054:
         myLastErrorStr = "运行报错:4054 数组使用不正确";
         break;
      case 4055:
         myLastErrorStr = "运行报错:4055 自定义指标错误";
         break;
      case 4056:
         myLastErrorStr = "运行报错:4056 数组不兼容";
         break;
      case 4057:
         myLastErrorStr = "运行报错:4057 全局变量处理错误";
         break;
      case 4058:
         myLastErrorStr = "运行报错:4058 没有发现全局变量";
         break;
      case 4059:
         myLastErrorStr = "运行报错:4059 复盘模式中函数被禁用";
         break;
      case 4060:
         myLastErrorStr = "运行报错:4060 函数未确认";
         break;
      case 4061:
         myLastErrorStr = "运行报错:4061 发送邮件错误";
         break;
      case 4062:
         myLastErrorStr = "运行报错:4062 String 参数错误";
         break;
      case 4063:
         myLastErrorStr = "运行报错:4063 Integer 参数错误";
         break;
      case 4064:
         myLastErrorStr = "运行报错:4064 Double 参数错误";
         break;
      case 4065:
         myLastErrorStr = "运行报错:4065 数组参数错误";
         break;
      case 4066:
         myLastErrorStr = "运行报错:4066 历史数据有错误";
         break;
      case 4067:
         myLastErrorStr = "运行报错:4067 交易内部错误";
         break;
      case 4068:
         myLastErrorStr = "运行报错:4068 没有发现资源文件";
         break;
      case 4069:
         myLastErrorStr = "运行报错:4069 不支持资源文件";
         break;
      case 4070:
         myLastErrorStr = "运行报错:4070 重复的资源文件";
         break;
      case 4071:
         myLastErrorStr = "运行报错:4071 自定义指标没有初始化";
         break;
      case 4099:
         myLastErrorStr = "运行报错:4099 文件末尾";
         break;
      case 4100:
         myLastErrorStr = "运行报错:4100 文件错误";
         break;
      case 4101:
         myLastErrorStr = "运行报错:4101 文件名称错误";
         break;
      case 4102:
         myLastErrorStr = "运行报错:4102 打开文件过多";
         break;
      case 4103:
         myLastErrorStr = "运行报错:4103 不能打开文件";
         break;
      case 4104:
         myLastErrorStr = "运行报错:4104 不兼容的文件";
         break;
      case 4105:
         myLastErrorStr = "运行报错:4105 没有选择定单";
         break;
      case 4106:
         myLastErrorStr = "运行报错:4106 未知的商品名称";
         break;
      case 4107:
         myLastErrorStr = "运行报错:4107 价格无效";
         break;
      case 4108:
         myLastErrorStr = "运行报错:4108 无效订单号";
         break;
      case 4109:
         myLastErrorStr = "运行报错:4109 禁止交易，请尝试修改 EA 属性";
         break;
      case 4110:
         myLastErrorStr = "运行报错:4110 禁止买入类型交易，请尝试修改 EA属性";
         break;
      case 4111:
         myLastErrorStr = "运行报错:4111 禁止卖出类型交易，请尝试修改 EA属性";
         break;
      case 4200:
         myLastErrorStr = "运行报错:4200 对象已经存在";
         break;
      case 4201:
         myLastErrorStr = "运行报错:4201 未知的对象属性";
         break;
      case 4202:
         myLastErrorStr = "运行报错:4202 对象不存在";
         break;
      case 4203:
         myLastErrorStr = "运行报错:4203 未知的对象类型";
         break;
      case 4204:
         myLastErrorStr = "运行报错:4204 对象没有命名";
         break;
      case 4205:
         myLastErrorStr = "运行报错:4205 对象坐标错误";
         break;
      case 4206:
         myLastErrorStr = "运行报错:4206 没有指定副图窗口";
         break;
      case 4207:
         myLastErrorStr = "运行报错:4207 图形对象错误";
         break;
      case 4210:
         myLastErrorStr = "运行报错:4210 未知的图表属性";
         break;
      case 4211:
         myLastErrorStr = "运行报错:4211 没有发现主图";
         break;
      case 4212:
         myLastErrorStr = "运行报错:4212 没有发现副图";
         break;
      case 4213:
         myLastErrorStr = "运行报错:4210 图表中没有发现指标";
         break;
      case 4220:
         myLastErrorStr = "运行报错:4220 商品选择错误";
         break;
      case 4250:
         myLastErrorStr = "运行报错:4250 消息传递错误";
         break;
      case 4251:
         myLastErrorStr = "运行报错:4251 消息参数错误";
         break;
      case 4252:
         myLastErrorStr = "运行报错:4252 消息被禁用";
         break;
      case 4253:
         myLastErrorStr = "运行报错:4253 消息发送过于频繁";
         break;
      case 5001:
         myLastErrorStr = "运行报错:5001 文件打开过多";
         break;
      case 5002:
         myLastErrorStr = "运行报错:5002 错误的文件名";
         break;
      case 5003:
         myLastErrorStr = "运行报错:5003 文件名过长";
         break;
      case 5004:
         myLastErrorStr = "运行报错:5004 无法打开文件";
         break;
      case 5005:
         myLastErrorStr = "运行报错:5005 文本文件缓冲区分配错误";
         break;
      case 5006:
         myLastErrorStr = "运行报错:5006 文无法删除文件";
         break;
      case 5007:
         myLastErrorStr = "运行报错:5007 文件句柄无效";
         break;
      case 5008:
         myLastErrorStr = "运行报错:5008 文件句柄错误";
         break;
      case 5009:
         myLastErrorStr = "运行报错:5009 文件必须设置为 FILE_WRITE";
         break;
      case 5010:
         myLastErrorStr = "运行报错:5010 文件必须设置为 FILE_READ";
         break;
      case 5011:
         myLastErrorStr = "运行报错:5011 文件必须设置为 FILE_BIN";
         break;
      case 5012:
         myLastErrorStr = "运行报错:5012 文件必须设置为 FILE_TXT";
         break;
      case 5013:
         myLastErrorStr = "运行报错:5013 文件必须设置为 FILE_TXT 或FILE_CSV";
         break;
      case 5014:
         myLastErrorStr = "运行报错:5014 文件必须设置为 FILE_CSV";
         break;
      case 5015:
         myLastErrorStr = "运行报错:5015 读文件错误";
         break;
      case 5016:
         myLastErrorStr = "运行报错:5016 写文件错误";
         break;
      case 5017:
         myLastErrorStr = "运行报错:5017 二进制文件必须指定字符串大小";
         break;
      case 5018:
         myLastErrorStr = "运行报错:5018 文件不兼容";
         break;
      case 5019:
         myLastErrorStr = "运行报错:5019 目录名非文件名";
         break;
      case 5020:
         myLastErrorStr = "运行报错:5020 文件不存在";
         break;
      case 5021:
         myLastErrorStr = "运行报错:5021 文件不能被重复写入";
         break;
      case 5022:
         myLastErrorStr = "运行报错:5022 错误的目录名";
         break;
      case 5023:
         myLastErrorStr = "运行报错:5023 目录名不存在";
         break;
      case 5024:
         myLastErrorStr = "运行报错:5024 指定文件而不是目录";
         break;
      case 5025:
         myLastErrorStr = "运行报错:5025 不能删除目录";
         break;
      case 5026:
         myLastErrorStr = "运行报错:5026 不能清空目录";
         break;
      case 5027:
         myLastErrorStr = "运行报错:5027 改变数组大小错误";
         break;
      case 5028:
         myLastErrorStr = "运行报错:5028 改变字符串大小错误";
         break;
      case 5029:
         myLastErrorStr = "运行报错:5029 结构体包含字符串或者动态数组";
         break;
      default://如果没有找到
         myLastErrorStr = IntegerToString(GetLastError()) + " 这个错误没有找到中文解释,请查阅帮助文档并补齐" ; //
         break;
     }
   Print(myLastErrorStr);
   PlaySound("stops");
   return(myLastErrorStr);
  }
//////////////////////////////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////////////////////////////
void PlaySound1()// 下单 提示音 默认开启 vvv
  {
   if(menu3[22] && otxti("onC_a22")==0)
      return;
   PlaySound("ok.wav");
   if(!Beep_tone)
      return;
   if(MQLInfoInteger(MQL_TESTER)==1 && MQLInfoInteger(MQL_VISUAL_MODE)==1)
     {
      MessageBeep(MB_OK);
     }
  }

//+------------------------------------------------------------------+
///////////////////////////////////////////////////// OldLibraryFunction 以下是之前的 老自定义函数 可能无法在MQL5上运行
#ifdef __MQL4__ //OldLibraryFunction 开始 vvv
////////////////////////////////////////////
void Guadanbuylimit(double lots, double price, int geshu, int jianju, double sl, double tp, int juxianjia, int Magic=0) //挂BuyLimit单
  {
   double guadansl=0.0, guadantp=0.0;
   double sl1=sl, tp1=tp;
   if(Ask-juxianjia*Point<price)
      price=Ask-juxianjia*Point;
   for(int i=geshu; i>0; i--)
     {
      if(sl==MathRound(sl))
        {
         if(sl==0.0)
           {
            guadansl=0;
           }
         else
           {
            guadansl=price-sl*Point;
           }
        }
      else
        {
         guadansl=sl1;
        }
      if(tp==MathRound(tp))
        {
         if(tp==0.0)
           {
            guadantp=0;
           }
         else
           {
            guadantp=price+tp*Point;
           }
        }
      else
        {
         guadantp=tp1;
        }
      // if(sl!=0) guadansl=price-sl*Point;
      // if(tp!=0) guadantp=price+tp*Point;
      int ticket=OrderSend(Symbol(), OP_BUYLIMIT, lots, price, keyslippage, guadansl, guadantp, NULL, Magic, 0, CLR_NONE);
      if(ticket>0)
        {
         price-=jianju*Point;
         sl1-=jianju*Point;
         tp1-=jianju*Point;
        }
      else
         PlaySound("timeout.wav");
     }
   PlaySound1();
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void Guadanselllimit(double lots, double price, int geshu, int jianju, double sl, double tp, int juxianjia, int Magic=0) //委卖单
  {
   double guadansl=0, guadantp=0;
   double sl1=sl, tp1=tp;
   if(Bid+juxianjia*Point>price)
      price=Bid+juxianjia*Point;
   for(int i=geshu; i>0; i--)
     {
      if(sl==MathRound(sl))
        {
         if(sl==0.0)
           {
            guadansl=0;
           }
         else
           {
            guadansl=price+sl*Point;
           }
        }
      else
        {
         guadansl=sl1;
        }
      if(tp==MathRound(tp))
        {
         if(tp==0.0)
           {
            guadantp=0;
           }
         else
           {
            guadantp=price-tp*Point;
           }
        }
      else
        {
         guadantp=tp1;
        }
      //if(sl!=0) guadansl=price+sl*Point;
      //if(tp!=0) guadantp=price-tp*Point;
      int ticket=OrderSend(Symbol(), OP_SELLLIMIT, lots, price, keyslippage, guadansl, guadantp, NULL, Magic, 0, CLR_NONE);
      if(ticket>0)
        {
         price+=jianju*Point;
         sl1+=jianju*Point;
         tp1+=jianju*Point;
        }
      else
        {
         PlaySound("timeout.wav");
        }
     }
   PlaySound1();
  }

//+------------------------------------------------------------------+
void Guadanbuystop(double lots, double price, int geshu, int jianju, double sl, double tp, int juxianjia, int Magic=0) //突破追买单
  {
   double guadansl=0, guadantp=0;
   if(Ask+juxianjia*Point>price)
      price=Ask+juxianjia*Point;
   for(int i=geshu; i>0; i--)
     {
      if(sl!=0)
         guadansl=price-sl*Point;
      if(tp!=0)
         guadantp=price+tp*Point;
      int ticket=OrderSend(Symbol(), OP_BUYSTOP, lots, price, keyslippage, guadansl, guadantp, NULL, Magic, 0, CLR_NONE);
      if(ticket>0)
        {
         price+=jianju*Point;
        }
      else
         PlaySound("timeout.wav");
     }
   PlaySound1();
  }
//+------------------------------------------------------------------+
void Guadansellstop(double lots, double price, int geshu, int jianju, double sl, double tp, int juxianjia, int Magic=0) //突破追卖单
  {
   double guadansl=0, guadantp=0;
   if(Bid-juxianjia*Point<price)
      price=Bid-juxianjia*Point;
   for(int i=geshu; i>0; i--)
     {
      if(sl!=0)
         guadansl=price+sl*Point;
      if(tp!=0)
         guadantp=price-tp*Point;
      int ticket=OrderSend(Symbol(), OP_SELLSTOP, lots, price, keyslippage, guadansl, guadantp, NULL, Magic, 0, CLR_NONE);
      if(ticket>0)
        {
         price-=jianju*Point;
        }
      else
         PlaySound("timeout.wav");
     }
   PlaySound1();
  }
//+------------------------------------------------------------------+
////////////////////////////////////////////
void PiliangSL(bool buytrue, double price, int jianju, int pianyiliang, int juxianjia, int dingdangeshu) //buytrue 如果是buy单就是true sell单就是false //pianyiliang 正数是正向偏移 负数是反向偏移 vvv
  {
   int jishu=0;
   bool om;
   double bid=0, ask=0;
//if(juxianjiadingshi03==false)
//  {
   if(buytrue && price+juxianjia*Point>Ask)
      price=Ask-juxianjia*Point;
   if(buytrue==false && price-juxianjia*Point<Bid)
      price=Bid+juxianjia*Point;
//   }
   ask=price-pianyiliang*Point;
   bid=price+pianyiliang*Point;
   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      if(jishu>=dingdangeshu)
         break;
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol() && OrderType()==OP_BUY && buytrue)
           {
            om=OrderModify(OrderTicket(), OrderOpenPrice(), ask, OrderTakeProfit(), 0);
            ask-=jianju*Point;
            jishu+=1;
           }
      if(OrderSymbol()==Symbol() && OrderType()==OP_SELL && buytrue==false)
        {
         om=OrderModify(OrderTicket(), OrderOpenPrice(), bid, OrderTakeProfit(), 0);
         bid+=jianju*Point;
         jishu+=1;
        }
     }
   if(om)
      PlaySound1();
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void PiliangTP(bool buytrue, double price, int jianju, int pianyiliang, int juxianjia, int dingdangeshu) //buytrue 如果是buy单就是true sell单就是false
  {
   int jishu=0;
   bool om;
   double bid=0, ask=0;
//if(juxianjiadingshi03==false)
//  {
   if(buytrue && price-juxianjia*Point<Bid)
      price=Bid+juxianjia*Point;
   if(buytrue==false && price+juxianjia*Point>Ask)
      price=Ask-juxianjia*Point;
//   }
   ask=price-pianyiliang*Point;
   bid=price+pianyiliang*Point;
   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      if(jishu>=dingdangeshu)
         break;
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol() && OrderType()==OP_BUY && buytrue)
           {
            om=OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), ask, 0);
            ask+=jianju*Point;
            jishu+=1;
           }
      if(OrderSymbol()==Symbol() && OrderType()==OP_SELL && buytrue==false)
        {
         om=OrderModify(OrderTicket(), OrderOpenPrice(), OrderStopLoss(), bid, 0);
         bid-=jianju*Point;
         jishu+=1;
        }
     }
   if(om)
      PlaySound1();
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void yijianpingbuydan()// 一键平Buy单
  {
   CloseAllPos(0, 0);
  }
//---
void yijianpingselldan()//一键平Sell单
  {
   CloseAllPos(0, 1);
  }
//////////////////////////////////
void yijianpingcangMagic(int Magic)//一键平仓 带魔术号
  {
   int tick[200]= {-1};
   int pingFlag=0, slipPage=5;
   int j=0, i;
   for(i=0; i<OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
        {
         j++;
         tick[j]=OrderTicket();
         // Print("全部平仓：",tick[j]);
        }
      else
        {
         Print("订单选择失败：", GetLastError());
        }
     }
   if(j!=0) //如果有持仓
     {
      for(i=1; i<=j; i++)
        {
         int ticket=tick[i];
         if(OrderSelect(ticket, SELECT_BY_TICKET)==true)
           {
            int cmd=OrderType();
            if(OrderSymbol()==Symbol() && cmd==OP_BUY && OrderMagicNumber()==Magic) //判定订单是否是当前图表商品和订单类型，如果需要所有订单平仓，请去掉  OrderSymbol() == Symbol() && ，下面类同。
              {
               if(OrderClose(ticket, OrderLots(), MarketInfo(OrderSymbol(), MODE_BID), slipPage)==false)
                 {pingFlag=1; Print("多头平仓失败:", GetLastError(), " 订单号：", ticket);}
              }
            if(OrderSymbol()==Symbol() && cmd==OP_SELL && OrderMagicNumber()==Magic)
              {
               if(OrderClose(ticket, OrderLots(), MarketInfo(OrderSymbol(), MODE_ASK), slipPage)==false)
                 {pingFlag=1; Print("空头平仓失败：", GetLastError(), " 订单号：", ticket);}
              }
            /*
                        if(OrderSymbol()==Symbol() && cmd==OP_BUYLIMIT)
                          {
                           if(OrderDelete(OrderTicket(),CLR_NONE)==false)
                             {pingFlag=1;Print("多头Limit挂单撤销失败：",GetLastError()," 订单号：",ticket);}
                          }
                        else if(OrderSymbol()==Symbol() && cmd==OP_SELLLIMIT)
                          {
                           if(OrderDelete(OrderTicket(),CLR_NONE)==false)
                             {pingFlag=1;Print("空头Limit挂单撤销失败：",GetLastError()," 订单号：",ticket);}
                          }
                        else if(OrderSymbol()==Symbol() && cmd==OP_BUYSTOP)
                          {
                           if(OrderDelete(OrderTicket(),CLR_NONE)==false)
                             {pingFlag=1;Print("多头Stop挂单撤销失败：",GetLastError()," 订单号：",ticket);}
                          }
                        else if(OrderSymbol()==Symbol() && cmd==OP_SELLSTOP)
                          {
                           if(OrderDelete(OrderTicket(),CLR_NONE)==false)
                             {pingFlag=1;Print("空头Stop挂单撤销失败：",GetLastError()," 订单号：",ticket);}
                          }
            */
           }
         else
           {Print("选择订单失败：", GetLastError(), " 订单号：", ticket);}
        }
     }
   if(pingFlag==0)
     {Print("平单成功"); PlaySound1();}
   else
     {Print("平仓失败，再来一次"); PlaySound("timeout.wav");}
  }
//+------------------------------------------------------------------+
///////////////////////////////////////////
void yijianpingcang()//一键平仓
  {
   CloseAllPos();
  }
////////////////////////////////////////////
void pingguadan(int Magic=0)//批量平挂单 vvv
  {
   int tick[1000]= {-1};
   int pingFlag=0, slipPage=3;
   int j=0, i;
   for(i=0; i<OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
        {
         j++;
         tick[j]=OrderTicket();
         // Print("全部平仓：",tick[j]);
        }
      else
        {
         Print("订单选择失败：", GetLastError());
        }
     }
   if(j!=0) //如果有持仓
     {
      for(i=1; i<=j; i++)
        {
         int ticket=tick[i];
         if(OrderSelect(ticket, SELECT_BY_TICKET)==true)
           {
            int cmd=OrderType();
            if(Magic>0 && Magic!=OrderMagicNumber())
               continue;
            /*
                        if(OrderSymbol()==Symbol() && cmd==OP_BUY) //判定订单是否是当前图表商品和订单类型，如果需要所有订单平仓，请去掉  OrderSymbol() == Symbol() && ，下面类同。
                         {
                          if(OrderClose(ticket,OrderLots(),MarketInfo(OrderSymbol(),MODE_BID),slipPage)==false)
                            {pingFlag=1;Print("多头平仓失败:",GetLastError()," 订单号：",ticket);}
                          }
                     if(OrderSymbol()==Symbol() && cmd==OP_SELL)
                         {
                          if(OrderClose(ticket,OrderLots(),MarketInfo(OrderSymbol(),MODE_ASK),slipPage)==false)
                             {pingFlag=1;Print("空头平仓失败：",GetLastError()," 订单号：",ticket);}
                          }
             */
            if(OrderSymbol()==Symbol() && cmd==OP_BUYLIMIT)
              {
               if(OrderDelete(OrderTicket(), CLR_NONE)==false)
                 {pingFlag=1; Print("多头Limit挂单撤销失败：", GetLastError(), " 订单号：", ticket);}
              }
            else
               if(OrderSymbol()==Symbol() && cmd==OP_SELLLIMIT)
                 {
                  if(OrderDelete(OrderTicket(), CLR_NONE)==false)
                    {pingFlag=1; Print("空头Limit挂单撤销失败：", GetLastError(), " 订单号：", ticket);}
                 }
               else
                  if(OrderSymbol()==Symbol() && cmd==OP_BUYSTOP)
                    {
                     if(OrderDelete(OrderTicket(), CLR_NONE)==false)
                       {pingFlag=1; Print("多头Stop挂单撤销失败：", GetLastError(), " 订单号：", ticket);}
                    }
                  else
                     if(OrderSymbol()==Symbol() && cmd==OP_SELLSTOP)
                       {
                        if(OrderDelete(OrderTicket(), CLR_NONE)==false)
                          {pingFlag=1; Print("空头Stop挂单撤销失败：", GetLastError(), " 订单号：", ticket);}
                       }
           }
         else
           {Print("选择订单失败：", GetLastError(), " 订单号：", ticket);}
        }
     }
   if(pingFlag==0)
     {Print("平挂单成功"); PlaySound1();}
   else
     {Print("平仓失败，再来一次"); PlaySound("timeout.wav");}
  }

/* fanxiangsuodan
尽量在只有单向订单情况下使用，如果有多空单 而且每单的手数不同，可能会进入死循环一直下单，切记！！！
如果不慎进入死循环一直开单，请立即关闭MT4上面的 自动交易 按钮，
原理：
按时间排序，从最早的一单开始依次判断订单类型，然后开反向的同手数订单，直到多空手数相等，
由于只是简单的从最早的一单开始对订单进行判断并处理，如果有多空单时，尤其是每单不同手数的
多空单，造成多空总手数一直不相等而进入死循环一直下单，最好的使用方法是在单向订单的情况下
使用，最好使用统一的下单手数，这样可以尽量避免进入死循环，而且可以解决部分同时有多空单的问题，
比如你下了很多 多单，行情不对，手动锁了几单之后，又想用这个脚本全锁，由于最早下的都是多单，
所以脚本运行之后一直在开空单，之前你手动锁的空单离现在最近，脚本运行不到你下空单的位置就因为
多空总手数相等而退出了。
*/
void fanxiangsuodan() //一键批量开反向单锁仓只有同向单时使用 vvv
  {
   for(int cnt=0; cnt<OrdersTotal(); cnt++)
     {
      if(buyLots()==sellLots())
        {
         Alert(Symbol(), "  已经处于锁仓状态 ");
         return;
        }
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         double lots=OrderLots();
         if(OrderSymbol()==Symbol() && OrderType()==OP_BUY)
           {
            if(sellLots()<buyLots())
              {
               int b1=OrderSend(Symbol(), OP_SELL, lots, Bid, 5, 0, 0, NULL, 0, 0, CLR_NONE);
               if(b1>0)
                 {
                  PlaySound1();
                  if(buyLots()==sellLots())
                    {
                     Print(Symbol(), "锁仓成功 ");
                     return;
                    }
                 }
              }
           }
         else
           {
            if(OrderSymbol()==Symbol() && OrderType()==OP_SELL)
              {
               if(sellLots()>buyLots())
                 {
                  int s1=OrderSend(Symbol(), OP_BUY, lots, Ask, 5, 0, 0, NULL, 0, 0, CLR_NONE);
                  if(s1>0)
                    {
                     PlaySound1();
                     if(buyLots()==sellLots())
                       {
                        Print(Symbol(), "  sell单锁仓成功 ");
                        return;
                       }
                    }
                 }
              }
           }
        }
     }
  }
//+------------------------------------------------------------------+
double buyLots()
  {
   double buylots=0;
   for(int  i=0; i<OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
            if(OrderType()==OP_BUY)
              {
               buylots+=OrderLots();
              }
     }
   return(buylots);
  }
//+------------------------------------------------------------------+
double sellLots()
  {
   double selllots=0;
   for(int  i=0; i<OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
            if(OrderType()==OP_SELL)
              {
               selllots+=OrderLots();
              }
     }
   return(selllots);
  }

//+------------------------------------------------------------------+
double HoldingOrderbuyAvgPrice()//多单平均价 vvv
  {
   double Tmp=0;
   double TotalLots=0;
   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      bool os=OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true;
      if(OrderSymbol()==Symbol() && OrderType()==OP_BUY)
        {
         Tmp+=OrderOpenPrice()*OrderLots();
         TotalLots+=OrderLots();
        }
     }
   if(TotalLots==0)
      return(0);
   else
      return(Tmp/TotalLots);
  }
//+------------------------------------------------------------------+
double HoldingOrdersellAvgPrice()//空单平均价
  {
   double Tmp=0;
   double TotalLots=0;
   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      bool os=OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true;
      if(OrderSymbol()==Symbol() && OrderType()==OP_SELL)
        {
         Tmp+=OrderOpenPrice()*OrderLots();
         TotalLots+=OrderLots();
        }
     }
   if(TotalLots==0)
      return(0);
   else
      return(Tmp/TotalLots);
  }
//+------------------------------------------------------------------+
double HoldingOrder_Commission()// 获取品种下单手续费 转换成点数 已加point 转换成 有小数点的 vvv
  {
   double Tmp=0;
   double TotalLots=0;
   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      bool os=OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true;
      if(OrderSymbol()==Symbol())
        {
         Tmp=MathAbs(OrderCommission());
         TotalLots=OrderLots();
         break;
        }
     }
   if(Tmp==0)
      return(0);
   double a= NormalizeDouble((Tmp/TotalLots),2) ;
   if(Tmp==0)
      return(0);
   else
      return(NormalizeDouble(a*_Point,_Digits));
  }
//+------------------------------------------------------------------+
void xunhuanquanpingcang()//循环全平仓 循环语句的当前货币对全平仓 没平完会一直平
  {
   CloseAllPos();
   /*
    int jishu=0;
    int errorjishu=0;
    while(xunhuandingdanshu()!=0)
      {
       for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
          //  for(int cnt=0;cnt<OrdersTotal();cnt++)
         {
          if(OrderSelect(cnt,SELECT_BY_POS,MODE_TRADES)==true)
            {
             if(OrderType()==OP_BUY && OrderSymbol()==Symbol())
               {
                // Print(OrderTicket()," 订单选择成功");
                bool oc=OrderClose(OrderTicket(),OrderLots(),OrderClosePrice(),3,CLR_NONE);
                if(oc)
                  {
                   PlaySound1();
                   jishu++;
                  }
                else
                  {
                   PlaySound("timeout.wav");
                   Print("GetLastError=",error1());
                   errorjishu++;
                  }
               }
             else
               {
                if(OrderType()==OP_SELL && OrderSymbol()==Symbol())
                  {
                   //   Print(OrderTicket()," 订单选择成功");
                   bool oc=OrderClose(OrderTicket(),OrderLots(),OrderClosePrice(),3,CLR_NONE);
                   if(oc)
                     {
                      PlaySound1();
                      jishu++;
                     }
                   else
                     {
                      PlaySound("timeout.wav");
                      Print("GetLastError=",error1());
                      errorjishu++;
                     }
                  }
               }
            }
          else
            {
             Print("订单选择失败");
            }
          if(jishu>=pingcangdingdanshu)
            {
             Print("已预定计划平仓最近的",jishu,"单 ");
             pingcangdingdanshu=1000;
             jishu=0;
             return;
            }
         }
       if(errorjishu>20)
         {
          Print("平仓订单时出差 请人工查看错误代码");
          pingcangdingdanshu=1000;
          jishu=0;
          errorjishu=0;
          return;
         }
      }

      */
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void xunhuanquanpingcangplus()//循环全平仓 账户订单全平   没平完会一直平
  {
   int jishu=0;
   int errorjishu=0;
   while(xunhuandingdanshuplus()!=0)
     {
      for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
         //  for(int cnt=0;cnt<OrdersTotal();cnt++)
        {
         if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
           {
            if(OrderType()==OP_BUY)
              {
               // Print(OrderTicket()," 订单选择成功");
               bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
               if(oc)
                 {
                  PlaySound1();
                  jishu++;
                 }
               else
                 {
                  PlaySound("timeout.wav");
                  Print("GetLastError=", error1());
                  errorjishu++;
                 }
              }
            else
              {
               if(OrderType()==OP_SELL)
                 {
                  //   Print(OrderTicket()," 订单选择成功");
                  bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
                  if(oc)
                    {
                     PlaySound1();
                     jishu++;
                    }
                  else
                    {
                     PlaySound("timeout.wav");
                     Print("GetLastError=", error1());
                     errorjishu++;
                    }
                 }
              }
           }
         else
           {
            Print("订单选择失败");
           }
         if(jishu>=pingcangdingdanshu)
           {
            Print("已预定计划平仓最近的", jishu, "单 ");
            pingcangdingdanshu=1000;
            jishu=0;
            return;
           }
        }
      if(errorjishu>20)
        {
         Print("全平仓订单时出差 请人工查看错误代码");
         pingcangdingdanshu=1000;
         jishu=0;
         errorjishu=0;
         return;
        }
     }
  }
//+------------------------------------------------------------------+
int xunhuandingdanshuplus()
  {
   int aa=0;
   for(int cntt=OrdersTotal()-1; cntt>=0; cntt--)
     {
      if(OrderSelect(cntt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_BUY || OrderType()==OP_SELL)
           {
            aa++;
           }
        }
     }
   if(aa==0)
      Print("全部平仓成功");
   else
      Print("货币对订单数 ", aa);
   return(aa);
  }
////////////////////
void zuizaokeyclose()//平最早下的一单 vvv
  {
// for(int cnt=OrdersTotal()-1;cnt>=0;cnt--)
   for(int cnt=0; cnt<OrdersTotal(); cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_BUY && OrderSymbol()==Symbol())
           {
            // Print(OrderTicket()," 订单选择成功");
            bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
            if(oc)
              {
               PlaySound1();
               return;
              }
            else
              {
               PlaySound("timeout.wav");
               Print("GetLastError=", error1());
              }
           }
         else
           {
            if(OrderType()==OP_SELL && OrderSymbol()==Symbol())
              {
               //  Print(OrderTicket()," 订单选择成功");
               bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
               if(oc)
                 {
                  PlaySound1();
                  return;
                 }
               else
                 {
                  PlaySound("timeout.wav");
                  Print("GetLastError=", error1());
                 }
              }
           }
        }
      else
        {
         Print("订单选择失败");
         return;
        }
     }
  }
///////////////////////////////////////////
datetime zuizaoopenTime()// 最早下的一单的 开仓时间 不区分多空 vvv
  {
   datetime op=D'1970.01.01 00:00:00';
// for(int cnt=OrdersTotal()-1;cnt>=0;cnt--)
   for(int cnt=0; cnt<OrdersTotal(); cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderSymbol()==Symbol())
           {
            op=OrderOpenTime();
            if(op!=D'1970.01.01 00:00:00')
               break;
           }
        }
     }
   return(op);
  }
///////////////////////////////////////////
datetime zuijinopenTime()// 最近下的一单的 开仓时间 vvv
  {
   datetime op=D'1970.01.01 00:00:00';
 for(int cnt=OrdersTotal()-1;cnt>=0;cnt--)
//   for(int cnt=0; cnt<OrdersTotal(); cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderSymbol()==Symbol())
           {
            op=OrderOpenTime();
            if(op!=D'1970.01.01 00:00:00')
               break;
           }
        }
     }
   return(op);
  }
///////////////////////////////////////////
void zuijinkeyclose()//平最近下的一单
  {
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_BUY && OrderSymbol()==Symbol())
           {
            // Print(OrderTicket()," 订单选择成功");
            bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
            if(oc)
              {
               PlaySound1();
               return;
              }
            else
              {
               PlaySound("timeout.wav");
               Print(error1());
              }
           }
         else
           {
            if(OrderType()==OP_SELL && OrderSymbol()==Symbol())
              {
               //   Print(OrderTicket()," 订单选择成功");
               bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
               if(oc)
                 {
                  PlaySound1();
                  return;
                 }
               else
                 {
                  PlaySound("timeout.wav");
                  Print(error1());
                 }
              }
           }
        }
      else
        {
         Print("订单选择失败");
         return;
        }
     }
  }
///////////////////////////////////////////
void zuijinBuyclose()//平最近下的一Buy单
  {
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_BUY && OrderSymbol()==Symbol())
           {
            // Print(OrderOpenTime()," 订单选择成功");
            bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
            if(oc)
              {
               //Print("平最近下的一Buy单 成功");
               PlaySound1();
               return;
              }
            else
              {
               PlaySound("timeout.wav");
               Print(error1());
              }
           }
        }
      else
        {
         Print("订单选择失败");
         return;
        }
     }
  }
////////////////////////////////////////////////////////////
void zuijinBuyclose_Time(datetime start_time,datetime end_time=0)//以时间点 平之后所有最近下的Buy单  time参数 参考 ObjectGetInteger(0,"BuyTrendLineSL1",OBJPROP_TIME)
  {
   if(end_time==0)// 0 当前时间
      end_time=TimeCurrent();
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_BUY && OrderSymbol()==Symbol() && start_time<=OrderOpenTime() && end_time+PeriodSeconds()>=OrderOpenTime())
           {
            // Print("订单开仓时间",OrderOpenTime(),"  传入的参数 start_time= ",start_time," end_time= ",end_time);
            bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
            if(oc)
              {
               PlaySound1();
              }
            else
              {
               PlaySound("timeout.wav");
               Print(error1());
              }
           }
        }
      else
        {
         Print("订单选择失败");
        }
     }
  }
////////////////////////////////////////////////////////////
void zuijinSellclose()//平最近下的一Sell单
  {
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_SELL && OrderSymbol()==Symbol())
           {
            //   Print(OrderTicket()," 订单选择成功");
            bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
            if(oc)
              {
               // Print("平最近下的一Sell单 成功");
               PlaySound1();
               return;
              }
            else
              {
               PlaySound("timeout.wav");
               Print(error1());
              }
           }
        }
      else
        {
         Print("订单选择失败");
         return;
        }
     }
  }
///////////////////////////////////////////
void zuijinSellclose_Time(datetime start_time,datetime end_time=0)////以时间点 平之后所有最近下的Sell单  time参数 参考 ObjectGetInteger(0,"BuyTrendLineSL1",OBJPROP_TIME)
  {
   if(end_time==0)// 0 当前时间
      end_time=TimeCurrent();
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
        {
         if(OrderType()==OP_SELL && OrderSymbol()==Symbol() && start_time<=OrderOpenTime() && end_time+PeriodSeconds()>=OrderOpenTime())
           {
            //  Print("订单开仓时间",OrderOpenTime(),"  传入的参数 start_time= ",start_time," end_time= ",end_time);
            bool oc=OrderClose(OrderTicket(), OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
            if(oc)
              {
               // Print("平最近下的一Sell单 成功");
               PlaySound1();

              }
            else
              {
               PlaySound("timeout.wav");
               Print(error1());
              }
           }
        }
      else
        {
         Print("订单选择失败");
        }
     }
  }
///////////////////////////////////////////
void zuidakeyclose()//平最大价格的一单   vvv
  {
   int ti=0;
   int ty=0;
   int op=0;
   int ticket[200]= {};
   int type[200];
   double openprice[200];
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(btimeCurrent+10>=TimeCurrent() && OrderType()==0)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
            //////
            if(stimeCurrent+10>=TimeCurrent() && OrderType()==1)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
            //////
            if(stimeCurrent+10<TimeCurrent() && btimeCurrent+10<TimeCurrent())
               if(OrderType()==0 || OrderType()==1)
                 {
                  ticket[ti]=OrderTicket();
                  openprice[op]=OrderOpenPrice();
                  type[ty]=OrderType();
                  ti++;
                  ty++;
                  op++;
                 }
            /////
           }
     }
   int maxopen=ArrayMaximum(openprice, op, 0);
   int minopen=ArrayMinimum(openprice, op, 0);
   int maxticket=ticket[maxopen];
   int minticket=ticket[minopen];
   if(OrderSelect(maxticket, SELECT_BY_TICKET)==true)
     {
      //Print(maxticket," 订单选择成功");
      bool oc=OrderClose(maxticket, OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
      if(oc==true)
        {
         PlaySound1();
         return;
        }
      else
        {
         PlaySound("timeout.wav");
         Print("GetLastError=", error1());
        }
     }
   /*
      if(OrderSelect(minticket,SELECT_BY_TICKET)==true)
        {
         Print(minticket," 订单选择成功");
         bool oc=OrderClose(minticket,OrderLots(),OrderClosePrice(),3,CLR_NONE);
         if(oc==true)
           {
            PlaySound1();
            return;
           }
         else PlaySound("timeout.wav");
        }
   */
  }
///////////////////////////////////////////////
void zuixiaokeyclose()//平最小价格的一单
  {
   int ti=0;
   int ty=0;
   int op=0;
   int ticket[200]= {};
   int type[200];
   double openprice[200];
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(btimeCurrent+10>=TimeCurrent() && OrderType()==0)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
            //////////////
            if(stimeCurrent+10>=TimeCurrent() && OrderType()==1)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
            if(stimeCurrent+10<TimeCurrent() && btimeCurrent+10<TimeCurrent())
               if(OrderType()==0 || OrderType()==1)
                 {
                  ticket[ti]=OrderTicket();
                  openprice[op]=OrderOpenPrice();
                  type[ty]=OrderType();
                  ti++;
                  ty++;
                  op++;
                 }
           }
     }
   int maxopen=ArrayMaximum(openprice, op, 0);
   int minopen=ArrayMinimum(openprice, op, 0);
   int maxticket=ticket[maxopen];
   int minticket=ticket[minopen];
   /*
      if(OrderSelect(maxticket,SELECT_BY_TICKET)==true)
        {
         Print(maxticket," 订单选择成功");
         bool oc=OrderClose(maxticket,OrderLots(),OrderClosePrice(),3,CLR_NONE);
         if(oc==true)
           {
            PlaySound1();
            return;
           }
         else PlaySound("timeout.wav");
        }
        */
   if(OrderSelect(minticket, SELECT_BY_TICKET)==true)
     {
      //Print(minticket," 订单选择成功");
      bool oc=OrderClose(minticket, OrderLots(), OrderClosePrice(), keyslippage, CLR_NONE);
      if(oc==true)
        {
         PlaySound1();
         return;
        }
      else
        {
         PlaySound("timeout.wav");
         Print("GetLastError=", error1());
        }
     }
  }
//////////////////////////////////////////////////////////////////
double zuixiaoBuyOpenPrice()//寻找Buy 相关的订单包含 挂单的 最小一个的 开仓价格 vvv
  {
   int ti=0;
   int ty=0;
   int op=0;
   int ticket[200]= {};
   int type[200];
   double openprice[200]= {};
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(OrderType()==0 || OrderType()==2 || OrderType()==4)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
           }
     }
   int maxopen=ArrayMaximum(openprice, op, 0);
   int minopen=ArrayMinimum(openprice, op, 0);
   return(openprice[minopen]);
  }
/////////////////////////
double zuidaBuyOpenPrice()//寻找Buy 相关的订单包含 挂单的 最大一个的 开仓价格 vvv
  {
   int ti=0;
   int ty=0;
   int op=0;
   int ticket[200]= {};
   int type[200];
   double openprice[200]= {};
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(OrderType()==0 || OrderType()==2 || OrderType()==4)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
           }
     }
   int maxopen=ArrayMaximum(openprice, op, 0);
   int minopen=ArrayMinimum(openprice, op, 0);
   return(openprice[maxopen]);
  }
/////////////////////////
double zuixiaoSellOpenPrice()//寻找Sell 相关的订单包含 挂单的 最小一个的 开仓价格 vvv
  {
   int ti=0;
   int ty=0;
   int op=0;
   int ticket[200]= {};
   int type[200];
   double openprice[200]= {};
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(OrderType()==1 || OrderType()==3 || OrderType()==5)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
           }
     }
   int maxopen=ArrayMaximum(openprice, op, 0);
   int minopen=ArrayMinimum(openprice, op, 0);
   return(openprice[minopen]);
  }
/////////////////////////
double zuidaSellOpenPrice()//寻找Sell 相关的订单包含 挂单的 最大一个的 开仓价格 vvv
  {
   int ti=0;
   int ty=0;
   int op=0;
   int ticket[200]= {};
   int type[200];
   double openprice[200]= {};
   for(int cnt=OrdersTotal()-1; cnt>=0; cnt--)
      //  for(int cnt=0;cnt<OrdersTotal();cnt++)
     {
      if(OrderSelect(cnt, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(OrderType()==1 || OrderType()==3 || OrderType()==5)
              {
               ticket[ti]=OrderTicket();
               openprice[op]=OrderOpenPrice();
               type[ty]=OrderType();
               ti++;
               ty++;
               op++;
              }
           }
     }
   int maxopen=ArrayMaximum(openprice, op, 0);
   int minopen=ArrayMinimum(openprice, op, 0);
   return(openprice[maxopen]);
  }
/////////////////////////
//+------------------------------------------------------------------+
double Lots()//当前货币对的订单仓位总数 不含挂单 不区分反锁单 vvv
  {
   double lots=0.0;
   for(int  i=0; i<OrdersTotal(); i++)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES)==true)
         if(OrderSymbol()==Symbol())
           {
            if(OrderType()==OP_BUY || OrderType()==OP_SELL)
              {
               lots+=OrderLots();
              }
           }
     }
   return(lots);
  }

//+------------------------------------------------------------------+
bool day_loss_T()//检测 当前货币对 当日订单 有没有亏损的 vvv
  {

   for(int  i=OrdersHistoryTotal()-1; i>=0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_HISTORY)==true)
         if(TimeDay(OrderOpenTime())==Day() && OrderOpenTime()>TimeCurrent()-86400  && OrderSymbol()==Symbol())
           {
            //  Print(OrderTicket()," ",OrderProfit());
            if(OrderProfit()<0)
              {
               return(true);
               break;
              }
           }
     }
   return(false);
  }

//+------------------------------------------------------------------+
int day_loss_T_i()//检测 当前货币对 当日订单 亏损的 订单数 vvv
  {
   int i1=0;
   for(int  i=OrdersHistoryTotal()-1; i>=0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_HISTORY)==true)
         if(TimeDay(OrderOpenTime())==Day() && OrderOpenTime()>TimeCurrent()-86400   && OrderSymbol()==Symbol())
           {
            //  Print(OrderTicket()," ",OrderProfit());
            if(OrderProfit()<0)
               i1++;
           }
     }
   return(i1);
  }

//+------------------------------------------------------------------+
bool day_c_loss_T_b(int jishu=2,int hour=0)//检测 当前货币对 当日订单 连续亏损的 订单 两个亏损的订单 之间有一个盈利订单 不算 参数是连续亏损的个数 返回bool类型 vvv
  {
   int i1=0,i2=0;
   for(int  i=OrdersHistoryTotal()-1; i>=0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_HISTORY)==true)
         if(TimeDay(OrderOpenTime())==Day() && OrderOpenTime()>TimeCurrent()-86400  && OrderSymbol()==Symbol() && TimeHour(OrderOpenTime())>=hour)
           {
            //  Print(OrderTicket()," ",OrderProfit());
            if(OrderProfit()<0)
              {
               i1++;
               i2=0;
               if(i1>=jishu)
                  return(true);
              }
            if(OrderProfit()>0)
               i1=0;
           }
     }
   return(false);
  }

//+------------------------------------------------------------------+
int day_T_i()//检测 当前货币对 当日订单个数 vvv
  {
   int i1=0;
   for(int  i=OrdersHistoryTotal()-1; i>=0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_HISTORY)==true)
         if(TimeDay(OrderOpenTime())==Day()  && OrderSymbol()==Symbol())
           {
            //  Print(OrderTicket()," ",OrderProfit());
            i1++;
           }
     }
   return(i1);
  }

//+------------------------------------------------------------------+
string swaptype()//过夜库存费计算方法 vvv
  {
   int Num=(int)MarketInfo(Symbol(), MODE_SWAPTYPE);
   switch(Num)
     {
      case 0:
         return(" 隔夜库存费计算方法 - 点数计算");
      case 1:
         return(" 隔夜库存费计算方法 - 交易品种基础货币计算");
      case 2:
         return(" 隔夜库存费计算方法 - 通过利息");
      case 3:
         return(" 隔夜库存费计算方法 - 点数计算");
      default:
         return(" 隔夜库存费计算方法 Unknown");
     }
  }
////////////////////////////////////////////////////////////////////////////////
//+------------------------------------------------------------------+
void SetLevel(string name, double price, color col1, string TOOLTIP="") //划一条横线 vvv
  {
   string linename=name;
   if(ObjectFind(linename)!=0)
     {
      ObjectCreate(linename, OBJ_HLINE, 0, Time[0], price);
      ObjectSet(linename, OBJPROP_STYLE, STYLE_SOLID);
      ObjectSet(linename, OBJPROP_LEVELWIDTH, 5);
      ObjectSet(linename, OBJPROP_COLOR, col1);
      ObjectSetString(0, linename, OBJPROP_TOOLTIP, TOOLTIP);
     }
   else
     {
      ObjectMove(linename, 0, Time[0], price);
     }
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
void TrendLine(string name, datetime time1, double price1, datetime time2, double price2, color color1=Red, string TOOLTIP="", int WIDTH=1, bool RAY_RIGHT=false) //划一条趋势线 vvv
  {
   if(ObjectFind(0, name)==0)
     {
      ObjectDelete(0, name);
     }
   ObjectCreate(0, name, OBJ_TREND, 0, time1, price1, time2, price2);
   ObjectSet(name, OBJPROP_BACK, false);
   ObjectSet(name, OBJPROP_WIDTH, WIDTH);
   ObjectSet(name, OBJPROP_RAY_RIGHT, RAY_RIGHT);
   ObjectSet(name, OBJPROP_COLOR, color1);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, TOOLTIP);
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
string MouseState(uint state)  // vvv
  {
   string res;
   res+="\nML: "   +(((state& 1)== 1)?"DN":"UP");   // mouse left
   res+="\nMR: "   +(((state& 2)== 2)?"DN":"UP");   // mouse right
   res+="\nMM: "   +(((state&16)==16)?"DN":"UP");   // mouse middle
   res+="\nMX: "   +(((state&32)==32)?"DN":"UP");   // mouse first X key
   res+="\nMY: "   +(((state&64)==64)?"DN":"UP");   // mouse second X key
   res+="\nSHIFT: "+(((state& 4)== 4)?"DN":"UP");   // shift key
   res+="\nCTRL: " +(((state& 8)== 8)?"DN":"UP");   // control key
   return(res);
  }
//+------------------------------------------------------------------+
int CurrentPeriod()  // vvv
  {
   int iperiod = Period();
   switch(iperiod)
     {
      case 1:
         return (1);
         break;
      case 5:
         return (1);
         break;
      case 15:
         return (1);
         break;
      case 30:
         return (2);
         break;
      case 60:
         return (2);
         break;
      case 240:
         return (4);
         break;
     }
   return (10);
  }
///////////////////////////////////////////////////////////////////////////
//+------------------------------------------------------------------+
void anjiu(string name, int XX, int YX, int XL, int YL, int WZ, color A, color B1) //生成按钮   vvv
  {
   if(ObjectFind(0, name)==-1)
     {
      ObjectCreate(0, name, OBJ_BUTTON, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, XX);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, YX);
      ObjectSetInteger(0, name, OBJPROP_XSIZE, XL);
      ObjectSetInteger(0, name, OBJPROP_YSIZE, YL);
      ObjectSetString(0, name, OBJPROP_TEXT, name);
      ObjectSetString(0, name, OBJPROP_FONT, "微软雅黑");
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, 10);
      ObjectSetInteger(0, name, OBJPROP_CORNER, WZ);
     }
   if(ObjectGetInteger(0, name, OBJPROP_STATE)==1)
     {
      ObjectSetInteger(0, name, OBJPROP_COLOR, A);
      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, B1);
     }
   else
     {
      ObjectSetInteger(0, name, OBJPROP_COLOR, B1);
      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, A);
     }
  }
//+------------------------------------------------------------------+
//////////////////////////////////////
//////////////////////////// https://www.mql5.com/zh/code/8098   不支持中文 vvv
/*
Base64 编码的创建时为了二进制的数据可以通过传送通道传输，与mail-信息的8-bit不同。解码与原始数据比较可以节省至少33% 的空间。编码经常使用于简单的加密数据 。

数据库由两个函数组成:
void Base64Encode(string in,string &out) 进入编码 in并将结果放置在 out
void Base64Decode(string in,string &out) 进入解码in并将结果放置在 out
使用范例:
#include "..\libraries\Base64.mq4"
void start()
  {
   string original="Hello world!";
   string result="",restored="";
//----
   Print("Original: ",original);
   Base64Encode(original,result);
   Print("Encoded : ",result);
   Base64Decode(result,restored);
   Print("Restored: ",restored);
//----
  }

结果:
Original: Hello world!
Encoded : SGVsbG8gd29ybGQh
Restored: Hello world!
*/
//+------------------------------------------------------------------+
//|                                                       Base64.mq4 |
//|                      Copyright © 2006, MetaQuotes Software Corp. |
//|                                https://www.mql5.com/zh/code/8098 |
//+------------------------------------------------------------------+

static int ExtBase64Encode[64]= { 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
                                  'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
                                  'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
                                  'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
                                  '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'
                                };
static int ExtBase64Decode[256]=
  {
   -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  62,  -1,  -1,  -1,  63,
      52,  53,  54,  55,  56,  57,  58,  59,  60,  61,  -1,  -1,  -1,  -2,  -1,  -1,
      -1,   0,   1,   2,   3,   4,   5,   6,   7,   8,   9,  10,  11,  12,  13,  14,
      15,  16,  17,  18,  19,  20,  21,  22,  23,  24,  25,  -1,  -1,  -1,  -1,  -1,
      -1,  26,  27,  28,  29,  30,  31,  32,  33,  34,  35,  36,  37,  38,  39,  40,
      41,  42,  43,  44,  45,  46,  47,  48,  49,  50,  51,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,
      -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1,  -1
     };

//+------------------------------------------------------------------+
//| Кодирование данных в base64                                      |
//+------------------------------------------------------------------+
void Base64Encode(string in, string &out)
  {
   int i=0, pad=0, len=StringLen(in);
//---- пройдемся и закодируем
   while(i<len)
     {
      //---- извлекаем байты
      int b3, b2, b1=StringGetChar(in, i);
      i++;
      if(i>=len)
        {
         b2=0;
         b3=0;
         pad=2;
        }
      else
        {
         b2=StringGetChar(in, i);
         i++;
         if(i>=len)
           {
            b3=0;
            pad=1;
           }
         else
           {
            b3=StringGetChar(in, i);
            i++;
           }
        }
      //----
      int c11=(b1 >> 2);
      int c2=(((b1 & 0x3) << 4) | (b2 >> 4));
      int c3=(((b2 & 0xf) << 2) | (b3 >> 6));
      int c4=(b3 & 0x3f);
      out=out+CharToStr((uchar)ExtBase64Encode[c11]);
      out=out+CharToStr((uchar)ExtBase64Encode[c2]);
      switch(pad)
        {
         case 0:
            out=out+CharToStr((uchar)ExtBase64Encode[c3]);
            out=out+CharToStr((uchar)ExtBase64Encode[c4]);
            break;
         case 1:
            out=out+CharToStr((uchar)ExtBase64Encode[c3]);
            out=out+"=";
            break;
         case 2:
            out=out+"==";
            break;
        }
     }
//----
  }
//+------------------------------------------------------------------+
//| Декодирование данных из Base64                                   |
//+------------------------------------------------------------------+
void Base64Decode(string in, string &out)
  {
   int i=0, len=StringLen(in);
   int shift1=0, accum=0;
   uchar a;
//---- идем до конца
   while(i<len)
     {
      //---- извлечем код
      int value=ExtBase64Decode[StringGetChar(in, i)];
      if(value<0 || value>63)
         break; // конец или неверная кодировка
      //---- развернем код
      accum<<=6;
      shift1+=6;
      accum|=value;
      if(shift1>=8)
        {
         shift1-=8;
         value=accum >> shift1;
         a=(uchar)value & 0xFF;
         out=out+CharToStr(a);
        }
      i++;
     }
//----
  }
//+------------------------------------------------------------------+
////////////////////////////////

#endif         //OldLibraryFunction 结束 
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
//| 创建文本对象                                                       |
//+------------------------------------------------------------------+
bool TextCreate(const long              chart_ID=0,               // 图表 ID
                const string            name="Text",              // 对象名称
                const int               sub_window=0,             // 子窗口指数
                datetime                time=0,                   // 定位点时间
                double                  price=0,                  // 定位点价格
                const string            text="Text",              // 文本本身
                const string            font="Arial",             // 字体
                const int               font_size=10,             // 字体大小
                const color             clr=clrRed,               // 颜色
                const double            angle=0.0,                // 文本倾斜
                const ENUM_ANCHOR_POINT anchor=ANCHOR_CENTER,    // 定位类型
                const bool              back=false,               // 在背景中
                const bool              selection=false,          // 突出移动
                const bool              hidden=false,             // 隐藏在对象列表
                const long              z_order=0)                // 鼠标单击优先
  {

//--- 重置错误的值
   ResetLastError();
//--- 创建文本对象
   if(!ObjectCreate(chart_ID,name,OBJ_TEXT,sub_window,time,price))
     {
      Print(__FUNCTION__,
            ": failed to create \"Text\" object! Error code = ",GetLastError());
      return(false);
     }
//--- 设置文本
   ObjectSetString(chart_ID,name,OBJPROP_TEXT,text);
//--- 设置文本字体
   ObjectSetString(chart_ID,name,OBJPROP_FONT,font);
//--- 设置字体大小
   ObjectSetInteger(chart_ID,name,OBJPROP_FONTSIZE,font_size);
//--- 设置文本的倾斜角
   ObjectSetDouble(chart_ID,name,OBJPROP_ANGLE,angle);
//--- 设置定位类型
   ObjectSetInteger(chart_ID,name,OBJPROP_ANCHOR,anchor);
//--- 设置颜色
   ObjectSetInteger(chart_ID,name,OBJPROP_COLOR,clr);
//--- 显示前景 (false) 或背景 (true)
   ObjectSetInteger(chart_ID,name,OBJPROP_BACK,back);
//--- 启用 (true) 或禁用 (false) 通过鼠标移动对象的模式
   ObjectSetInteger(chart_ID,name,OBJPROP_SELECTABLE,selection);
   ObjectSetInteger(chart_ID,name,OBJPROP_SELECTED,selection);
//--- 在对象列表隐藏(true) 或显示 (false) 图形对象名称
   ObjectSetInteger(chart_ID,name,OBJPROP_HIDDEN,hidden);
//--- 设置在图表中优先接收鼠标点击事件
   ObjectSetInteger(chart_ID,name,OBJPROP_ZORDER,z_order);
//--- 成功执行
   return(true);
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
string searchObjName(ENUM_OBJECT Type, string prefix ="")// vvv 寻找物件名称 必须指定物件类型
  {
   int i,prefix_i;
   prefix_i=StringLen(prefix);
   for(i = 0; i < ObjectsTotal(0,-1,Type); i++)
     {
      if(StringSubstr(ObjectName(i), 0, prefix_i) == prefix)
        {
         return(ObjectName(i));
        }
     }
   return("");
  }
//////////////////////////////
///////////////////////
