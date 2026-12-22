//缩放
color col_zt =  clrWhite;//字体白
color col_bgbk = clrWhite;//背景边框色
color col_bgbj = clrWhite;//背景色
color col_bk = clrWhite;//边框色
color col_m = C'36,43,51';//表头颜色
color col_bj = clrNONE;//背景色
color col_D =  clrNONE;//松开颜色
color col_E =  clrGray;//按下颜色
int bh;//边框高度
string n_mv1 = "mv1";
string n_mv2 = "mv2";
bool 交替开始;
int 松开j, 按下i;
int mySwap;
string dn_name;
double bgk, bgkuan1, bgkuan2; //背景宽
bool view_mv; //显示与移动显示开关
bool temview;
#define kjzs 18 //主菜单数量
#include "menu14.mqh"
#include "menu14_mv.mqh"
#include "14快捷面板函数.mqh"
double pyl;
bool b5[kjzs];
int m_i[kjzs] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17};
//待办
//增加货币名切换
//增加点差 收线倒计时 成交量 振幅
//手数自动累加
//常用手数编辑开关按钮
void OnInit14()
  {
   //if(_UninitReason != REASON_CHARTCHANGE)//排除周期图切换
      for(int i = 0; i < kjzs ; i++) //读取全局变量
        {
         b5[i] = (int)GlobalVariableGet("b5[" + is(i));//坐标
        }
  }
//反初始化
void OnDeinit14()
  {
   for(int i = 0; i < kjzs ; i++) //保存全局变量
     {
      GlobalVariableSet("b5[" + is(i), b5[i]);
     }
  }
//图表事件
void OCE14(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(id == CHARTEVENT_MOUSE_MOVE)//移动事件
     {
      if(B[14] && dragm(14, p  + "14_m", lparam, dparam, sparam))
        {
         menu14();
         
         return;
        }
      for(int i = 0; i < kjzs; i++)
        {
         string name = p + "14_" + is(i) + "_mv2";
         if(排序(name, lparam, dparam, sparam))
           {
            按下i = i;
            ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)dparam - pyy);
            name = p + "14_" + is(i) + "_mv1";
            ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)dparam - pyy);
            for(int j = 0; j < 12; j++)
              {
               name = p + "14_" + is(i) + "_" + is(j);
               ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)dparam - pyy);
               if(name == p + "5_14_4" || name == p + "5_14_5")
                  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)dparam - pyy + d(0.1 + 1.5));
              }
           }
        }
     }
   if(id == CHARTEVENT_CLICK)//鼠标松开按钮时触发 移动项
     {
    
      //move_name = "";//清空移动名
      if(交替开始)
        {
         for(int j = 0; j < kjzs; j++)
           {
            if(!交替开始)
               return;
            if(j == 按下i)
               continue;
            string name = p + "14_" + is(j) + "_mv2";
            if(交替开始 && 交替(j, name, lparam, dparam))
              {
               交换ij(按下i, 松开j);
               menu14_mv();
              }
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam == p  + "14_x")//关闭按钮
        {
         B[14] = false;
         menu14();
         return;
        }
      if(sparam == p + "14_" + "mv") //如果是菜单项
        {
         view_mv = !view_mv;
         if(view_mv)
            ObjectSetInteger(0, p + "14_" + "bg", OBJPROP_XSIZE, d(bgkuan2));
         else
            ObjectSetInteger(0, p + "14_" + "bg", OBJPROP_XSIZE, d(bgkuan1));
         if(view_mv)
            menu14_mv();
         else
           {
            ObjectsDeleteAll(0, p + "14_");
            menu5();
           }
        }
      string name;
      for(int i = 0; i < kjzs; i++)
        {
         name = p + "14_" + is(i) + "_mv1";
         if(sparam == name) //如果是菜单项
           {
            b5[i] = !b5[i];
            menu14_mv();
            if(b5[i])
               otxt(name, "显");
            else
               otxt(name, "隐");
           }
        }
     }
  }

//+------------------------------------------------------------------+
