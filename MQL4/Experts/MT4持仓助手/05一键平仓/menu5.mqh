//
string p3s05 = "c2_";
//一键平仓
void menu05()//绘制菜单
  {
   int inx = 5;
   string p2 = p + "05_";

   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 9;
   double h = gh;
   double h2 = h / 2;
   double x = X[inx];
   double y = Y[inx];
   double x1 = X[inx];
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h);  //关闭按钮
   x += d(h);
   w = 5;
   Edit(B[inx], p2 + "确认", (b06平仓确认) ? "确认" : "立即", "弹出确认对话框或者立即执行", x, y, w, h);
   obg(p2 + "确认", (b06平仓确认) ? c1 : c0);
   x += d(w);
   w = 18;
   Edit(B[inx], p2 + "m", "05 一键平仓", "标题可拖动", x, y, w, h);
   xm(5);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + p3s05+ "cb1/2", "平多1/2", "当前图表货币\n平仓多单总手数的1/2", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cb1/3", "平多1/3", "当前图表货币\n平仓多单总手数的1/3",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cb1/4", "平多1/4", "当前图表货币\n平仓多单总手数的1/4", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cb2/3", "平多2/3", "当前图表货币\n平仓多单总手数的2/3", x, y, w, h);
   y += d(h);
   x = x1;
   Edit(B[inx], p2 + p3s05+ "cs1/2", "平空1/2", "当前图表货币\n平仓空单总手数的1/2", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cs1/3", "平空1/3", "当前图表货币\n平仓空单总手数的1/3",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cs1/4", "平空1/4", "当前图表货币\n平仓空单总手数的1/4", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cs2/3", "平空2/3", "当前图表货币\n平仓空单总手数的2/3", x, y, w, h);
   y += d(h);
   x = x1;
   w = 12;
   Edit(B[inx], p2 + "current", "下面仅" + Symbol(), "下面操作仅针对当前图表的货币\n移动时修改为默认值仅针对当前货币", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "all", "对全部持仓对象", "下面操作针对所有持仓的交易对象", x, y, w, h);
   G_current = true;//默认为当前
   obg(p2 + "current", c1);
   obg(p2 + "all", c0);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + p3s05+ "closeall", "全平仓", "持仓单全部平仓\n不包含没有成交的挂单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "delgua", "清空挂单", "删除全部挂单\n不包含已开仓的持仓单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "delTP", "清空止盈", "删除全部止盈\n修改止盈为0", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "delSL", "清空止损", "删除全部止损\n修改止损为0", x, y, w, h);
   y += d(h);
   x = x1;
   Edit(B[inx], p2 + p3s05+ "cb", "平多单", "平仓多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cs", "平空单", "平仓空单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cTP", "平盈利", "平仓盈利单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cSL", "平亏损", "平仓亏损单", x, y, w, h);
   y += d(h);
   x = x1;
   w = 7;
   Edit(B[inx], p2 + p3s05+ "cbTP", "平多盈利", "平多单的盈利单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "csTP", "平空盈利", "平空单的盈利单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "cbSL", "平多亏损", "平多单的亏损单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "csSL", "平空亏损", "平空单的亏损单", x, y, w, h);
   y += d(h);
   x = x1;
   w = 8;
   Edit(B[inx], p2 + p3s05+ "firstb", "最早建仓多", "平一单\n最早建仓的一个多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "lastb", "最后建仓多", "平一单\n最后建仓的一个多单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "firsts", "最早建仓空", "平一单\n最后建仓的一个空单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "lasts", "最后建仓空", "平一单\n最后建仓的一个空单",  x, y, w, h);
   y += d(h);
   x = x1;
   Edit(B[inx], p2 + p3s05+ "maxb", "价格最高多", "平一单\n价格最高的一个多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "minb", "价格最低多", "平一单\n价格最低的一个多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "maxs", "价格最高空", "平一单\n价格最高的一个空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "mins", "价格最低空", "平一单\n价格最低的一个空单", x, y, w, h);
   y += d(h);
   x = x1;
   Edit(B[inx], p2 + p3s05+ "maxtpb", "最大盈利多", "平一单\n最大盈利的一个多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "maxslb", "最大亏损多", "平一单\n最大亏损的一个多单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "maxtps", "最大盈利空", "平一单\n最大盈利的一个空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "maxsls", "最大亏损空", "平一单\n最大亏损的一个空单", x, y, w, h);
   y += d(h);
   x = x1;
   Edit(B[inx], p2 + p3s05+ "mintpb", "最小盈利多", "平一单\n最小盈利的一个多单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "minslb", "最小亏损多", "平一单\n最小亏损的一个多单",  x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "mintps", "最小盈利空", "平一单\n最小盈利的一个空单", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + p3s05+ "minsls", "最小亏损空", "平一单\n最小亏损的一个空单", x, y, w, h);
   y += d(h + 0.5);
   x = X[inx];
   if(!b05zoon)
      ObjectsDeleteAll(0, p2 + "2");
   s = (b05dq) ? Symbol() : "全部商品";
   w = slencn(s) + 2;
   Edit(B[inx], p2 + "11", s, "当前货币或者全部货币", x, y,  w, h);
   x += d(w);
   w = 5;
   switch(i05dk)
     {
      case  0:
         s = "多和空";
         break;
      case  1:
         s = "多单";
         break;
      case  -1:
         s = "空单";
     }
   Edit(B[inx],  p2 + "12", s, "多单空单多和空", x, y,  w, h);
   x += d(w);
   switch(i05dk)
     {
      case  0:
         s = "盈和亏";
         break;
      case  1:
         s = "盈利单";
         break;
      case  -1:
         s = "亏损单";
     }
   Edit(B[inx],  p2 + "13", s, "盈利单亏损单盈和亏", x, y,  w, h);
   obg(p2 + "14", c1);
   x += d(w);
   w = 6;
   Edit(B[inx],  p2 + "15", "执行平仓", "执行条件平仓", x, y,  w, h);
   obg(p2 + "15", cr);
   if(b05zoon)
     {
      y += d(h);
      x = X[inx];
      w = 2.6;
      Edit(B[inx],  p2 + "21", "1/2", "选择平仓的百分比", x, y,  w, h);
      x += d(w);
      Edit(B[inx],  p2 + "22", "1/3", "选择平仓的百分比", x, y,  w, h);
      x += d(w);
      Edit(B[inx],  p2 + "23", "1/4", "选择平仓的百分比", x, y,  w, h);
      x += d(w);
      Edit(B[inx],  p2 + "24", "2/3", "选择平仓的百分比", x, y,  w, h);
      x += d(w);
      Edit(B[inx],  p2 + "26", s0526, "平仓的百分比", x, y,  w, h, false);
      x += d(w);
      w = 1.5;
      Edit(B[inx],  p2 + "27", "%", "平仓的百分比", x, y,  w, h);
      x += d(w);
      w = 4;
      Edit(B[inx],  p2 + "28", (b0529) ? DoubleToStr(d05lot3, 2) : DoubleToStr(d05lot2, 2), "平仓的手数", x, y,  w, h, false);
      x += d(w);
      w = 1.5;
      Edit(B[inx],  p2 + "29", "手", "手", x, y,  w, h);
      offlotclr();
     }
   y += d(h);
   x = X[inx];
   w = 3;
   Edit(B[inx],  p2 + p3s05+  "31", "最早", s05tip + "最早的一单", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 +  p3s05+ "32", "最后", s05tip + "最晚的一单", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + p3s05+  "33", "最大", s05tip + "盈亏最大的一单", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + p3s05+  "34", "最小", s05tip + "盈亏的一单", x, y,  w, h);
   x += d(w);
   w = 4.5;
   Edit(B[inx],  p2 + p3s05+  "35", "价最高", s05tip + "价格最高的一单", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + p3s05+ "36", "价最低", s05tip + "价格最低的一单", x, y,  w, h);
   set05tip();
   if(!mo_drag)//排除移动,防止频繁执行
      butclrarr();//按钮变色
  }


//+------------------------------------------------------------------+
