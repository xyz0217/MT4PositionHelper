//+------------------------------------------------------------------+
#include "扩展线与通道线.mqh"
//编辑Edit(B[0],  p + "name", "显示文字", "悬停提示", x, y, w, h);
void    Edit(const      bool            view = true,             //显示隐藏
             const     string           name = "Edit",           //对象名称
             const     string           text = "",               //编辑内容
             const     string           tooltip = "",            //编辑内容
             const     double           xf = 0,                  //x坐标 基准
             const     double           yf = 0,                  //y坐标
             const     double           width = 50,              //编辑框宽度
             const     double           height = 18,             //编辑框高度
             const     bool             read_only = true,        //禁止编辑
             const     bool             selection = false,       //高亮移动
             const     bool             back = false,            //设置为背景
             const     ENUM_ALIGN_MODE  align = ALIGN_CENTER,    //对齐方式ALIGN_CENTER ALIGN_LEFT
             const     ENUM_BASE_CORNER corner = CORNER_LEFT_UPPER, //锚点CORNER_LEFT_UPPER
             const     bool             hidden = false,            //列表中隐藏对象名
             const     long             z_order = 0               // 鼠标点击优先级
            )
  {

  
   if(!view)
     {
     //Print("标记3");
      ObjectDelete(0, name);//删除指定对象
     // ObjectSetInteger(0, name, OBJPROP_XDISTANCE, xf);
     // ObjectSetInteger(0, name, OBJPROP_YDISTANCE, yf+10000);
      return;
     }
     else
     {
     //Print("标记4");
     // ObjectSetInteger(0, name, OBJPROP_XDISTANCE, xf);
     // ObjectSetInteger(0, name, OBJPROP_YDISTANCE, yf);
     // return;
     }
     
   color clr = clrt;//字色
   color back_clr = c0;//背景色
   if(!read_only)
      back_clr = clre;//编辑色
   color border_clr = clrbk;//边框色
 //  string font = "Arial";
   int font_size = G_zt1;//字体大小
  string font = Gfont_cn;
//if(StringGetCharacter(text, 0) > 255)//自动设置字体
//   font = Gfont_cn;
//else
//   font = Gfont_en;
   if(ObjectFind(0, name) > -1)
     {
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)xf);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)yf);
      ObjectSetString(0, name, OBJPROP_TEXT, text);
      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)round(d(width)));
      ObjectSetInteger(0, name, OBJPROP_YSIZE, (int)round(d(height)));
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
      ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, border_clr);
      //ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);//悬浮提示
     }
   else
     {
      ObjectCreate(0, name, OBJ_EDIT, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)xf);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)yf);
      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)round(d(width)));
      ObjectSetInteger(0, name, OBJPROP_YSIZE, (int)round(d(height)));
      ObjectSetString(0, name, OBJPROP_TEXT, text);
      ObjectSetString(0, name, OBJPROP_FONT, font);//全局变量字体
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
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
      ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n"+name);//悬浮提示
     }
  }
//矩形Rect(true,name,100,100,500,200,clrWhite,clrNONE);
void Rect(
   const bool             view = true,             //显示隐藏
   const string           name = "RectLabel",       // 标签名称
   const double              x = 0,                    // X 坐标
   const double              y = 0,                    // Y 坐标
   const double           width = 0,               // 宽度
   const double           height = 0,              // 高度
   const color            back_clr = clrRed, // 背景色
   const color            clr = clrNONE,             // 平面边框颜色 (Flat)
   const ENUM_BORDER_TYPE border = BORDER_FLAT,   // 边框类型 BORDER_SUNKEN
   const ENUM_BASE_CORNER corner = CORNER_LEFT_UPPER, // 图表定位角
   const ENUM_LINE_STYLE  style = STYLE_SOLID,      // 平面边框风格
   const int              line_width = 1,           // 平面边框宽度
   const bool             back = false,             // 在背景中
   const bool             selection = false,        // 突出移动
   const bool             hidden = true,            // 隐藏在对象列表
   const int              sub_window = 0,           // 子窗口指数
   const long             z_order = 0)              // 鼠标单击优先
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)x);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)y);
      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)round(d(width)));
      ObjectSetInteger(0, name, OBJPROP_YSIZE, (int)round(d(height)));
     }
   else
     {
      ObjectCreate(0, name, OBJ_RECTANGLE_LABEL, sub_window, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)x);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)y);
      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)round(d(width)));
      ObjectSetInteger(0, name, OBJPROP_YSIZE, (int)round(d(height)));
      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
      ObjectSetInteger(0, name, OBJPROP_BORDER_TYPE, border);
      ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, line_width);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
     }
  }
