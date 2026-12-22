//+------------------------------------------------------------------+
color lc[zsl];//线色
ENUM_LINE_STYLE ls[zsl];//线样式
int lw[zsl];//线宽
string ltxt[zsl] = {"未选定", "关键点线", "四价横线", "四价竖线", "整点竖线",//4
                    "空单亏损线", "空单盈利线", "多单亏损线", "多单盈利线", "整数线",//5-9
                    "画线1", "画线2", "多均价线", "空均价线", "", "平仓线", "开仓线" //10- 14
                   }; //注释
int lli; //线型选中序号
//文件读写在19颜色
#include "24菜单_线型.mqh"
#include "24OCE.mqh"
//+------------------------------------------------------------------+
void OnInit21()
  {
  }
//
void OCE21(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[21])
      return;
   string p2 = p + "21_";
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam == p2 + "SOLID")
         改变样式(STYLE_SOLID);
      if(sparam == p2 + "DASH")
         改变样式(STYLE_DASH);
      if(sparam == p2 + "DOT")
         改变样式(STYLE_DOT);
      if(sparam == p2 + "DASHDOT")
         改变样式(STYLE_DASHDOT);
      if(sparam == p2 + "DASHDOTDOT")
         改变样式(STYLE_DASHDOTDOT);
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)//
     {
      if(sparam == p2 + "线宽")
        {
         lw[0] = (int)otxt(sparam);
         if(lw[0] > 10)
            lw[0] = 10;
         otxt(sparam, is(lw[0]));
         ObjectSetInteger(0, p + "21_样线", OBJPROP_WIDTH, lw[0]);
         lw[lli] = lw[0];
         switch(lli)
           {
            case  1:
               ObjectSetInteger(0, p + "line01", OBJPROP_WIDTH, lw[lli]);
               break;
            case  2:
               昨日四价(true);
               break;
            case  3:
               昨日四价(true);
               break;
            case  4:
               obj_vline(true);
               break;
            case  5:
               DrawOrdHistory(true);
               break;
            case  6:
               DrawOrdHistory(true);
               break;
            case  7:
               DrawOrdHistory(true);
               break;
            case  8:
               DrawOrdHistory(true);
               break;
            case  15:
               ObjectSetInteger(0, p + "line15",  OBJPROP_WIDTH, lw[lli]);
               ObjectSetInteger(0, p + "line15b", OBJPROP_WIDTH, lw[lli]);
               break;
            case  16:
               ObjectSetInteger(0, p + "line16",  OBJPROP_WIDTH, lw[lli]);
               ObjectSetInteger(0, p + "line16b", OBJPROP_WIDTH, lw[lli]);
               break;
            default:
               break;
           }
        }
     }
  }
//
void 改变样式(ENUM_LINE_STYLE style)
  {
   ls[lli] = ls[0] = style;
   ObjectSetInteger(0, p + "21_样线", OBJPROP_STYLE, ls[0]);
   switch(lli)
     {
      case  1:
         ObjectSetInteger(0, p + "line01" + its(lli), OBJPROP_STYLE, ls[lli]);
         break;
      case  2:
         昨日四价(true);//刷新颜色
         break;
      case  3:
         昨日四价(true);
         break;
      case  4:
         obj_vline(true);
         break;
      case  5:
         DrawOrdHistory(true);
         break;
      case  6:
         DrawOrdHistory(true);
         break;
      case  7:
         DrawOrdHistory(true);
         break;
      case  8:
         DrawOrdHistory(true);
         break;
      case  9:
         a11整数线();
         break;
      case  15:
         ObjectSetInteger(0, p + "line15", OBJPROP_STYLE, ls[0]);
         ObjectSetInteger(0, p + "line15b", OBJPROP_STYLE, ls[0]);
         break;
      case  16:
         ObjectSetInteger(0, p + "line16", OBJPROP_STYLE, ls[0]);
         ObjectSetInteger(0, p + "line16b", OBJPROP_STYLE, ls[0]);
         break;
     }
  }
//
void menu21()
  {
   int inx = 21;
   string p2 = p  + "21_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 2, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "线宽", is(lw[0]), "修改线宽", x, y, w, h, false); //标题不可编辑,可移动
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "m", "选择线型", "画线线型选择\n标题可移动", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   y += d(h);
   x = x1;
   w = 10;
   Edit(B[inx], p2 + "SOLID", "实 线", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "DASH", "短 线", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "DOT", "点 线", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "DASHDOT", "点与短线", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "DASHDOTDOT", "双点与短线", "", x, y, w, h);
   y += d(h);
   Edit(B[inx], p2 + "状态栏", "[" + ltxt[lli] + "]", "线形选择状态栏", x, y, w, h); //标题不可编辑,可移动
   y += d(h + 1);
   datetime        time1 = 0;          //第1点时间
   double          price1 = 0;        //第1点价格
   datetime        time2 = 0;          //第2点时间
   double          price2 = 0;         //第2点价格
   int window = 0;
   ChartXYToTimePrice(0, (int)x, (int)y, window, time1, price1);
   ChartXYToTimePrice(0, (int)x + ow(p2 + "DASHDOTDOT"), (int)y, window, time2, price2);
   if(lc[0] < 1)
      lc[0] = clrYellow;
   Trend(B[inx], p2 + "样线", "", "样线效果显示", time1, price1, time2, price2, lc[0], ls[0], lw[0]);
  }
//+------------------------------------------------------------------+
