//DPI 缩放比例
double d(const double dpi) {return(MathRound(dpi * (double)TerminalInfoInteger(TERMINAL_SCREEN_DPI) / 96.0 * G_zt));}
//int d(const double dpi) {return((int)MathRound(dpi * (double)TerminalInfoInteger(TERMINAL_SCREEN_DPI) / 96.0));}
//不带字体比率
int dp(const double dpi) {return((int)MathRound(dpi * (double)TerminalInfoInteger(TERMINAL_SCREEN_DPI) / 96.0));}
//整转字符
string is(const long value) {return(IntegerToString(value)); }
//字符转整数
int si(const string txt) {return((int)StringToInteger(txt)); }
//浮点转字符
string ds(const double value) {return(DoubleToStr(value, Digits));}
//
string ds0(const double value) {return(DoubleToStr(value, 0));}
//
string ds1(const double value) {return(DoubleToStr(value, 1));}
//
string ds2(const double value) {return(DoubleToStr(value, 2));}
//
string ds3(const double value) {return(DoubleToStr(value, 3));}
//字符转浮点
double sd(const string txt) {return(StringToDouble(txt));}
//整数转字符,个位数填充
string its(const long value) {return(IntegerToString(value, 2, '0'));}
//标准化小数点
double N(const double value, const string symbol = NULL) {return(NormalizeDouble(value, (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS)));}
//
double N2(const double value) {return(NormalizeDouble(value, 2));}
//获取全局变量
double GV(const string txt) {return(GlobalVariableGet(txt));}
//
void GV(const string name, const double value) {GlobalVariableSet(name, value);}
//设置文本
void otxt(const string name, const string txt) {ObjectSetString(0, name, OBJPROP_TEXT, txt);}
//获取文本
string otxt(const string name) {return(ObjectGetString(0, name, OBJPROP_TEXT));}

//获取文本后转换成 int 型
int otxti(const string name)
  {
  if(ObjectGetString(0, name, OBJPROP_TEXT)!="")
      return((int)ObjectGetString(0, name, OBJPROP_TEXT));
      else
      {
      Print(name," 请输入整数");
      comment5("请输入整数");
      PlaySound("timeout.wav");
      return(0);
      }
  }
//获取文本后转换成 double 型
double otxtd(const string name)
  {
   if((double)ObjectGetString(0, name, OBJPROP_TEXT)>=0 || (double)ObjectGetString(0, name, OBJPROP_TEXT)<=0)
      return((double)ObjectGetString(0, name, OBJPROP_TEXT));
   else
     {
      Print(name," 请输入数字");
      comment5("请输入数字");
      PlaySound("timeout.wav");
      return(0);
     }
  }

//获取文本后转换成 bool 型
bool otxtb(const string name)
  {
   if((int)ObjectGetString(0, name, OBJPROP_TEXT)==0)
      return(false);
   if((int)ObjectGetString(0, name, OBJPROP_TEXT)==1)
      return(true);

   Print("请输入数字1 true  或0 false");
   comment5("请输入数字1 true  或0 false");
   PlaySound("timeout.wav");
   return(false);

  }

//设置悬停提示
void otip(const string name, const string tooltip) {ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip);}
//设置字体
void oft(const string name, const string font) {ObjectSetString(0, name, OBJPROP_FONT, font);}
//设置字体大小
void ofs(const string name, const int fontsize) {ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontsize); }
//获取坐标x
int ox(const string name) {return((int)ObjectGetInteger(0, name, OBJPROP_XDISTANCE));}
//获取坐标y
int oy(const string name) {return((int)ObjectGetInteger(0, name, OBJPROP_YDISTANCE));}
//设置背景颜色
void obg(const string name, const color o_color) { ObjectSetInteger(0, name, OBJPROP_BGCOLOR, o_color);}
//设置开关状态颜色
void obb(const string name, const bool off) {ObjectSetInteger(0, name, OBJPROP_BGCOLOR, (off) ? c1 : c0);}
//返回字符√×
string bx(const bool off) {return((off) ? "√" : "×");}
//逻辑启用√×
string bxx(const string name, const bool off)
  {
   ObjectSetInteger(0, name, OBJPROP_BGCOLOR, (off) ? cr : c0);
   ObjectSetString(0, name, OBJPROP_TEXT, (off) ? "启用√" : "启用×");
   return((off) ? "启用√" : "启用×");
  }
//设置边框颜色
void obk(const string name, const color o_color) {ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, o_color);}
//设置颜色
void oclr(const string name, const color o_color) {ObjectSetInteger(0, name, OBJPROP_COLOR, o_color);}
//设置宽度
void ow(const string name, const double xsize) {ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)xsize);}
//设置高度
void oh(const string name, const double ysize) {ObjectSetInteger(0, name, OBJPROP_YSIZE, (int)ysize);}
//获取宽度
int ow(const string name) {return((int)ObjectGetInteger(0, name, OBJPROP_XSIZE));}
//获取高度
int oh(const string name) {return((int)ObjectGetInteger(0, name, OBJPROP_YSIZE));}
//靠左显示
void ol(const string name) {ObjectSetInteger(0, name, OBJPROP_ALIGN, ALIGN_LEFT);}
//删除对象
void del(const string name) {ObjectsDeleteAll(0, name);}
//字符串长度
int l(const string name) {return(StringLen(name));}
//字符串查找
bool  f(const string name, const string sub)
  {
   if(StringFind(name, sub, 0) > -1) //从起始位置搜索子串.返回位置0.
      return(true);
   else
      return(false);
  }
//
string   sub(const string txt, const int start_pos, const int length = 0) {return(StringSubstr(txt, start_pos, length));}
//对象查找
bool  of(const string name)
  {
   if(ObjectFind(0, name) == 0) //找到对象
      return(true);
   else
      return(false);
  }
//end

//+------------------------------------------------------------------+