// Rectangle(true,"name","",t1,p1,t2,p2,false);
void Rectangle(const bool            view = true,
               const string          name = "Rectangle",
               const string          text = "\n",//说明
               datetime              time7 = 0,
               double                price7 = 0,
               datetime              time8 = 0,
               double                price8 = 0,
               const bool            fill = false,
               const color           clr = clrRed,
               const ENUM_LINE_STYLE style = STYLE_SOLID,
               const int             width = 1,
               const bool            back = false,
               const bool            selection = true,
               const bool            hidden = false,
               const int             sub_window = 0,
               const long            z_order = 0)
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectMove(0, name, 0, time7, price7);//锚点0左上角,
      ObjectMove(0, name, 1, time8, price8);//1右小角
     }
   else
     {
      ObjectCreate(0, name, OBJ_RECTANGLE, sub_window, time7, price7, time8, price8);
      ObjectSetString(0, name, OBJPROP_TEXT, text);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_FILL, fill);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, true);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
     }
  }
//横线
void    HLine(const    bool            view = true,       //允许输出
              const    double          price = 0,          //线价格
              const    string          name = "HLine",     //对象名称
              const    string          text = "",      //编辑内容
              const    string          tooltip = "\n",     //悬浮提示
              const    color           clr = clrYellow,    //线色
              const    ENUM_LINE_STYLE style = STYLE_DASHDOT, //线型 STYLE_DASHDOTDOT
              const    int             width = 1,          //线宽
              const    bool            back = false,       //设置为背景
              const    bool            selection = false,   //高亮移动
              const    bool            hidden = false,      //列表中隐藏对象名
              const    int             sub_window = 0,     //副图编号
              const    long            z_order = 0         // priority for mouse click
             )
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
//更改对象属性
   if(ObjectFind(0, name) != -1)
     {
      ObjectSetDouble(0, name, OBJPROP_PRICE, price);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetString(0, name, OBJPROP_TEXT, text);
      ObjectSetString(0, name, OBJPROP_TOOLTIP, text + "\n" + tooltip + "\n" + name);
      return;
     }
//创建输出对象
   ObjectCreate(0, name, OBJ_HLINE, sub_window, 0, price);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(0, name, OBJPROP_STYLE, style);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
   ObjectSetInteger(0, name, OBJPROP_BACK, back);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
   ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
   ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
   ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, text + "\n" + tooltip + "\n" + name);
   return;
  }
//垂直竖线
void    VLine(const    bool            view = true,       //允许输出
              const    datetime        time = 0,           //线时间
              const    string          name = "VLine",     //对象名称
              const    string          text = "Text",      //编辑内容
              const    string          tooltip = "\n",     //悬浮提示
              const    color           clr = clrRed,       //线色
              const    ENUM_LINE_STYLE style = STYLE_SOLID, //线型
              const    int             width = 1,          //线宽
              const    bool            back = false,       //设置为背景
              const    bool            selection = false,   //高亮移动
              const    bool            hidden = true,      //列表中隐藏对象名
              const    int             sub_window = 0,     //副图编号
              const    long            z_order = 0         // priority for mouse click
             )
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
//更改对象属性
   if(ObjectFind(0, name) != -1)
     {
      ObjectSetInteger(0, name, OBJPROP_TIME, time);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_STYLE, style);
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectSetInteger(0, name, OBJPROP_BACK, back);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
      return;
     }
