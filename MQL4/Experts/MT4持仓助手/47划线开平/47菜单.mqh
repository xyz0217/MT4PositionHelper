//
void menu47()
  {
   int inx = 47;
   string p2 = p + "47_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 2;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x, w1 = 6, w2 = 7, w3 = 5;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  w, h);  //Wingdings
   x += d(w);
   w = 3.5;
   Edit(B[inx], p2 +  "b47off", (b47off) ? "启用" : "停用", "总开关启用or停用", x, y, w, h);
   x += d(w);
   w = w1 + w2 + w3 - h - 3.5;
   Edit(B[inx], p2 + "m", "47 划线开平", "划线开仓与平仓", x, y, w, h);
   xm(47);
   x = x1;
   y += d(h);
   w = w1;
   Edit(B[inx], p2 +  "平仓线1大小于", (b47dxy[0]) ? "当Bid大于" : "当Bid小于", "平仓线1大小于", x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2 +  "00", "平仓线1", "划线平仓1\n价格穿越时全部平仓\n当前货币全部订单", x, y, w, h);
   obb(p2 +  "00", off47[0]);
   x += d(w);
   w = w3;
   Edit(B[inx], p2 +  "时平仓1", "时平仓", "当价格大小于时平仓1", x, y, w, h);
//换行
   x = x1;
   y += d(h);
   w = w1;
   Edit(B[inx], p2 +  "平仓线2大小于", (b47dxy[1]) ? "当Bid大于" : "当Bid小于", "平仓线2大小于", x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2 +  "01", "平仓线2",  "划线平仓1\n价格穿越时全部平仓\n当前货币全部订单", x, y, w, h);
   obb(p2 +  "01", off47[1]);
   x += d(w);
   w = w3;
   Edit(B[inx], p2 +  "时平仓2", "时平仓", "当价格大小于时平仓1", x, y, w, h);
//换行
   x = x1;
   y += d(h);
   w = w1;
   Edit(B[inx], p2 +  "开仓线1大小于", (b47dxy[2]) ? "当Bid大于" : "当Bid小于", "开仓线2大小于", x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2 +  "02", "开仓open", "划线开仓1", x, y, w, h);
   obb(p2 +  "02", off47[2]);
   x += d(w);
   w = w3;
   Edit(B[inx], p2 +  "时开仓1", "时开仓", "当价格大小于时开仓1", x, y, w, h);
//换行
   x = x1;
   y += d(h);
   w = w1;
   Edit(B[inx], p2 +  "开仓线2大小于", (b47dxy[3]) ? "当Bid大于" : "当Bid小于", "开仓线2大小于", x, y, w, h);
   x += d(w);
   w = w2;
   Edit(B[inx], p2 +  "03", "开仓open",  "划线开仓2", x, y, w, h);
   obb(p2 +  "03", off47[3]);
   x += d(w);
   w = w3;
   Edit(B[inx], p2 +  "时开仓2", "时开仓", "当价格大小于时开仓2", x, y, w, h);
   x = x1;
   y += d(h);
   w = 3.5;
   Edit(B[inx],  p2 + "lot2", "手数",  "开仓手数与平仓无关", x, y,  w, h); //Wingdings
   x += d(w);
   w = 5;
   Edit(B[inx],  p2 + "lot", ds2(lot47),  "开仓手数与平仓无关", x, y,  w, h, false); //Wingdings
   x += d(w);
   w = 5.5;
   Edit(B[inx], p2 +  "dk", (dk47) ? "开多单" : "开空单",  "开多单or开空单\n当价格穿越开仓线时", x, y, w, h);
   obg(p2 +  "dk", c1);
  }
//
