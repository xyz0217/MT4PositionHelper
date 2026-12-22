//
//bool B32[10];
//
//void OnInit32()
//  {
//   if(!B[32])
//      return;
//  }
////+------------------------------------------------------------------+
//void  OnTick32()
//  {
//  }
////+------------------------------------------------------------------+
//void OCE32(const int id, const long & lparam, const double & dparam, const string & sparam)
//  {
//   if(!B[32])
//      return;
//   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
//     {
//      string p2 = p + "32_";
//      if(sparam == p2 + "00")
//        {
//        }
//     }
//  }
//系统显示32
void menu32()
  {
   int inx = 32;
   string p2 = p + "32_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double h = gh, w = 12,  x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "32 账户信息", "账户与商品信息", x + d(h), y, w - h, h);
   y += d(h);
   xm(32);
   Edit(B[inx], p2 + "00", AccountInfoString(ACCOUNT_SERVER), "服务器名称", x, y, w, h);
   y += d(h);
//--- 模拟，竞赛或真实账户
   ENUM_ACCOUNT_TRADE_MODE account_type = (ENUM_ACCOUNT_TRADE_MODE)AccountInfoInteger(ACCOUNT_TRADE_MODE);
//--- 现在将枚举的值转换为一个可理解的形式
   string trade_mode;
   switch(account_type)
     {
      case  ACCOUNT_TRADE_MODE_DEMO:
         trade_mode = "模拟账户";
         break;
      case  ACCOUNT_TRADE_MODE_CONTEST:
         trade_mode = "竞赛账户";
         break;
      default:
         trade_mode = "真实账户";
         break;
     }
   Edit(B[inx], p2 + "01", trade_mode, "32 账户类型", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "02", "杠杆" + DoubleToString(AccountInfoInteger(ACCOUNT_LEVERAGE), 0), "杠杆", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "022", "保证金停用 " + DoubleToString(AccountInfoDouble(ACCOUNT_MARGIN_SO_SO), 0) + "%", "保证金停用水平", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "03", "小数点位数 " + DoubleToString(SymbolInfoInteger(Symbol(), SYMBOL_DIGITS), 0) + " 位", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "04", "点差 " + DoubleToString(SymbolInfoInteger(Symbol(), SYMBOL_SPREAD), 0) + " 点", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "05", "点值 " + DoubleToString(SymbolInfoDouble(NULL,  SYMBOL_TRADE_TICK_VALUE), 2) + " " + usd, "", x, y, w, h);
   y += d(h);
   if(AccountInfoDouble(ACCOUNT_EQUITY) > 0)//注意:净值必须>0,否则报错不能除以0.
      s = "仓位:" + DoubleToString(AccountInfoDouble(ACCOUNT_MARGIN) / AccountInfoDouble(ACCOUNT_EQUITY) * 100, 0) + "%"; //已用保证金除以净值/100变成整数
   else
      s = "净值为0";
   Edit(B[inx], p2 + "06", s, "", x, y, w, h);
   y += d(h);
   s = "1手 " + DoubleToString(AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1), 2) + " " + usd; //存款货币
   Edit(B[inx], p2 + "07", s, "", x, y, w, h);
   y += d(h);
   if((AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1)) > 0)
      s = "最大" + ds2(AccountInfoDouble(ACCOUNT_EQUITY) / (AccountInfoDouble(ACCOUNT_MARGIN_FREE) - AccountFreeMarginCheck(Symbol(), OP_BUY, 1))) + "手";
   else
      s = "此商品无法计算";
   Edit(B[inx], p2 + "08",  s, "比特币无法计算", x, y, w, h);
  }
//+------------------------------------------------------------------+
