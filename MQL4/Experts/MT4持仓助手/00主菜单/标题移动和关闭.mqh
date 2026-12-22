//临时变量
double pyx, pyy;//拖动偏移量
bool mo_drag;//拖动中
string mo_name;//拖动的对象名
//移动与关闭
void OCE_move_close(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_CLICK)//不要也行
     {
      ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, true);//
      ChartSetInteger(0, CHART_DRAG_TRADE_LEVELS, 0, true); //
     }
   if(id == CHARTEVENT_MOUSE_MOVE)//移动事件
     {
      for(int i = 1; i < mzs; i++)
        {
         if(B[i])
           {
            string name = p  + its(i) + "_m";
            if(dragm(i, name, lparam, dparam, sparam))
              {
               menu(i);
               return;
              }
           }
        }
      if(B[02] && dragm(02, p  + "02_m2", lparam, dparam, sparam))
        {
         menu02();//周期
         return;
        }
      if(sparam != "1")//关闭按钮变色
        {
         for(int i = 1; i < mzs; i++)
           {
            if(B[i])
               RedClose(p  + its(i) + "_x", lparam, dparam, sparam);
           }
        }
      if(dragm(0, p  + "m", lparam, dparam, sparam))//主菜单
        {
         Mainmenu();
         return;
        }
      if(B[0] && dragm(0, p  + "m2", lparam, dparam, sparam))//主菜单
        {
         Mainmenu();
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      for(int i = 1; i < mzs; i++)//关闭按钮
        {
         if(B[i])
           {
            string name = p  + its(i) + "_x";
            if(sparam == name)
              {
               B[i] = false;
               menu(i);
               obg(p + "m" + its(i), c0); //恢复主菜单颜色
              // Print("标记1");
               return;
              }
           }
        }
      if(sparam == p  + "zoom") //显示隐藏
        {
         B[0] = !B[0];//显示/隐藏
         Mainmenu();//不管单击还是移动,都redraw_submenu
         return;
        }
      //主菜单
      if(sparam == p  + "c+")//改变颜色
        {
         Carr_i++;
         if(Carr_i > 7)
            Carr_i = 0;
         c0 = C0[Carr_i];
         c1 = C1[Carr_i];
         clrm = C1[Carr_i];
         redraw_submenu();
         Draw_button0();
         Draw_button_zhu();   //绘主菜单图
         Draw_button();   //1绘图
         Draw_button2();   //2绘主菜单图
         Draw_button3();   //3绘主菜单图
         Draw_button4();   //4绘主菜单图
         Draw_button5();   //5绘主菜单图
         Draw_button6();   //5绘主菜单图
         return;
        }
      if(sparam == p  + "c-")//改变颜色
        {
         Carr_i--;
         if(Carr_i < 0)
            Carr_i = 7;
         c0 = C0[Carr_i];
         c1 = C1[Carr_i];
         clrm = C1[Carr_i];
         redraw_submenu();
         Draw_button0();
         Draw_button_zhu();   //绘主菜单图
         Draw_button();   //1绘图
         Draw_button2();   //2绘主菜单图
         Draw_button3();   //3绘主菜单图
         Draw_button4();   //4绘主菜单图
         Draw_button5();   //5绘主菜单图
         Draw_button6();   //5绘主菜单图
         return;
        }
      if(sparam == p  + "f+")//缩放按钮
        {
         G_zt += 1;
         redraw_submenu();
         return;
        }
      if(sparam == p  + "f-")
        {
         G_zt -= 1;
         if(G_zt < 5)
            G_zt = 5;
         redraw_submenu();
         return;
        }
     }
  }


