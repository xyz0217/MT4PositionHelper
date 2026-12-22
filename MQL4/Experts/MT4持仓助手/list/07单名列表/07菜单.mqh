//+------------------------------------------------------------------+
void menu07()
  {
   int inx = 7;
   string p2 = p + "07_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double x = X[inx], x1 = x, y = Y[inx], h = gh, w = 10;
   Edit(B[inx], p2 + "x", "r", "关闭", x, y, h, h);
   Edit(B[inx], p2 + "m", "7持仓名列表", "标题可拖动", x+d(h), y, w-h, h);
   xm(7);
   x = x1;
   y += d(h);
   v07Analyze();
   for(int i = 0; i < i07Symboltotal; i++)
     {
      Edit(B[inx], p2 + "sym" + Symbol07[i], Symbol07[i], Symbol07[i], x, y, w, h);
      y += d(h);
     }
  }
//   x += d(w);
//   Edit(B[inx], p2 + "挂空", "挂空", "根据关键点挂空单", x, y, w, h);
//   x += d(w);
//   Edit(B[inx], p2 + "追单", "追单", "突破后按当前趋势方向下单", x, y, w, h);
//   x += d(w);
//   Edit(B[inx], p2 + "截单", "截单", "到阻力位后逆向下单", x, y, w, h);
//   x += d(w);

//   clr7();

////选中依据的颜色
//void clr7()
//  {
//   string p2 = p + "07_";
//   for(int i = 0; i < zs07; i++)
//     {
//      obg(p2 + its(i), c0);//全部归零
//     }
//   obg(p2 + its(G_keyi), cr);
//  }
////+------------------------------------------------------------------+