//创建输出对象
   ObjectCreate(0, name, OBJ_VLINE, sub_window, time, 0);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(0, name, OBJPROP_STYLE, style);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
   ObjectSetInteger(0, name, OBJPROP_BACK, back);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
   ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
   ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
   ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, text + tooltip + "\n" + name);
  }
//TREND(true,"画线","","",t1,j1,t2,j2);
void    Trend(const    bool            view = true,        //允许输出
              const    string          name = "TrendLine", //对象名称
              const    string          text = "Text",      //编辑内容
              const    string          tooltip = "",       //编辑内容
              const    datetime        time7 = 0,          //第1点时间
              const    double          price7 = 0,         //第1点价格
              const    datetime        time8 = 0,          //第2点时间
              const    double          price8 = 0,         //第2点价格
              const    color           clr = clrRed,       //线色
              const    ENUM_LINE_STYLE style = STYLE_SOLID, //线型
              const    int             width = 1,          //线宽
              const    bool            selection = false,  //高亮移动
              const    bool            ray_right = false,  //true为右射线
              const    bool            back = false,       //设置为背景
              const    bool            hidden = true,      //列表中隐藏对象名
              const    int             sub_window = 0,     //副图编号
              const    long            z_order = 0         //priority for mouse click
             )
  {
   if(!view)//隐藏
     {
      ObjectDelete(0, name);
      return;
     }
//更改对象属性
   if(ObjectFind(0, name) != -1)
     {
      ObjectSetInteger(0, name, OBJPROP_TIME1, time7);
      ObjectSetDouble(0, name, OBJPROP_PRICE1, price7);
      ObjectSetInteger(0, name, OBJPROP_TIME2, time8);
      ObjectSetDouble(0, name, OBJPROP_PRICE2, price8);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      return;
     }
//创建输出对象
   ObjectCreate(0, name, OBJ_TREND, sub_window, time7, price7, time8, price8);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(0, name, OBJPROP_STYLE, style);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
   ObjectSetInteger(0, name, OBJPROP_BACK, back);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
   ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
   ObjectSetInteger(0, name, OBJPROP_RAY_RIGHT, ray_right);
   ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
   ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, text + tooltip + "\n" + name);
   return;
  }
//箭头 Arrow(true,"name","tip",time,price,252,clrRed);
void Arrow(
   const    bool            view = true,
   const string            name = "Arrow",
   const string            tooltip = "\n",
   datetime                time = 0,
   double                  price = 0,
   const int             arrow_code = 252,
   const color             clr = clrRed,
   const int               width = 1,
   const ENUM_LINE_STYLE   style = STYLE_SOLID,
   const ENUM_ARROW_ANCHOR anchor = ANCHOR_BOTTOM,
   const bool              back = false,
   const bool              selection = false,
   const bool              hidden = true,
   const long              z_order = 0,
   const int               sub_window = 0)
  {
   if(!view)//隐藏
     {
      ObjectDelete(0, name);
      return;
     }
//更改对象属性
   if(ObjectFind(0, name) != -1)
     {
      ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
      ObjectMove(0, name, 0, time, price);//移动
      return;
     }
   ObjectCreate(0, name, OBJ_ARROW, sub_window, time, price);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, width);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip);
   ObjectSetInteger(0, name, OBJPROP_ARROWCODE, arrow_code);
   ObjectSetInteger(0, name, OBJPROP_ANCHOR, anchor);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(0, name, OBJPROP_BACK, back);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
   ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
   ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
   ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
  }