//子菜单的dragm,主功能函数
bool dragm(int i, string o_name, const long &lparam, const double &dparam, const string sparam)
  {
   int o_w = (int)ObjectGetInteger(0, o_name, OBJPROP_XSIZE);//下边防止越界
   if(!mo_drag)
     {
      int o_x = (int)ObjectGetInteger(0, o_name, OBJPROP_XDISTANCE);
      int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
      int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
      if((lparam > o_x  && lparam  < o_x + o_w) && (dparam > o_y  && dparam  < o_y + o_h))
        {
         ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, false);//禁止滚动背景图表
         ChartSetInteger(0, CHART_DRAG_TRADE_LEVELS, 0, false);//禁止拖动订单
         if(sparam == "1" && mo_drag == false)
           {
            pyx = (int)lparam - X[i];
            pyy = (int)dparam - Y[i];
            mo_drag = true;
            mo_name = o_name;
           }
        }
      else
         if(!mo_drag && sparam == "1")
           {
            ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, true);//恢复
            ChartSetInteger(0, CHART_DRAG_TRADE_LEVELS, 0, true); //
           }
     }
   if(mo_drag && sparam == "1")
     {
      if(mo_name == o_name) //这一步必须要有,不能与上边组合
        {
         X[i] = (int)lparam - pyx;
         Y[i] = (int)dparam - pyy;
         int chart_w = (int)ChartGetInteger(0, CHART_WIDTH_IN_PIXELS, 0); //图表窗口宽
         int chart_h = (int)ChartGetInteger(0, CHART_HEIGHT_IN_PIXELS, 0); //图表窗口高
         if(X[i] < 0)
            X[i] = 0;
         if(Y[i] < 0)
            Y[i] = 0;
         if(X[i] > chart_w - o_w)
            X[i] = chart_w - o_w;
         if(Y[i] > chart_h - d(gh))
            Y[i] = chart_h - d(gh);
         return(true);
        }
     }
   else
     {
      mo_drag = false;
      mo_name = "";
      return(false);
     }
   return(false);
  }
//悬停指定对象名变色
void moclr(const string o_name, const  long lparam, const  double dparam, const  string sparam)
  {
   int o_x = (int)ObjectGetInteger(0, o_name, OBJPROP_XDISTANCE);
   int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
   int o_w = (int)ObjectGetInteger(0, o_name, OBJPROP_XSIZE);
   int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
   if((lparam > o_x  && lparam  < o_x + o_w) && (dparam > o_y  && dparam  < o_y + o_h))//位于按钮上颜色
     {
      if(sparam != "1")
        {
         ObjectSetInteger(0, o_name, OBJPROP_BGCOLOR, clrLightBlue);  //在内颜色
         ObjectSetInteger(0, o_name, OBJPROP_FONTSIZE, G_zt + 1);//字体方法
        }
      else
        {
         ObjectSetInteger(0, o_name, OBJPROP_BGCOLOR, clrLightCoral);  //按下颜色
         PlaySound("tick");
         return;
        }
     }
   else
     {
      ObjectSetInteger(0, o_name, OBJPROP_BGCOLOR, c0);  //离开颜色
      ObjectSetInteger(0, o_name, OBJPROP_FONTSIZE, G_zt);//恢复字体大小与颜色
     }
  }
//关闭按钮变红
void RedClose(string o_name, long lparam, double dparam, string sparam)
  {
   int o_x = (int)ObjectGetInteger(0, o_name, OBJPROP_XDISTANCE);
   int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
   int o_w = (int)ObjectGetInteger(0, o_name, OBJPROP_XSIZE);
   int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
   if((lparam > o_x  && lparam  < o_x + o_w) && (dparam > o_y  && dparam  < o_y + o_h))//位于按钮上颜色
     {
      if(sparam != "1")
        {
         ObjectSetInteger(0, o_name, OBJPROP_BGCOLOR, C'255,128,128');  //在内颜色
         ObjectSetInteger(0, o_name, OBJPROP_FONTSIZE, G_zt + 1);
        }
      else
        {
         ObjectSetInteger(0, o_name, OBJPROP_BGCOLOR, clrm);  //默认颜色
         return;
        }
     }
   else
     {
      ObjectSetInteger(0, o_name, OBJPROP_BGCOLOR, clrm);  //离开颜色
      ObjectSetInteger(0, o_name, OBJPROP_FONTSIZE, G_zt);
     }
  }
//+------------------------------------------------------------------+
//设置关闭缩放标题及按钮字体与颜色
void xm(int inf)
  {
   string p2 = p + its(inf) + "_";
   oft(p2 + "x", "Webdings");
   oft(p2 + "z", "Webdings");
   obg(p2 + "x", clrm);
//obg(p2 + "z", clrm);
   obg(p2 + "m", clrm);
  }
//+------------------------------------------------------------------+
