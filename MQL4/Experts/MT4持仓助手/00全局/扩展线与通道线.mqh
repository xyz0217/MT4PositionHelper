//Fibo(true,"FiboLevels",t1,p1,t2,p2);
void Fibo(const bool            view = true,             //显示隐藏
          const string          name = "FiboLevels", // 对象名称
          datetime              time1 = 0,         // 第一个点的时间
          double                price1 = 0,        // 第一个点的价格
          datetime              time2 = 0,         // 第二个点的时间
          double                price2 = 0,        // 第二个点的价格
          const color           clr = clrRed,      // 对象颜色
          const ENUM_LINE_STYLE style = STYLE_SOLID, // 对象线的风格
          const int             width = 1,         // 对象线的宽度
          const bool            selection = true,  // 突出移动
          const bool            ray_left = false,  // 对象持续向左
          const bool            ray_right = false, // 对象持续向右
          const bool            hidden = true,     // 隐藏在对象列表
          const bool            back = false,      // 在背景中
          const int             sub_window = 0,    // 子窗口指数
          const long            z_order = 0)       // 鼠标单击优先
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectMove(0, name, 0, time1, price1);
      ObjectMove(0, name, 1, time2, price2);
     }
   else
     {
      ObjectCreate(0, name, OBJ_FIBO, sub_window, time1, price1, time2, price2);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_RAY_LEFT, ray_left);
      ObjectSetInteger(0, name, OBJPROP_RAY_RIGHT, ray_right);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
      ObjectSetInteger(0, name, OBJPROP_LEVELS, 6);//水平线数量
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 0, 0.382);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 1, 0.618);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 2, 1.618);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 3, -0.618);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 4, 0.81);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 5, 0.236);
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 0, "0.382");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 1, "0.618");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 2, "1.618");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 3, "-0.618");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 4, "0.81");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 5, "0.236");
     }
  }
//扩展线 EXPANSION(true,"FiboExpansion",t1,j1,t2,j2,t3,j3);
void Expansion(const bool            view = true,             //显示隐藏
               const string          name = "FiboExpansion", // 通道的名称
               datetime              time1 = 0,            // 第一个点的时间
               double                price1 = 0,           // 第一个点的价格
               datetime              time2 = 0,            // 第二个点的时间
               double                price2 = 0,           // 第二个点的价格
               datetime              time3 = 0,            // 第三个点的时间
               double                price3 = 0,           // 第三个点的价格
               const color           clr = clrRed,         // 对象颜色
               const ENUM_LINE_STYLE style = STYLE_SOLID,  // 线的风格
               const int             width = 0,            // 线的宽度
               const bool            selection = true,     // 突出移动
               const bool            ray_left = false,     // 对象延续向左
               const bool            ray_right = false,    // 对象延续向右
               const bool            hidden = true,        // 隐藏在对象列表
               const bool            back = false,         // 在背景中
               const int             sub_window = 0,       // 子窗口指数
               const long            z_order = 0)          // 鼠标单击优先
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectMove(0, name, 0, time1, price1);
      ObjectMove(0, name, 1, time2, price2);
      ObjectMove(0, name, 2, time3, price3);
     }
   else
     {
      ObjectCreate(0, name, OBJ_EXPANSION, sub_window, time1, price1, time2, price2, time3, price3);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_RAY_LEFT, ray_left);
      ObjectSetInteger(0, name, OBJPROP_RAY_RIGHT, ray_right);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
      ObjectSetInteger(0, name, OBJPROP_LEVELS, 6);//水平线数量
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 0, 0.618);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 1, 1.000);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 2, 1.618);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 3, -0.618);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 4, -1);
      ObjectSetDouble(0, name, OBJPROP_LEVELVALUE, 5, -0.382);
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 0, "0.618");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 1, "1.000");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 2, "1.618");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 3, "-0.618");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 4, "-1.000");
      ObjectSetString(0, name, OBJPROP_LEVELTEXT, 5, "-0.382");
     }
  }
