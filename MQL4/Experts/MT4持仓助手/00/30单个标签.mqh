//
#define zs30 6
bool B30[zs30]; //常用显示
int i30h = 1;//几小时竖线
string S30[zs30];//文本
double X30[zs30];
double Y30[zs30];
int FS30[zs30];//字体大小
color C30[zs30];
//初始化读取变量
void OnInit30()
  {
   int chart_w = (int)ChartGetInteger(0, CHART_WIDTH_IN_PIXELS, 0); //图表窗口宽
   int chart_h = (int)ChartGetInteger(0, CHART_HEIGHT_IN_PIXELS, 0); //图表窗口高
   for(int i = 0; i < zs30; i++)
     {
      //X30[i] = (int)GlobalVariableGet("Xv" + its(i));//坐标
      //Y30[i] = (int)GlobalVariableGet("Yv" + its(i));
      //FS30[i] = (int)GlobalVariableGet("vzt" + its(i));
      //C30[i] = (color)GlobalVariableGet("vclr" + its(i));
      if((!X30[i] && !Y30[i]) || X30[i] > chart_w || Y30[i] > chart_h) //初始为0
        {
         X30[i] = d(5) + i * d(5);
         Y30[i] = d(5) + i * d(5);
         FS30[i] = 15;//字体大小
         C30[i] = clrYellow;//默认颜色
        }
     }
  }
//反初始化保存变量
void OnDeinit30()
  {
//for(int i = 0; i < zs30; i++)
//  {
//   GlobalVariableSet("Xv" + its(i), X[i]);
//   GlobalVariableSet("Yv" + its(i), Y[i]);
//   GlobalVariableSet("vzt" + its(i), FS30[i]);
//   GlobalVariableSet("vclr" + its(i), C30[i]);
//   GlobalVariableSet("B30" + its(i), B30[i]); //保存全局变量
//  }
  }
//新报价
void OnTick30()
  {
   string txt = p + "30_" + "spread";
   if(B30[1] && ObjectFind(0, txt) > -1) //点差
      otxt(txt, is((int)SymbolInfoInteger(Symbol(), SYMBOL_SPREAD)));//设置
   txt = p + "30_" + "cwlot";
   if(B30[3] && ObjectFind(0, txt) > -1)
     {
      if(AccountInfoDouble(ACCOUNT_EQUITY) > 0)//注意:净值必须>0,否则报错不能除以0.
         s = "仓位:" + DoubleToString(AccountInfoDouble(ACCOUNT_MARGIN) / AccountInfoDouble(ACCOUNT_EQUITY) * 100, 0) + "%"; //已用保证金除以净值/100变成整数
      else
         s = "净值为0";
      otxt(txt, s);
     }
   txt = p + "30_" + "lotmax";
   if(B30[4] && ObjectFind(0, txt) > -1)
     {
      if((AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1)) > 0)
         s = "最大" + ds2(AccountInfoDouble(ACCOUNT_EQUITY) / (AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1))) + "手";
      else
         s = "此商品无法计算";
      otxt(txt, s);
     }
   txt = p + "30_" + "atr";
   if(B30[5] && ObjectFind(0, txt) > -1)
     {
      s = DoubleToString((iHigh(NULL, 0, 0) - iLow(NULL, 0, 0)) / Point, 0) + " 点";
      otxt(txt, s);
     }
  }
//
void OnTimer30()
  {
   s = p + "30_" + "timeRemaining";
   if(B30[2] && ObjectFind(0, s) > -1)
      otxt(s, timeRemaining());//设置
  }

