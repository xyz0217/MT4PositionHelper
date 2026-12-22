//主菜单按钮事件
#define m2zs 4 //主菜单2总数
#define menu2_zs 10 //主菜单数量
int X2[m2zs], Y2[m2zs];//子菜单坐标序列//定义数组
bool B2[m2zs]; //主菜单开关序列+
#include "19网页颜色选项卡.mqh"
#include "20状态栏.mqh"
//+------------------------------------------------------------------+
void OnInitmm2()
  {
   for(int i = 0; i < m2zs ; i++) //读取全局变量
     {
      X2[i] = (int)GlobalVariableGet("X2" + is(i));//坐标
      Y2[i] = (int)GlobalVariableGet("Y2" + is(i));
      B2[i] = GlobalVariableGet("B2" + is(i));//读取全局变量
     }
  }
//反初始化保存全局变量
void OnDeinitmm2()
  {
   for(int i = 0; i < m2zs ; i++) //保存全局变量
     {
      GlobalVariableSet("X2" + is(i), X2[i]);
      GlobalVariableSet("Y2" + is(i), Y2[i]);
      GlobalVariableSet("B2" + is(i), B2[i]);//开关逻辑
     }
  }
//主菜单2绘制
void Mainmenu2()
  {

  }
//+------------------------------------------------------------------+
//菜单2的拖动,主功能函数
bool dragm2(int i, string o_name, const long &lparam, const double &dparam, const string sparam)
  {
   int o_w = (int)ObjectGetInteger(0, o_name, OBJPROP_XSIZE);
   if(!mo_drag)
     {
      int o_x = (int)ObjectGetInteger(0, o_name, OBJPROP_XDISTANCE);
      int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
      int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
      if((lparam > o_x  && lparam  < o_x + o_w) && (dparam > o_y  && dparam  < o_y + o_h))
        {
         ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, false);//关闭滚动背景图表
         if(sparam == "1" && mo_drag == false)
           {
            pyx = (int)lparam - X2[i];
            pyy = (int)dparam - Y2[i];
            mo_drag = true;
            mo_name = o_name;
           }
        }
     }
   if(mo_drag && sparam == "1")
     {
      if(mo_name == o_name) //这一步必须要有,不能与上边组合
        {
         X2[i] = (int)lparam - pyx;
         Y2[i] = (int)dparam - pyy;
         int chart_w = (int)ChartGetInteger(0, CHART_WIDTH_IN_PIXELS, 0); //图表窗口宽
         int chart_h = (int)ChartGetInteger(0, CHART_HEIGHT_IN_PIXELS, 0); //图表窗口高
         if(X2[i] < 0)
            X2[i] = 0;
         if(Y2[i] < 0)
            Y2[i] = 0;
         if(X2[i] > chart_w - o_w)
            X2[i] = chart_w - o_w;
         if(Y2[i] > chart_h - d(gh))
            Y2[i] = chart_h - d(gh);
         return(true);
        }
     }
   else
     {
      mo_drag = false;
      mo_name = "";
      ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, true);//关闭滚动背景图表
      return(false);
     }
   return(false);
  }
//+------------------------------------------------------------------+
void mainmenuclr2()
  {
   for(int i = 1; i < m2zs; i++)
     {
      n = p  + is(i);
      if(B2[i])
         ObjectSetInteger(0, n, OBJPROP_BGCOLOR, clr1);//
      else
         ObjectSetInteger(0, n, OBJPROP_BGCOLOR, clr0);//
     }
  }
//+------------------------------------------------------------------+