//Label(true,"标签","标签","标签",300,100);
void Label(const bool              view = true,             //显示隐藏
           const string            name = "Label_name",           // 标签名称
           const string            text = "Label_text",           // 文本
           const string            tooltip = "",            //编辑内容
           const double               x = 100,                    // X 坐标
           const double               y = 100,                    // Y 坐标
           const int               font_size = 10,           // 字体大小
           const color             clr = clrRed,             // 颜色
           const bool              selection = true,        // 突出移动
           const string            font = "Arial",           // 字体
           const double            angle = 0.0,              // 文本倾斜
           const ENUM_BASE_CORNER  corner = CORNER_LEFT_UPPER, //图表定位角
           const ENUM_ANCHOR_POINT anchor = ANCHOR_CENTER //锚点
          )              // 鼠标单击优先
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
   if(ObjectFind(0, name) > -1)
     {
      ObjectSetString(0, name, OBJPROP_TEXT, text);
     }
   else
     {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, (int)x);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, (int)y);
      ObjectSetString(0, name, OBJPROP_TEXT, text);
      ObjectSetString(0, name, OBJPROP_FONT, font);
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
      ObjectSetDouble(0, name, OBJPROP_ANGLE, angle);
      ObjectSetInteger(0, name, OBJPROP_ANCHOR, anchor);
      ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
      ObjectSetInteger(0, name, OBJPROP_BACK, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, 9);
      ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);//悬浮提示
     }
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void    Text(const    bool                view = true,               //允许输出
             const    string              name = "Text",              //对象名称
             const    string              text = "Text",              //输出内容
             const    string              tooltip = "\n",//悬浮提示
             const    datetime            time = 0,                   //标注点时间
             const    double              price = 0,                  //标注点价格
             const    int                 font_size = 8,              //字体尺寸
             const    color               clr = clrWhite,             //字体颜色
             const    long                chart_ID = 0,               //主图ID
             const    int                 sub_window = 0,             //附图编号
             const    string              font = "Arial",             //字体类型
             const    double              angle = 0.0,                //字体角度
             const    ENUM_ANCHOR_POINT   anchor =  ANCHOR_LEFT_LOWER,
             const    bool                back = false,               //设置为背景
             const    bool                selection = false,          //高亮移动
             const    bool                hidden = false,             //列表中隐藏对象名
             const    long                z_order = 0                 //priority for mouse click
            )
  {
   if(!view)
     {
      ObjectDelete(0, name);//删除指定对象
      return;
     }
//更改对象属性
   if(ObjectFind(chart_ID, name) != -1)
     {
      ObjectSetDouble(chart_ID, name, OBJPROP_PRICE1, price);
      ObjectSetInteger(chart_ID, name, OBJPROP_TIME1, time);
     }
//创建输出对象
   ObjectCreate(chart_ID, name, OBJ_TEXT, sub_window, time, price);
   ObjectSetString(chart_ID, name, OBJPROP_TEXT, text);
   ObjectSetString(chart_ID, name, OBJPROP_FONT, font);
   ObjectSetInteger(chart_ID, name, OBJPROP_FONTSIZE, font_size);
   ObjectSetDouble(chart_ID, name, OBJPROP_ANGLE, angle);
   ObjectSetInteger(chart_ID, name, OBJPROP_ANCHOR, anchor);
   ObjectSetInteger(chart_ID, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(chart_ID, name, OBJPROP_BACK, back);
   ObjectSetInteger(chart_ID, name, OBJPROP_SELECTABLE, selection);
   ObjectSetInteger(chart_ID, name, OBJPROP_SELECTED, selection);
   ObjectSetInteger(chart_ID, name, OBJPROP_HIDDEN, hidden);
   ObjectSetInteger(chart_ID, name, OBJPROP_ZORDER, z_order);
   ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);//悬浮提示
  }