//常用与系统显示菜单逻辑函数
void OCE30(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[30])
      return;
   string p2 = p + "30_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "00")//清屏
        {
         ObjectsDeleteAll(0,p);//删除所有包含此物件前缀名的对象  与指标有冲突 临时禁用
         redraw_submenu();
         return;
        }
      int inx = 1;
      if(sparam == p2 + "01")
        {
         V30(inx, B30, sparam);
         Label(B30[inx], p2 + "spread",  is(SymbolInfoInteger(Symbol(), SYMBOL_SPREAD)), "点选后可拖动改变位置\n右键label属性可修改字体大小与颜色", X30[inx], Y30[inx], FS30[inx], C30[inx]);
         return;
        }
      inx = 2;
      if(sparam == p2 + "02")
        {
         V30(inx, B30, sparam);
         Label(B30[inx], p2 + "timeRemaining", "0:0:0", "最后一根K线收线倒计时\n点选后可拖动改变位置\n右键label属性可修改字体大小与颜色", X30[inx], Y30[inx], FS30[inx], C30[inx]);
         return;
        }
      inx = 3;
      if(sparam == p2 + "03")
        {
         V30(inx, B30, sparam);
         if(AccountInfoDouble(ACCOUNT_EQUITY) > 0)//注意:净值必须>0,否则报错不能除以0.
            s = "仓位:" + DoubleToString(AccountInfoDouble(ACCOUNT_MARGIN) / AccountInfoDouble(ACCOUNT_EQUITY) * 100, 0) + "%"; //已用保证金除以净值/100变成整数
         else
            s = "净值为0";
         Label(B30[inx], p2 + "cwlot",  s, "点选后可拖动改变位置\n右键label属性可修改字体大小与颜色", X30[inx], Y30[inx], FS30[inx], C30[inx]);
         return;
        }
      inx = 4;
      if(sparam == p2 + "04")
        {
         V30(inx, B30, sparam);
         if((AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1)) > 0)
            s = "最大" + ds2(AccountInfoDouble(ACCOUNT_EQUITY) / (AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1))) + "手";
         else
            s = "此商品无法计算";
         Label(B30[inx], p2 + "lotmax",  s, "点选后可拖动改变位置\n右键label属性可修改字体大小与颜色", X30[inx], Y30[inx], FS30[inx], C30[inx]);
         return;
        }
      inx = 5;
      if(sparam == p2 + "05")
        {
         V30(inx, B30, sparam);
         s = DoubleToString((iHigh(NULL, 0, 0) - iLow(NULL, 0, 0)) / Point, 0) + " 点";
         Label(B30[inx], p2 + "atr",  s, "点选后可拖动改变位置\n右键label属性可修改字体大小与颜色", X30[inx], Y30[inx], FS30[inx], C30[inx]);
         return;
        }
     }
  }
//常用显示30
void menu30()
  {
   int inx = 30;
   string p2 = p + "30_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2 + "0");
      ObjectsDeleteAll(0, p2 + "x");
      ObjectsDeleteAll(0, p2 + "m");
      return;
     }
   double w = 7, h = gh, x = X[inx], x1 = x, y = Y[inx];
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h); //Wingdings
   x += d(h);
   Edit(B[inx], p2 + "m", "单个标签", "可修改字体大小颜色", x, y, w, h); //标题不可编辑,可移动
   xm(30);
   y += d(h);
   x = x1;
   w = 9;
   Edit(B[inx], p2 + "00", "清屏", "删除屏幕上多余的符号对象", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "01", "点差", "点差", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "02", "K收线倒计时", "K收线倒计时", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "03", "仓位", "根据杠杆计算仓位百分比", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "04", "最大手数", "最大手数", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "05", "ATR", "当前K线的振幅", x, y, w, h);
  }
//开关状态与改变颜色
void V30(const int i, bool &myArray[], const  string sparam)
  {
   myArray[i] = !myArray[i];
   if(!myArray[i])
      ObjectSetInteger(0, sparam, OBJPROP_BGCOLOR, c0);//离开颜色
   else
      ObjectSetInteger(0, sparam, OBJPROP_BGCOLOR, c1);//内颜色
   return;
  }
//显示颜色
void VC30(const int inx, bool &myArray[], const int zs)
  {
   for(int i = 0; i < zs; i++)
     {
      string   name = p  + is(inx) + "_" + its(i);
      if(!myArray[i])
         ObjectSetInteger(0, p  + is(inx) + "_" + its(i), OBJPROP_BGCOLOR, c0); //离开颜色
      else
         ObjectSetInteger(0, p  + is(inx) + "_" + its(i), OBJPROP_BGCOLOR, c1); //内颜色
     }
  }
//
//K线收线时间倒计时
string  timeRemaining()
  {
   int th = 0; //Hour
   int tm = 0; //Minute
   int ts = 0; //Second  hh:mm:ss
   datetime time0  = iTime(Symbol(), PERIOD_CURRENT, 0);//当前K线的开盘时间
   int seconds = PeriodSeconds(PERIOD_CURRENT) - (int)(TimeCurrent() - time0);//剩余秒数
   MqlDateTime time1;
   TimeToStruct(seconds, time1);
   th = time1.hour;
   tm = time1.min;
   ts = time1.sec;
   if(th > 24 || th < 0)
      th = 0;
   if(tm > 60 || tm < 0)
      tm = 0;
   if(ts > 60 || ts < 0)
      ts = 0;
   return(its(th) + ":" + its(tm) + ":" + its(ts));
  }

//+------------------------------------------------------------------+
