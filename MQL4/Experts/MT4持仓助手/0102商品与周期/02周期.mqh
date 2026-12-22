//TF[tfi]   TF_view[tfi] TFToStr(TF[tfi])="D1" StrToTF("D1")TFToStr()当前
ENUM_TIMEFRAMES TF[10] = {PERIOD_CURRENT, PERIOD_M1, PERIOD_M5, PERIOD_M15, PERIOD_M30, PERIOD_H1, PERIOD_H4, PERIOD_D1, PERIOD_W1, PERIOD_MN1};
string TF_tip[10] = {"当前", "1 分钟图", "5 分钟图", "15 分钟图", "30 分钟图", "1 小时图", "4 小时图", "日线图", "周线图", "月线图"};
string TF_view[10] = {"当前", "M1", "M5", "M15", "M30", "H1", "H4", "D1", "W1", "MN"};
int tfi;//时间框架序号
//主菜单按钮事件
void OCE02(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[2])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      string p2 = p  + "02_";
      if(StringFind(sparam, p2, 0) == 0)//选中周期
        {
         for(int i = 0; i <= 9; i++)//
           {
            p2 = p  + "02_" + its(i);
            if(sparam == p2)
              {
               //TF[tfi] = TF[i];
               tfi = i;
               GlobalVariableSet(p + "i40TF", TF[tfi]);//用于配套指标
               if(b15开仓周期开关)
                 {
                  s15edit2[1] = TFToStr(TF[tfi]);
                  otxt(p + "15_开仓周期", s15edit2[1]);
                  b15开仓周期开关 = false;
                  B[2] = false;
                  menu02();//隐藏周期子菜单
                  return;
                 }
               if(b15止损周期开关)
                 {
                  s15edit3[1] = TFToStr(TF[tfi]);
                  otxt(p + "15_止损周期", s15edit3[1]);
                  b15止损周期开关 = false;
                  B[2] = false;//关闭
                  menu02();//隐藏周期子菜单
                  return;
                 }
               if(b15止盈周期开关)
                 {
                  s15edit4[1] = TFToStr(TF[tfi]);
                  otxt(p + "15_止盈周期", s15edit4[1]);
                  b15止盈周期开关 = false;
                  B[2] = false;
                  menu02();//隐藏周期子菜单
                  return;
                 }
               if(a35止损周期修改)
                 {
                  a35txt[4] = TFToStr(TF[tfi]);
                  otxt(p + "35_周期", a35txt[4]);
                  B[2] = a35止损周期修改 = false; //关闭开关
                  menu02();//隐藏周期子菜单
                  return;
                 }
               otxt(p  + "m02",TF_view[i]); //设置主菜单周期文字
               otxt(p + "07_tf", TF_view[i]);
               otxt(p + "40_tf", TF_view[i]);
               B[2] = false;
               menu02();//隐藏周期子菜单
               return;
              }
           }
        }
     }
  }
//周期
void menu02()
  {
   int inx = 2;
   string p2 = p  + "02_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 1.5, h = gh, x = X[inx], y = Y[inx];
   Edit(B[inx], p2 + "m", "§", "可拖动",  x, y, w, h);
   for(int i = 0; i < 10; i++)
     {
      x = x + d(w);
      w = 3;
      Edit(B[inx],  p2 + its(i), TF_view[i], TF_tip[i], x, y, w, h);
     }
   x = x + d(w);
   Edit(B[inx], p2 + "m2", "§", "可拖动",  x, y, 1.5, h);
   x -= d(h);
   y -= d(h);
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   xm(2);
   obg(p2 + "m2", clrm);
  }
//获取货币对应的序号
int getsymi(string symf = NULL)
  {
   if(symf == NULL)
      symf = Symbol();
   for(int i = 0; i < SymbolsTotal(false); i++)
     {
      if(symf == SymbolName(i, false))
         return(i);
     }
   return(0);
  }
//周期转换成字符
string  TFToStr(ENUM_TIMEFRAMES period = PERIOD_CURRENT, const bool tf0 = true)
  {
   if(period == PERIOD_CURRENT)
     {
      if(tf0)
         return("当前");
      else
         period = (ENUM_TIMEFRAMES)Period();
     }
//period = (ENUM_TIMEFRAMES)Period();
   if(period == PERIOD_M1)
      return("M1");
   if(period == PERIOD_M5)
      return("M5");
   if(period == PERIOD_M15)
      return("M15");
   if(period == PERIOD_M30)
      return("M30");
   if(period == PERIOD_H1)
      return("H1");
   if(period == PERIOD_H4)
      return("H4");
   if(period == PERIOD_D1)
      return("D1");
   if(period == PERIOD_W1)
      return("W1");
   if(period == PERIOD_MN1)
      return("MN");
   return("");
  }
//字符转换成周期
ENUM_TIMEFRAMES StrToTF(const string txt, const bool tf0 = true)
  {
   if(txt == "当前")
     {
      if(tf0)
         return(PERIOD_CURRENT);
      else
         return((ENUM_TIMEFRAMES)Period());
     }
   if(txt == "M1")
      return(PERIOD_M1);
   if(txt == "M5")
      return(PERIOD_M5);
   if(txt == "M15")
      return(PERIOD_M15);
   if(txt == "M30")
      return(PERIOD_M30);
   if(txt == "H1")
      return(PERIOD_H1);
   if(txt == "D1")
      return(PERIOD_D1);
   if(txt == "W1")
      return(PERIOD_W1);
   if(txt == "MN")
      return(PERIOD_MN1);
   return(0);
  }
//