////增加了自动缩放
//void    Button(const      bool            view = true,             //显示隐藏
//               const     string           name = "Edit",           //对象名称
//               const     string           text = "Text",           //编辑内容
//               const     string           tooltip = "",            //编辑内容
//               const     int              xf = 0,                  //x坐标 基准
//               const     int              yf = 0,                  //y坐标
//               const     double           width = 50,              //编辑框宽度
//               const     double           height = 18,             //编辑框高度
//               const     bool             read_only = true,        //禁止编辑
//               //const     int              font_size = 8,           //字号
//               //const     color            back_clr = clrBlack,     //背景色
//               //const     color            border_clr = clrNONE,    //边框色
//               //const     color            clr = clrWhite,          //字色
//               //const     string           font = "黑体",           //字体
//               const     bool             selection = false,       //高亮移动
//               const     bool             back = false,            //设置为背景
//               const     ENUM_ALIGN_MODE  align = ALIGN_CENTER,    //对齐方式ALIGN_CENTER ALIGN_LEFT
//               const     ENUM_BASE_CORNER corner = CORNER_LEFT_UPPER, //锚点CORNER_LEFT_UPPER
//               const     bool             hidden = true,            //列表中隐藏对象名
//
//               const     long             z_order = 0               // 鼠标点击优先级
//              )
//  {
//   if(!view)
//     {
//      ObjectDelete(0, name);//删除指定对象
//      return;
//     }
//   color clr = clrt;//文字
//   color back_clr = c0;
//   color border_clr = clrbk;
//   string font = "Arial";
//   if(StringGetCharacter(text, 0) > 255)
//      font = Gfont_cn;
//   else
//      font = Gfont_en;
//   int font_size = G_zt;
//   if(ObjectFind(0, name) > -1)
//     {
//      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, xf);
//      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, yf);
//      ObjectSetString(0, name, OBJPROP_TEXT, text);
//      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)round(d(width)));
//      ObjectSetInteger(0, name, OBJPROP_YSIZE, d(height));
//      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
//      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
//      ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);//悬浮提示
//     }
//   else
//     {
//      ObjectCreate(0, name, OBJ_BUTTON, 0, 0, 0);
//      //ObjectSetInteger(0,InpName,OBJPROP_STATE,true); //开关状态
//      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, xf);
//      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, yf);
//      ObjectSetInteger(0, name, OBJPROP_XSIZE, (int)round(d(width)));
//      ObjectSetInteger(0, name, OBJPROP_YSIZE, d(height));
//      ObjectSetString(0, name, OBJPROP_TEXT, text);
//      ObjectSetString(0, name, OBJPROP_FONT, font);//全局变量字体
//      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
//      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
//      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
//      ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, border_clr);
//      ObjectSetInteger(0, name, OBJPROP_ALIGN, align);
//      ObjectSetInteger(0, name, OBJPROP_READONLY, read_only);
//      ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
//      ObjectSetInteger(0, name, OBJPROP_BACK, back);
//      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
//      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
//      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
//      ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);//优先级
//      ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);//悬浮提示
//     }
//  }
////画标签 egLableOut(true,  "标签id",  "显示一个标签1", 20, dy + hj, zt, clrRed);
//bool egLableOut(const bool view = true, //允许输出
//                const string name = "标签id", //对象名称
//                const string text = "显示标签", //输出内容
//                const int x = 0, //x 坐标
//                const int y = 0, //y 坐标
//                const int font_size = 10, //字体尺寸 10
//                const color clr = clrRed, //字体颜色
//                const long 0 = 0, //主图ID
//                const int sub_window = 0, //副图编号
//                const ENUM_BASE_CORNER corner = CORNER_LEFT_UPPER, //锚点
//                const string font = "黑体", //字体类型"Arial"
//                const double angle = 0.0, //字体角度
//                const ENUM_ANCHOR_POINT anchor = ANCHOR_LEFT_UPPER, //原始坐标
//                const bool back = false, //设置为背景
//                const bool selection = false, //高亮移动
//                const bool hidden = true, //列表中    隐藏对象名
//                const long z_order = 0//鼠标点击优先级
//               ) export
//  {
//   if(!view)
//     {
//      ObjectDelete(0, name);//删除指定对象
//      return(false);
//     }
//   if(ObjectFind(0, name) != -1)//如果找到,则设置属性
//     {
//      //修改对象属性
//      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
//      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
//      //ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
//      ObjectSetString(0, name, OBJPROP_TEXT, text);
//      //ObjectSetString(0, name, OBJPROP_FONT, font);
//      //ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
//      //ObjectSetDouble(0, name, OBJPROP_ANGLE, angle);
//      //ObjectSetInteger(0, name, OBJPROP_ANCHOR, anchor);
//      //ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
//      //ObjectSetInteger(0, name, OBJPROP_BACK, back);
//      //ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
//      //ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
//      //ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
//      //ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
//      return(true);
//     }
////创建输出对象
//   ObjectCreate(0, name, OBJ_LABEL, sub_window, 0, 0);
//   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
//   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
//   ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
//   ObjectSetString(0, name, OBJPROP_TEXT, text);
//   ObjectSetString(0, name, OBJPROP_FONT, font);
//   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
//   ObjectSetDouble(0, name, OBJPROP_ANGLE, angle);
//   ObjectSetInteger(0, name, OBJPROP_ANCHOR, anchor);
//   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
//   ObjectSetInteger(0, name, OBJPROP_BACK, back);
//   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
//   ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
//   ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
//   ObjectSetInteger(0, name, OBJPROP_ZORDER, z_order);
//   return(true);
//  }
////+------------------------------------------------------------------+
//bool    egEditOut(const     bool             view = true,             //允许输出
//                  const     string           name = "Edit",            //对象名称
//                  const     string           text = "Text",            //编辑内容
//                  const     string           tooltip = "\n",            //编辑内容
//                  const     int              x1 = 0,                    //x坐标
//                  const     int              y1 = 0,                    //y坐标
//                  const     int              width = 50,               //编辑框宽度
//                  const     int              height = 18,              //编辑框高度
//                  const     int              font_size = 8,           //字号
//                  const     bool             read_only = true,        //禁止编辑
//                  const     bool             selection = false,        //高亮移动
//                  const     color            back_clr = clrWhite,      //背景色
//                  const     string           font = "黑体",           //字体
//                  const     color            clr = clrBlack,           //字色
//                  const     color            border_clr = clrNONE,     //边框色
//                  const     ENUM_ALIGN_MODE  align = ALIGN_CENTER,     //对齐方式ALIGN_CENTER ALIGN_LEFT
//                  const     ENUM_BASE_CORNER corner = CORNER_LEFT_UPPER, //锚点CORNER_LEFT_UPPER
//                  const     bool             back = false,             //设置为背景
//                  const     bool             hidden = true,            //列表中隐藏对象名
//                  const     long             z_order = 0,               // 鼠标点击优先级
//                  const     long             0 = 0,             //主图ID
//                  const     int              sub_window = 0           //副图编号
//                 )
//  {
//   if(!view)
//     {
//      ObjectDelete(0, name);//删除指定对象
//      return(false);
//     }
////更改对象属性
//   if(ObjectFind(0, name) > -1)
//     {
//      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x1);
//      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y1);
//      //ObjectSetString(0, name, OBJPROP_TEXT, text);//
//      ObjectSetInteger(0, name, OBJPROP_XSIZE, width);//旋转后改宽度
//      ObjectSetInteger(0, name, OBJPROP_YSIZE, height);
//      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
//      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
//      return(true);
//     }
//   else
//      //创建输出对象
//     {
//      ObjectCreate(0, name, OBJ_EDIT, sub_window, 0, 0);
//      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x1);
//      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y1);
//      ObjectSetInteger(0, name, OBJPROP_XSIZE, width);
//      ObjectSetInteger(0, name, OBJPROP_YSIZE, height);
//      ObjectSetString(0, name, OBJPROP_TEXT, text);
//      ObjectSetString(0, name, OBJPROP_FONT, font);
//      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, font_size);
//      ObjectSetInteger(0, name, OBJPROP_ALIGN, align);
//      ObjectSetInteger(0, name, OBJPROP_READONLY, read_only);
//      ObjectSetInteger(0, name, OBJPROP_CORNER, corner);
//      ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
//      ObjectSetInteger(0, name, OBJPROP_BGCOLOR, back_clr);
//      ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, border_clr);
//      ObjectSetInteger(0, name, OBJPROP_BACK, back);
//      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, selection);
//      ObjectSetInteger(0, name, OBJPROP_SELECTED, selection);
//      ObjectSetInteger(0, name, OBJPROP_HIDDEN, hidden);
//      ObjectSetInteger(0, name, OBJPROP_ZORDER, 9);
//      ObjectSetString(0, name, OBJPROP_TOOLTIP, tooltip);
//     }
//   return(true);
//  }
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
