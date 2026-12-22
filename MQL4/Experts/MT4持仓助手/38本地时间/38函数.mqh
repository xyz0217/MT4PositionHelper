//显示下标
void a38显示下标(bool b_view = true)
  {
   if(!b_view)//删除返回
     {
      ObjectsDeleteAll(0, p + "38_bottom"); //删除指定对象
      return;
     }
   int i38h = 1;//间隔小时
   string txt, txt2;
   ObjectsDeleteAll(0, p + "38_bottom"); //先删除
   if(Period() > PERIOD_H4)//大于4小时不显示
      return;
   if(Period() == PERIOD_M1)
      i38h = 1;
   if(Period() == PERIOD_M5)
      i38h = 1;
   if(Period() == PERIOD_M15)
      i38h = 4;
   if(Period() == PERIOD_M30)
      i38h = 8;
   if(Period() == PERIOD_H1)
      i38h = 12;
   if(Period() == PERIOD_H4)
      i38h = 12;
   if(b38自定间隔)
      i38h = i38自定间隔H;
   datetime dt = timecha() + i38偏移H * PERIOD_H1 * 60; //1小时=60分钟60秒
   bars = (int)ChartGetInteger(0, CHART_VISIBLE_BARS);
   for(int i = 0; i < bars; i++)
     {
      if(TimeMinute(iTime(NULL, 0, i)) == 0)
        {
         if(MathMod(TimeHour(iTime(NULL, 0, i)), i38h) != 0)//余数 整除的意思
            continue;
         txt = TimeToString(iTime(NULL, 0, i) + dt, TIME_MINUTES);
         txt = StringSubstr(txt, 0, 2);
         txt2 = TimeToString(iTime(NULL, 0, i) + dt, TIME_DATE | TIME_MINUTES);
         Text(true, p + "38_bottom" + IntegerToString(i) + txt2, "|" + txt, "", iTime(NULL, 0, i), ChartPriceMin());
        }
     }
  }
//计算时差 参数为保存全局变量开关
datetime timecha(const bool setgv = false)
  {
   MqlDateTime time1, time2;//计算时差示例
   TimeToStruct(TimeCurrent(), time1);//当前服务器时间
   TimeToStruct(TimeLocal(), time2);  //当前本地时间
   datetime dt;
   if(fabs(time2.min -  time1.min) < 2) //1分钟误差
     {
      dt = TimeLocal() - TimeCurrent();
      i38时差 = time2.hour - time1.hour;
      if(setgv)
         GlobalVariableSet("GV38time_cha", i38时差); //反初始化时保存全局变量,初始化读取
     }
   else
     {
      dt = TimeLocal() + i38时差 * PERIOD_H1 * 60 ;
     }
   return(dt);
  }
//图表最低价
double ChartPriceMin()
  {
   double result = EMPTY_VALUE;//--- 准备变量获得结果
   ChartGetDouble(0, CHART_PRICE_MIN, 0, result);
   return(result);//--- 返回图表属性值
  }
//
void    a38Edit(const     bool             view = true,             //显示隐藏
                const     string           name = "Edit",           //对象名称
                const     string           text = "Text",           //编辑内容
                const     string           tooltip = "\n",            //编辑内容
                const     double              xf = 0,                  //x坐标 基准
                const     double              yf = 0,                  //y坐标
                const     double           width = 50,              //编辑框宽度
                const     double           height = 18,             //编辑框高度
                const     color            back_clr = clrWhite,     //背景色
                const     color            border_clr = clrWhite,    //边框色
                const     color            clr = clrBlack,          //字色
                const     string           font = "Arial",           //字体Arial
                const     bool             read_only = true,        //禁止编辑
                const     bool             selection = false,       //高亮移动
                const     bool             back = false,            //设置为背景
                const     ENUM_ALIGN_MODE  align =  ALIGN_CENTER,    //文字对齐方式ALIGN_CENTER ALIGN_LEFT
                const     ENUM_BASE_CORNER corner = CORNER_LEFT_LOWER, //锚点CORNER_LEFT_UPPER CORNER_LEFT_LOWER
                const     bool             hidden = true,            //列表中隐藏对象名
                const     long             z_order = 0               // 鼠标点击优先级
               )
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   int   font_size2 = i38zt;
   if(ObjectFind(0, name) > -1)//如果找到
     {
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)xf);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)yf);
      ObjectSetString(0, name, OBJPROP_TEXT, text);
     }
   else//否者创建
     {
      ObjectCreate(0, name, OBJ_EDIT, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)xf);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)yf);
      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)dp(width));
      ObjectSetInteger(0, name, OBJPROP_YSIZE, (int)dp(height));
      ObjectSetString(0, name, OBJPROP_TEXT, text);
      ObjectSetString(0, name, OBJPROP_FONT, font);//全局变量字体
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size2);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
      ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, border_clr);
      ObjectSetInteger(0, name, OBJPROP_ALIGN, align);
      ObjectSetInteger(0, name, OBJPROP_READONLY, read_only);
      ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);//优先级
      ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);//悬浮提示
     }
  }
//+------------------------------------------------------------------+
