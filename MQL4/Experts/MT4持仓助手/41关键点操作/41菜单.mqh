//+------------------------------------------------------------------+
void menu41()
  {
   int inx = 41;
   string p2 = p + its(inx) + "_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double x = X[inx], x1 = x, y = Y[inx], h = gh, w = 5;
   Edit(B[inx], p2 + "x", "r", "关闭", x, y, h, h);
   x += d(h);
   w = 14;
   Edit(B[inx], p2 + "m", "41 关键点操作", "标题可拖动", x, y, w, h);
   xm(inx);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "key", "选关键点", "打开关闭关键点菜单", x, y, w, h);
   obg(p2 + "key", c1);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "keyname", T40[i40key][0], "关键点名称", x, y, w, h);
   x += d(w);
   if(d40KeyPrice < 0)
      v40CalcPrice(NULL, TF[tfi], i40key);
   Edit(B[inx], p2 + "keyprice", ds(d40KeyPrice), "关键点价格", x, y, w, h);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "xdd", "订单范围", "根据关键点挂空单", x, y, w, h);
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "dd", v42t(), "订单范围", x, y, w, h);
   obg(p2 + "dd", c1);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "00", " ", "空", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "01", "设为止损", "以关键点价格设置为止损", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "02", "设为止盈", "以关键点价格设置为止盈", x, y, w, h);
   y += d(h);
   x = x1;
   w = 6;
   Edit(B[inx], p2 + "10", "移动止损", "不断的移动修改挂单止损价", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "11", "移动止盈", "不断的移动修改挂单止盈价", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "12", "移动挂单", "不断的移动修改挂单开仓价", x, y, w, h);
   y += d(h);
   x = x1;
   w = 7;
   Edit(B[inx], p2 + "移动", "追踪移动" + bx(b41移动), "启用移动修改价格", x, y, w, h);
   obg(p2 + "移动", (b41移动) ? cr : c0);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "err", (b41err) ? "报错信息√" : "报错信息×", "追踪移动修改价格时\n是否显示报错信息", x, y, w, h);
   obg(p2 + "err", (b41err) ? c1 : c0);
   cr41();
  }
//+------------------------------------------------------------------+
