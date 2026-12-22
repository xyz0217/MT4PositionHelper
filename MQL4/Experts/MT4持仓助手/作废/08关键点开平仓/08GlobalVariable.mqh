//全局变量
string s08syname = ""; //货币名
bool bsymoff;//打开菜单选取商品名开关
bool bTFoff;//时间框架选取开关
bool b08warn0;//提醒菜单开关
int bview08b = false;//窗口收缩
//
int  i08symi;//货币名序号
ENUM_TIMEFRAMES  i08TF;//时间框架
int  i08redo;//重复次数
int  i08lag;//滞后次数
int  i08gaptime;//间隔分钟
int  i08gaplevel;//间隔点数
int  i08short;//接近距离
int  i08dayu = 2;//大于小于
bool b08viewline;//显示线
bool b08start;//启动
bool b08bs;//买卖
bool b08oc;//开仓平仓
bool b08redo;//重复做
bool b08lag;//滞后
bool b08warn1;//弹窗提醒
bool b08warn2;//邮件提醒
bool b08warn3;//推送提醒
int i08滞后次数;
int i08重复次数;

//初始化
void OnInit08()
  {
   i08symi = (int)GlobalVariableGet("i08symi");
   if((i08symi == 0 && s08syname == "") || i08symi != getsymi(s08syname))
     {
      s08syname = Symbol();
      i08symi = getsymi(Symbol());
     }
   i08symi = (int)GlobalVariableGet("i08symi");
   i08TF = (ENUM_TIMEFRAMES)GlobalVariableGet("i08TF");
   i08redo = (int)GlobalVariableGet("i08redo");
   i08lag = (int)GlobalVariableGet("i08lag");
   i08gaptime = (int)GlobalVariableGet("i08gaptime");
   i08gaplevel = (int)GlobalVariableGet("i08gaplevel");
   i08short = (int)GlobalVariableGet("i08short");
   i08dayu = (int)GlobalVariableGet("i08dayu");
//
   b08viewline = GlobalVariableGet("b08viewline");
   b08start = GlobalVariableGet("b08start");
   b08bs = GlobalVariableGet("b08bs");
   b08oc = GlobalVariableGet("b08oc");
   b08redo = GlobalVariableGet("b08redo");
   b08lag = GlobalVariableGet("b08lag");
   b08warn1 = GlobalVariableGet("b08warn1");
   b08warn2 = GlobalVariableGet("b08warn2");
   b08warn3 = GlobalVariableGet("b08warn3");
   滞后clr();
   重复clr();
  }
//反初始化
void OnDeinit08()
  {
   GlobalVariableSet("i08TF", i08TF);
   GlobalVariableSet("i08symi", i08symi);
   GlobalVariableSet("i08redo", i08redo);
   GlobalVariableSet("i08lag", i08lag);
   GlobalVariableSet("i08gaptime", i08gaptime);
   GlobalVariableSet("i08gaplevel", i08gaplevel);
   GlobalVariableSet("i08short", i08short);
   GlobalVariableSet("i08dayu", i08dayu);
//
   GlobalVariableSet("b08viewline", b08viewline);
   GlobalVariableSet("b08start", b08start);
   GlobalVariableSet("b08bs", b08bs);
   GlobalVariableSet("b08oc", b08oc);
   GlobalVariableSet("b08redo", b08redo);
   GlobalVariableSet("b08lag", b08lag);
   GlobalVariableSet("b08warn1", b08warn1);
   GlobalVariableSet("b08warn2", b08warn2);
   GlobalVariableSet("b08warn3", b08warn3);
  }
//