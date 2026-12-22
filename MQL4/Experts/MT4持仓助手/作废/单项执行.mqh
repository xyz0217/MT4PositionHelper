//单项执行
#define  zs9 2 //总数
bool B16[zs9]; //单项开关
bool 单项多空[zs9];
int 重复累计[zs9];
int 重复次数[zs9];
int 间隔分钟[zs9];

datetime 时间限制[zs9];
int 时间框架 = NULL, PERIOD_CURRENT;
string 商品名 = NULL;
//初始化
void OnInit16()
  {
   间隔分钟[0] = 1;
   重复次数[0] = 2;
  }
//图表事件单击对象
void OCE单项执行(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == G + "16_0")
        {
         viewbool16(sparam, 0);
        }
     }
  }
  
  //单项执行16
void menu16()
  {
   int inx = 16;
   string G2 = G + "16_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, G2);
      return;
     }
   Gwidth = d(G_zt * 9);//宽度字体的3倍
   Gheight = d(G_zt * 2);//高度 字体的1.5倍
   string txt[] = {"创新高开仓", "ZZ波段开仓", "分型波段开仓", " ", " ", " ", " ", " ", " "};
   egEditOut(B[inx], G2 + "m", "单项执行", "可拖动\n" + G2 + "m", X[inx], Y[inx], d(G_zt * 7), Gheight, G_zt, true, false,  clrm); //标题不可编辑,可移动
   egEditOut(B[inx],  G2 + "x", "r", "关闭\n" + G2 + "x", X[inx] + d(G_zt * 7), Y[inx],  Gheight, Gheight, G_zt, true, false,  clrm, "Webdings"); //Wingdings
   for(int i = 0; i < 9 ; i++)
     {
      string name = G2 + IntegerToString(i);
      egEditOut(B[inx], name, txt[i], txt[i] + "\n" + name, X[inx] + Gwidth * 0, Y[inx] + Gheight * (i + 1), Gwidth, Gheight, G_zt,true, false,  clr0);
     }
  }
//OnTick()
void 创新高开仓()
  {
   if(!B16[0])
      return;
   if(重复次数[0] <= 0)
      return;
   if(TimeLocal() < 时间限制[0])
      return;
   if(单项多空[0] && iHigh(商品名, 时间框架, 0) > iHigh(商品名, 时间框架, iHighest(商品名, 时间框架, MODE_HIGH, 12, 1)))
     {
      累加();
      Print("创新高执行多单");
      //执行多单开仓
     }
   if(!单项多空[0] && iLow(商品名, 时间框架, 0) < iLow(商品名, 时间框架, iLowest(商品名, 时间框架, MODE_LOW, 12, 1)))
     {
      累加();
      Print("创新低执行空单");
      //执行空单开仓
     }
  }
//累计
void 累加()
  {
   时间限制[0] = TimeLocal() + (60 * 间隔分钟[0]);//时间限制2分钟不重复.
   重复次数[0]--;
   重复累计[0]++;
   Print(时间限制[0], "时间限制2重复次数", 重复次数[0]);
  }
//开关状态与改变颜色 单项执行
void viewbool16(string sparam, int i)
  {
   B16[i] = !B16[i];
   GlobalVariableSet("B16" + IntegerToString(i), B16[i]); //保存全局变量
   if(!B16[i])
      ObjectSetInteger(0, sparam, OBJPROP_BGCOLOR, clr0);//离开颜色
   else
      ObjectSetInteger(0, sparam, OBJPROP_BGCOLOR, clr1);//内颜色
   return;
  }
//
void ZZ波段开仓()
  {
   if(!B16[1])
      return;
   if(重复次数[1] <= 0)
      return;
   if(TimeLocal() < 时间限制[1])
      return;
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   double zz0 = GetZZ0(0, G_TF, 12) ;
   double zz1 = GetZZ0(1, G_TF, 12) ;
   double zz2 = GetZZ0(2, G_TF, 12) ;
   if(GetZZ0(0, G_TF, 12) > zz1) //当前多
     {
      if(through(zz2))
         Print("穿越前高");
      else
         if(through(zz1))
            Print("穿越前低");
     }
   else
     {
      if(through(zz1))
         Print("穿越前高");
      else
         if(through(zz2))
            Print("穿越前低");
     }
   if(单项多空[1] && iHigh(商品名, 时间框架, 0) > iHigh(商品名, 时间框架, iHighest(商品名, 时间框架, MODE_HIGH, 12, 1)))
     {
      累加();
      Print("创新高执行多单");
      //执行多单开仓
     }
   if(!单项多空[0] && iLow(商品名, 时间框架, 0) < iLow(商品名, 时间框架, iLowest(商品名, 时间框架, MODE_LOW, 12, 1)))
     {
      累加();
      Print("创新低执行空单");
      //执行空单开仓
     }
  }
//end

//+------------------------------------------------------------------+