//标准偏差通道 StdDevChannel(true,"Channel",0,0);
void StdDevChannel(const bool            view = true,             //显示隐藏
                   const string          name = "Channel",  // 通道的名称
                   datetime              time1 = 0,         // 第一个点的时间
                   datetime              time2 = 0,         // 第二个点的时间
                   const double          deviation = 1.0,   // 偏差
                   const color           clr = clrAquamarine,      // 通道颜色
                   const ENUM_LINE_STYLE style = STYLE_SOLID, // 通道线的风格
                   const int             width = 1,         // 通道线的宽度
                   const bool            fill = false,      // 填充通道颜色
                   const bool            selection = true,  // 突出移动
                   const bool            ray_left = false,  // 通道延续向左
                   const bool            ray_right = true, // 通道延续向右
                   const bool            hidden = true,     // 隐藏在对象列表
                   const bool            back = false,      // 在背景中
                   const int             sub_window = 0,    // 子窗口指数
                   const long            z_order = 0)       // 鼠标单击优先
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectMove(0, name, 0, time1, 0);
      ObjectMove(0, name, 1, time2, 0);
     }
   else
     {
      ObjectCreate(0, name, OBJ_STDDEVCHANNEL, sub_window, time1, 0, time2, 0);
      ObjectSetDouble(0, name, OBJPROP_DEVIATION, deviation);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_FILL, fill);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_RAY_LEFT, ray_left);
      ObjectSetInteger(0, name, OBJPROP_RAY_RIGHT, ray_right);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
     }
  }
//线性回归通道  Regression(true,"Regression",0,0);                                   |
void Regression(const bool            view = true,             //显示隐藏
                const string          name = "Regression", // 通道名称
                datetime              time1 = 0,         // 第一个点的时间
                datetime              time2 = 0,         // 第二个点的时间
                const color           clr = clrOrange,      // 通道的颜色
                const ENUM_LINE_STYLE style = STYLE_SOLID, // 通道线的风格
                const int             width = 1,         // 通道线的宽度
                const bool            fill = false,      // 填充通道颜色
                const bool            back = false,      // 在背景中
                const bool            selection = true,  // 突出移动
                const bool            ray_left = false,  // 通道延续到向左
                const bool            ray_right = true, // 通道延续到向右
                const bool            hidden = true,     // 隐藏在对象列表
                const int             sub_window = 0,    // 子窗口指数
                const long            z_order = 0)       // 鼠标单击优先
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectMove(0, name, 0, time1, 0);
      ObjectMove(0, name, 1, time2, 0);
     }
   else
     {
      ObjectCreate(0, name, OBJ_REGRESSION, sub_window, time1, 0, time2, 0);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_FILL, fill);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_RAY_LEFT, ray_left);
      ObjectSetInteger(0, name, OBJPROP_RAY_RIGHT, ray_right);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
     }
  }
//等距通道 Channel(true,t1,j1,t2,j2,t3,j3);
void Channel(const bool            view = true,
             const string          name = "Channel",  // 通道的名称
             const string          text = "Text",      //编辑内容
             const string          tooltip = "",       //编辑内容
             datetime              time1 = 0,         // 第一个点的时间
             double                price1 = 0,        //第一个点的价格
             datetime              time2 = 0,         // 第二个点的时间
             double                price2 = 0,        // 第二个点的价格
             datetime              time3 = 0,         //第三个点的时间
             double                price3 = 0,        // 第三个点的价格
             const color           clr = clrRed,      // 通道的颜色
             const ENUM_LINE_STYLE style = STYLE_SOLID, // 通道线的风格
             const int             width = 1,         // 通道线的宽度
             const bool            fill = false,      // 填充通道颜色
             const bool            back = false,      // 在背景中
             const bool            selection = true,  // 突出移动
             const bool            ray_left = false,  // 通道延续向左
             const bool            ray_right = false, // 通道延续向右
             const bool            hidden = true,     // 隐藏在对象列表
             const int             sub_window = 0,    // 子窗口指数
             const long            z_order = 0)       // 鼠标单击优先
  {
   if(!view)//隐藏
     {
      ObjectDelete(0, name);
      return;
     }
   if(ObjectFind(0, name) > -1)//找到则移动
     {
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectMove(0, name, 0, time1, price1);
      ObjectMove(0, name, 1, time1, price1);
      ObjectMove(0, name, 2, time1, price1);
      return;
     }
   ObjectCreate(0, name, OBJ_CHANNEL, sub_window, time1, price1, time2, price2, time3, price3);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(0, name, OBJPROP_STYLE, style);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
   ObjectSetInteger(0, name, OBJPROP_FILL, fill);
   ObjectSetInteger(0, name, OBJPROP_BACK, back);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
   ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
   ObjectSetInteger(0, name, OBJPROP_RAY_LEFT, ray_left);
   ObjectSetInteger(0, name, OBJPROP_RAY_RIGHT, ray_right);
   ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);
   ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
  }
//
