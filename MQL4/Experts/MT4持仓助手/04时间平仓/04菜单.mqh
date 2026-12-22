//趋势方向17
void menu04()
  {
   int inx = 04;
   string p2 = p  + "04_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 6;
   double h = gh;
   double x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   w = 21;
   Edit(B[inx], p2 + "m", "04 收线平仓与定时清仓", "标题可拖动", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   y += d(h);
   x = x1;
   w = 11;
   Edit(B[inx], p2 + "收线时间1", "收线时间:", "收线时间", x, y, w, h);
   x += d(w);
   w = 12;
   Edit(B[inx], p2 + "收线时间", TimeToString(d04收线时间), "收线时间", x, y, w, h);
   y += d(h);
   x = x1;
   w = 11;
   Edit(B[inx], p2 + "收线倒计时1", "收线平仓倒计时:", "收线平仓倒计时", x, y, w, h);
   x += d(w);
   w = 12;
   Edit(B[inx], p2 + "收线倒计时", TimeToString(d04收线时间), "收线倒计时", x, y, w, h);
   y += d(h);
   x = x1;
   w = 8;
   Edit(B[inx], p2 + "00", Symbol(), "", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "收线周期", s04收线周期, "执行周期图", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "b04阴阳", (b04阴阳) ? "阴线||" : "阳线||", "收阴线 收阳线切换", x, y, w, h);
   obg(p2 + "b04阴阳", c1);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "b04启用收线平仓", (b04启用收线平仓) ? "启用√" : "停止×", "启动收线平仓\n满足条件后全部平仓", x, y, w, h);
   obg(p2 + "b04启用收线平仓", (b04启用收线平仓) ? cr : c0);
   y += d(h);
   x = x1;
   w = 7;
   Edit(B[inx], p2 + "当时间大于", "当时间大于", "当时间大于", x, y, w, h);
   x += d(w);
   w = 12;
   Edit(B[inx], p2 + "时间", TimeToString(a04平仓时间), "点击设置本地时间,不是服务器时间", x, y, w, h, false);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "时清仓", "时清仓", "时清仓\n全部订单平仓\n删除全部挂单", x, y, w, h);
   y += d(h);
   x = x1;
   w = 7;
   Edit(B[inx], p2 + "倒计时2", "倒计时", "倒计时", x, y, w, h);
   x += d(w);
   w = 12;
   Edit(B[inx], p2 + "平仓倒计时",  TimeToString(a04平仓时间 -TimeLocal()), "倒计时", x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "启用时间平仓", "启用" + bx(b04启用时间平仓), "定时清仓\n当时间大于限制清仓\n全部订单平仓\n删除全部挂单", x, y, w, h);
   obg(p2 + "启用时间平仓", (b04启用时间平仓) ? cr : c0);
  }
//+------------------------------------------------------------------+
