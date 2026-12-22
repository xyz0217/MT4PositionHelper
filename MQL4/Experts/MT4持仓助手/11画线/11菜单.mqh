//常用显示11
void menu11()
  {
   int inx = 11;
   string p2 = p + "11_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 7, h = gh, x = X[inx], x1 = x, y = Y[inx];
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h); //Wingdings
   x += d(h);
   Edit(B[inx], p2 + "m", "11画线绘图", "可拖动", x, y, w, h); //标题不可编辑,可移动
   xm(11);
   y += d(h);
   x = x1;
   w = 9;
   Edit(B[inx], p2 + "00", "清屏", "删除屏幕上多余的符号对象", x, y, w, h);
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "01", "昨日四价", "昨天的日K线\n最高价 开盘价 收盘价 最低价", x, y, w, h);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "line02", "", "横线 昨天的日K线\n最高价 开盘价 收盘价 最低价", x, y, w, h);
   obg(p2 + "line02", lc[2]);
   x += d(w);
   Edit(B[inx], p2 + "line03", "", "竖线 今天的与昨天的日线开盘时间", x, y, w, h);
   obg(p2 + "line03", lc[3]);
   x = x1;
   w = 9;
   y += d(h);
   Edit(B[inx], p2 + "h", is(i11h), "N小时间隔", x, y, h, h, false);
   x += d(h);
   w = 6;
   Edit(B[inx], p2 + "02", "小时竖线", "N小时间隔画竖线\n用在小周期图如M1 M5\n观察小时间隔的形态分割", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "line04", "", "小时间隔颜色", x, y, h, h);
   obg(p2 + "line04", lc[4]);
   y += d(h);
   x = x1;
   w = 5;
   Edit(B[inx], p2 + "03", "整数线", "", x, y, w, h);
   x += d(w);
   w = 1.2;
   Edit(B[inx], p2 + "03数量", is(a1103Levels), "上下数量", x, y, w, h, false);
   x += d(w);
   Edit(B[inx], p2 + "03整数", is(a1103整数), "整数1或5", x, y, w, h, false);
   x += d(w);
   Edit(B[inx], p2 + "03指数", is(a1103指数), "几个0000\n默认4", x, y, w, h, false);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "04", "多单均价", "显示多单均价线", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "04edit", ds(a11多单均价), "点击显示多单均价线才会刷新\n不可修改,可复制", x, y, w, h, false);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "05", "空单均价", "显示空单均价线", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "05edit", ds(a11空单均价), "点击显示空单均价线才会刷新\n不可修改,可复制", x, y, w, h, false);
   v11cr();
  }
//   x = x1;
//   w = 2;
//   Edit(B[inx], p2 + "line05", "", "空单亏损线\n历史订单复盘线\n颜色 线型 线宽", x, y, w, h);
//   obg(p2 + "line05", lc[5]);
//   x += d(w);
//   Edit(B[inx], p2 + "line06", "", "空单盈利线\n历史订单复盘线\n颜色 线型 线宽", x, y, w, h);
//   obg(p2 + "line06", lc[6]);
//   x += d(w);
//   Edit(B[inx], p2 + "line07", "", "多单亏损线\n历史订单复盘线\n颜色 线型 线宽", x, y, w, h);
//   obg(p2 + "line07", lc[7]);
//   x += d(w);
//   Edit(B[inx], p2 + "line08", "", "多单盈利线\n历史订单复盘线\n颜色 线型 线宽", x, y, w, h);
//   obg(p2 + "line08", lc[8]);
//   w = 9;
//   y += d(h);
//   x = x1;
//   Edit(B[inx], p2 + "14", "持仓单位置", "持仓单位置显示到K线图上\n箭头与连线", x, y, w, h);
////x = x1;
//   y += d(h);
//   w = 9;
//   Edit(B[inx], p2 + "07", "全局变量", "显示全局变量", x, y, w - h, h);
//   x += d(w - h);
//   Edit(B[inx], p2 + "08", "删", "清空全局变量", x, y, h, h);
//x = x1;
//y += d(h);
//Edit(B[inx], p2 + "09", "成交量对比", "成交量对比", x, y, w, h);
//y += d(h);
//Edit(B[inx], p2 + "10", "风险对比", "风险对比", x, y, w, h);
//y += d(h);
//Edit(B[inx], p2 + "06", "趋势排名", "趋势排名", x, y, w - h, h);
//x += d(w - h);
//Edit(B[inx], p2 + "06e", is(i11inp_ma), "均线值", x, y, h, h, false);
//x = x1;
//y += d(h);
//Edit(B[inx], p2 + "11", "连续K线排名", "连续K线", x, y, w, h);
//y += d(h);
//Edit(B[inx], p2 + "12", "成交量排名", "成交量排名", x, y, w, h);
//view_clr(11, B11, zs11);




//+------------------------------------------------------------------+
