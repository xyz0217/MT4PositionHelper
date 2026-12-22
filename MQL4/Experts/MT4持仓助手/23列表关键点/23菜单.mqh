//列表拖动时刷新数据需要优化
void menu23()
  {
   int inx = 23;
   string p2 = p  + "23_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x += d(h);
   w = 36;
   Edit(B[inx], p2 + "m", "23 关键点列表操作", "在关键点附近就会执行\n请谨慎操作,不会弹窗确认.", x, y, w, h);
   xm(inx);
   x = x1;
   y += d(h);
   w = 7.5;
   Edit(B[inx], p2 + "商品名", "商品名", "点击后设为当前图表商品名", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "周期", "周期", "点击设定周期为当前图表", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "参数", "参数", "参数", x, y, w, h);
   x += d(w);
   w = 6.5;
   Edit(B[inx], p2 + "关键点", "关键点", "关键点", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "提醒", "提醒", "提醒\n点击后全部选中", x, y, w, h);
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "隔", "隔", "提醒间隔(分钟)\n点击重置提醒间隔时间\n点击全部设定为第一个的值", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "操作", "操作", "操作切换 开多 开空 平仓", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "启用", "启用", "启用\n点击后全部选中", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "平仓范围", "平仓范围", "平仓范围", x, y, w, h);
   x += d(w);
   for(int i = 0; i < zs23; i++)
     {
      y += d(h);
      x = x1;
      w = 7.5;
      Edit(B[inx], p2 +  its(i) + "sym", s23sym[i], "点击后设为当前图表商品名", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + its(i) + "00", TF_view[I23[i][0]], "0 点击切换周期", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + its(i) + "01", is(I23[i][1]), "1 参数", x, y, w, h, false);
      x += d(w);
      w = 6.5;
      Edit(B[inx], p2 + its(i) + "02", T40[I23[i][2]][0], "2 关键点 " + T40[I23[i][2]][0], x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + its(i) + "03", "提醒", "3 提醒", x, y, w, h);
      obg(p2 + its(i) + "03", (I23[i][3]) ? c1 : c0);
      x += d(w);
      w = 2;
      Edit(B[inx], p2 + its(i) + "04", is(I23[i][4]), "4 提醒间隔(分钟)", x, y, w, h, false);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + its(i) + "05", v23操作(I23[i][5]), "5 操作切换 开多 开空 平仓", x, y, w, h);
      x += d(w);
      w = 4;
      Edit(B[inx], p2 + its(i) + "06", (I23[i][6]) ? "启动√" : "启动×", "启动or停止切换\n只执行一次", x, y, w, h);
      obg(p2 + its(i) + "06", (I23[i][6]) ? c1 : c0);
      x += d(w);
      w = 0;
      Edit(B[inx], p2 + its(i) + "07", "", "6 平仓范围", x, y, w, h);
      x += d(w);
      w = 10;
      Edit(B[inx], p2 + its(i) + "08",  v23范围显示(i), "显示平仓范围", x, y, w, h);
      //x -= d(6);
      w = 4;
      Edit(B[inx], p2 + its(i) + "09", ds2(d23lot[i]), "开仓手数", x, y, w, h, false);
      x += d(w);
      w = 2;
      Edit(B[inx], p2 + its(i) + "10", "手", "开仓手数", x, y, w, h);
      v23隐藏(i);
     }
  }
//
string v23操作(int i)
  {
   switch(i)
     {
      case  0:
         return("平仓");
         break;
      case  1:
         return("开多");
         break;
      case  2:
         return("开空");
     }
   return("错误");
  }
//
