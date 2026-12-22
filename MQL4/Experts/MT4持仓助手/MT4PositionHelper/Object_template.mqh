//+------------------------------------------------------------------+
//|                                           OldLibraryFunction.mqh |
//|                                                          xyz0217 |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "xyz0217"
#property link      "https://www.mql5.com"
#property strict
//此文件下的函数 需要依附于主EA使用 可能无法编译 成功

/////////////////////////////////////////////////////

//+------------------------------------------------------------------+ 
//| 创建箭头    箭头代码 246 上升 248 下降         241 242                                               | 
//+------------------------------------------------------------------+ 
bool ArrowCreate(const long              chart_ID=0,           // 图表 ID 
                 const string            name="Arrow",         // 箭头名称 
                 datetime                time=0,               // 定位点时间 
                 double                  price=0,              // 定位点价格 
                 const uchar             arrow_code=246,       // 箭头代码 
                const    string          tooltip = "",     //悬浮提示
                 const ENUM_ARROW_ANCHOR anchor=ANCHOR_BOTTOM, // 定位点位置 
                 const color             clr=clrRed,           // 箭头颜色 
                 const ENUM_LINE_STYLE   style=STYLE_SOLID,    // 边界线条风格 
                 const int               width=1,              // 箭头大小 
                 const bool              back=false,           // 在背景中 
                 const bool              selection=true,       // 突出移动 
                 const bool              hidden=false,          // 隐藏在对象列表 
                 const int               sub_window=0,         // 子窗口指数 
                 const long              z_order=0)            // 鼠标单击优先 
  { 
//--- 若未设置则设置定位点的坐标 
   ChangeArrowEmptyPoint(time,price); 
//--- 重置错误的值 
   ResetLastError(); 
//--- 创建箭头 
   if(!ObjectCreate(chart_ID,name,OBJ_ARROW,sub_window,time,price)) 
     { 
      Print(__FUNCTION__, 
            ": failed to create an arrow! Error code = ",GetLastError()); 
      return(false); 
     } 
//--- 设置箭头代码 
   ObjectSetInteger(chart_ID,name,OBJPROP_ARROWCODE,arrow_code); 
//--- 设置定位类型 
   ObjectSetInteger(chart_ID,name,OBJPROP_ANCHOR,anchor); 
//--- 设置箭头颜色 
   ObjectSetInteger(chart_ID,name,OBJPROP_COLOR,clr); 
//--- 设置边界线条风格 
   ObjectSetInteger(chart_ID,name,OBJPROP_STYLE,style); 
//--- 设置箭头大小 
   ObjectSetInteger(chart_ID,name,OBJPROP_WIDTH,width); 
//--- 显示前景 (false) 或背景 (true) 
   ObjectSetInteger(chart_ID,name,OBJPROP_BACK,back); 
//--- 启用 (true) 或禁用 (false) 通过鼠标移动箭头的模式 
//--- 当使用ObjectCreate函数创建图形对象时，对象不能 
//--- 默认下突出并移动。在这个方法中，默认选择参数 
//--- true 可以突出移动对象 
   ObjectSetInteger(chart_ID,name,OBJPROP_SELECTABLE,true); 
   ObjectSetInteger(chart_ID,name,OBJPROP_SELECTED,selection); 
//--- 在对象列表隐藏(true) 或显示 (false) 图形对象名称 
   ObjectSetInteger(chart_ID,name,OBJPROP_HIDDEN,hidden); 
//--- 设置在图表中优先接收鼠标点击事件 
   ObjectSetInteger(chart_ID,name,OBJPROP_ZORDER,z_order); 
   ObjectSetString(chart_ID, name, OBJPROP_TOOLTIP, tooltip + "\n" + name);   
//--- 成功执行 
   return(true); 
  } 
//+------------------------------------------------------------------+ 
//| 移动定位点                                                        | 
//+------------------------------------------------------------------+ 
bool ArrowMove(const long   chart_ID=0,   // 图表 ID 
               const string name="Arrow", // 对象名称 
               datetime     time=0,       // 定位点时间坐标 
               double       price=0)      // 定位点价格坐标 
  { 
//--- 如果没有设置点的位置，则将其移动到当前的卖价柱 
   if(!time) 
      time=TimeCurrent(); 
   if(!price) 
      price=SymbolInfoDouble(Symbol(),SYMBOL_BID); 
//--- 重置错误的值 
   ResetLastError(); 
//--- 移动定位点 
   if(!ObjectMove(chart_ID,name,0,time,price)) 
     { 
      Print(__FUNCTION__, 
            ": failed to move the anchor point! Error code = ",GetLastError()); 
      return(false); 
     } 
//--- 成功执行 
   return(true); 
  } 
//+------------------------------------------------------------------+ 
//| 改变箭头代码                                                       | 
//+------------------------------------------------------------------+ 
bool ArrowCodeChange(const long   chart_ID=0,   // 图表 ID 
                     const string name="Arrow", // 对象名称 
                     const uchar  code=252)     // 箭头代码 
  { 
//--- 重置错误的值 
   ResetLastError(); 
//--- 改变箭头代码 
   if(!ObjectSetInteger(chart_ID,name,OBJPROP_ARROWCODE,code)) 
     { 
      Print(__FUNCTION__, 
            ": failed to change the arrow code! Error code = ",GetLastError()); 
      return(false); 
     } 
//--- 成功执行 
   return(true); 
  } 
//+------------------------------------------------------------------+ 
//| 改变定向类型                                                       | 
//+------------------------------------------------------------------+ 
bool ArrowAnchorChange(const long              chart_ID=0,        // 图表 ID 
                       const string            name="Arrow",      // 对象名称 
                       const ENUM_ARROW_ANCHOR anchor=ANCHOR_TOP) // 定位类型 
  { 
//--- 重置错误的值 
   ResetLastError(); 
//--- 改变定位类型 
   if(!ObjectSetInteger(chart_ID,name,OBJPROP_ANCHOR,anchor)) 
     { 
      Print(__FUNCTION__, 
            ": failed to change anchor type! Error code = ",GetLastError()); 
      return(false); 
     } 
//--- 成功执行 
   return(true); 
  } 
//+------------------------------------------------------------------+ 
//| 删除箭头                                                          | 
//+------------------------------------------------------------------+ 
bool ArrowDelete(const long   chart_ID=0,   // 图表 ID 
                 const string name="Arrow") // 箭头名称 
  { 
//--- 重置错误的值 
   ResetLastError(); 
//--- 删除箭头 
   if(!ObjectDelete(chart_ID,name)) 
     { 
      Print(__FUNCTION__, 
            ": failed to delete an arrow! Error code = ",GetLastError()); 
      return(false); 
     } 
//--- 成功执行 
   return(true); 
  } 
//+------------------------------------------------------------------+ 
//| 检查定位点的值和为空点设置                                           | 
//| 默认的值                                                          | 
//+------------------------------------------------------------------+ 
void ChangeArrowEmptyPoint(datetime &time,double &price) 
  { 
//--- 如果点的时间没有设置，它将位于当前柱 
   if(!time) 
      time=TimeCurrent(); 
//--- 如果点的价格没有设置，则它将用卖价值 
   if(!price) 
      price=SymbolInfoDouble(Symbol(),SYMBOL_BID); 
  } 