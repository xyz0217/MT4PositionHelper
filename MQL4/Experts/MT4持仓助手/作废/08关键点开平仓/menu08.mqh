//
void menu08()
  {
   int inx = 8;
   string p2 = p  + "08_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double h = gh, x1 = X[inx], x = x1, y = Y[inx], w = h;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  w, h); //Wingdings
   x += d(w);
   Edit(B[inx],  p2 + "z", "2", "缩放", x, y,  w, h); //Wingdings
   obg(p2 + "z", clrm);
   x += d(w);
   Edit(B[inx], p2 + "m", "8 关键点操作", "标题可拖动\n标题栏",  x, y, 20, h);
   xm(8);
   y = y + d(h);
   x = X[inx];
   w = StringLen(TFToStr(i08TF)) + 0.5;
   Edit(B[inx], p2 + "00", TFToStr(i08TF), "时间框架", x, y, w, h);
   obg(p2 + "00", B[3] ? c1 : c0);
   x += d(w);
   w = StringLen(s08syname) + 0.5;
   Edit(B[inx], p2 + "01", s08syname, "交易品种", x, y, w, h);
   obg(p2 + "01", B[2] ? c1 : c0) ;
   x += d(w);
   w = 3.5;
   switch(i08dayu)
     {
      case  0:
         s = "大于";
         break;
      case  1:
         s = "小于";
         break;
      case  2:
         s = "穿越";
         break;
      case  3:
         s = "接近";
         break;
      default:
         break;
     }
   Edit(B[inx], p2 + "02", s, "当价格相对于关键点价格", x, y, w, h);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "03", keypoint_txt[G_keyi], "关键点名称", x, y, w, h);
   x += d(w);
   w = 4.5;
   Edit(B[inx],  p2 + "04", "显示线", "在关键点的位置显示横线", x, y,  w, h);
   if(b08viewline)
      obg(p2 + "04", c1);
   else
      obg(p2 + "04", c0);
   y += d(h);//=================================================
   x = x1;
   w = 4;
   if(b08oc)
      s  = "开仓";
   else
      s  = "平仓";
   Edit(B[inx], p2 + "10", s, "开仓平仓", x, y, w, h);
   if(b08oc)
      otip(p2 + "10", "开仓\n挂单到指定位置\n如果是动态价格\n移动修改挂单价格\n" + p2 + "10");
   else
      otip(p2 + "10", "平仓\n设定止盈或止损价\n如果是动态价格\n移动修改平仓价\n" + p2 + "10");
   x += d(w);
   if(b08bs)
      s  = "多单";
   else
      s  = "空单";
   Edit(B[inx], p2 + "11", s, "多单或空单切换", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx],  p2 + "12", DoubleToStr(G_lots, 2), "手", x, y,  w, h, false);
   obg(p2 + "12", c1);
   x += d(w);
   w = 2;
   Edit(B[inx],  p2 + "13", "手", "手", x, y,  w, h);
   x += d(w);
   w = 6;
   Edit(B[inx],  p2 + "14", (string)CalcPrice(NULL, TF[tfi], G_keyi), "关键点价格", x, y,  w, h);
   x += d(w);
   w = 4;
   Edit(B[inx],  p2 + "15", (b08warn1 || b08warn2 || b08warn3) ? "提醒√" : "提醒×", "开关菜单\n弹窗提醒,Email,推送提醒,邮件提醒", x, y,  w, h);
   if(b08warn1 || b08warn2 || b08warn3)
      obg(p2 + "15", cr);
   else
      obg(p2 + "15", c0);
   x += d(w);
   Edit(B[inx], p2 + "16", (b08start) ? "启动√" : "停止×", "启动停止\n仅针对动态价格不断修改\n静态价格当即执行后续不做修改", x, y, w, h);
   if(b08start)
      obg(p2 + "16", cr);
   else
      obg(p2 + "16", c0);
   if(bview08b)
     {
      x = x1;
      y = y + d(h);//================================================================
      w = 6;
      Edit(bview08b,  p2 + "20", "滞后执行", "滞后次数", x, y,  w, h);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "21", is(i08lag), "滞后次数的含义是\n比如说假设之前会出现多次假突破\n当N次后再开始启动下单\n用于在预期震荡行情中减少试错次数", x, y,  w, h, false);
      obg(p2 + "21", c1);
      x += d(w);
      w = 6;
      Edit(bview08b,  p2 + "22", "重复执行", "滞后次数", x, y,  w, h);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "23", is(i08redo), "执行一次减去1\n到0时不再执行", x, y,  w, h, false);
      obg(p2 + "23", c1);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "24", "接近", "接近点数", x, y,  w, h);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "25", is(i08short), "接近点数", x, y,  w, h, false);
      obg(p2 + "25", c1);
      y = y + d(h);//==================================================================
      x = X[inx];
      w = 6;
      Edit(bview08b,  p2 + "30", "间隔分钟", "超过N分钟才执行", x, y,  w, h);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "31", is(i08gaptime), "超过N分钟才执行", x, y,  w, h, false);
      obg(p2 + "31", c1);
      x += d(w);
      w = 6;
      Edit(bview08b,  p2 + "32", "间隔点数", "间距之内不重复执行\n此参数没有使用\n不起作用", x, y,  w, h);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "33", is(i08gaplevel), "间距之内不重复执行\n此参数没有使用\n不起作用", x, y,  w, h, false);
      obg(p2 + "33", c1);
      x += d(w);
      w = 3;
      Edit(bview08b,  p2 + "34", "当前", "当前的接近点数", x, y,  w, h);
      x += d(w);
      w = 3;
      double bid = SymbolInfoDouble(NULL, SYMBOL_BID);
      Edit(bview08b,  p2 + "35", DoubleToStr(fabs(bid - CalcPrice(NULL,TF[tfi], G_keyi)) / Point, 0), "当前的接近点数\n如果小于接近点数就允许执行", x, y,  w, h, false);
     }
   if(i08dayu != 3)
     {
      Edit(false,  p2 + "24");
      Edit(false,  p2 + "25");
      Edit(false,  p2 + "34");
      Edit(false,  p2 + "35");
     }
   滞后clr();
   view0802(false);//隐藏大于小于菜单
   warn0815(false);//隐藏提醒菜单
   y = y + d(h + 0.5); //==================================================================
   x = X[inx];
   w = 8;
   Edit(B[inx],  p2 + "40", "关键点挂单:", "", x, y,  w, h);
   x += d(w);
   w = 5;
   Edit(B[inx],  p2 + "41", "挂多单", "", x, y,  w, h);//当突破关键点时顺势追趋势
   x += d(w);
   Edit(B[inx],  p2 + "42", "挂空单", "", x, y,  w, h);//当到达关键点时逆向拦截
   x += d(w);
  }
//大于小于穿越接近
void view0802(bool viewf = true) //穿越
  {
   string p2 = p + "08_02";
   if(!viewf)
     {
      ObjectsDeleteAll(0, p2 + "0");
      return;
     }
   double h = gh, x = ox(p2), y = oy(p2), w = 3.5;
   Edit(viewf,  p2 + "00", "大于", "如果价格大于关键点", x, y,  w, h);
   y += d(h);
   Edit(viewf,  p2 + "01", "小于", "如果价格小于关键点", x, y,  w, h);
   y += d(h);
   Edit(viewf,  p2 + "02", "穿越", "如果价格穿越关键点\n在1分钟上面2根K线做为一根", x, y,  w, h);
   y += d(h);
   Edit(viewf,  p2 + "03", "接近", "如果价格接近关键点\n距离关键点距离小于指定点数", x, y,  w, h);
  }
//提醒
void warn0815(bool viewf = true)
  {
   string p2 = p + "08_15";
   if(!viewf)
     {
      ObjectsDeleteAll(0, p2 + "0");
      return;
     }
   double h = gh, x1 = ox(p2), x = x1, y = oy(p2) + d(h), w = 6;
   Edit(viewf,  p2 + "01", "弹窗提醒", "弹窗提醒", x, y,  w, h);
   x += d(w);
   Edit(viewf,  p2 + "01b", (b08warn1) ? "R" : "Q", "勾选弹窗提醒", x, y,  h, h);
   oft(p2 + "01b", "Wingdings 2");
   x = x1;
   y += d(h);
   Edit(viewf,  p2 + "02", "邮件提醒", "邮件提醒", x, y,  w, h);
   x += d(w);
   Edit(viewf,  p2 + "02b", (b08warn2) ? "R" : "Q", "勾选邮件提醒", x, y,  h, h);
   oft(p2 + "02b", "Wingdings 2");
   x = x1;
   y += d(h);
   Edit(viewf,  p2 + "03", "推送提醒", "推送提醒", x, y,  w, h);
   x += d(w);
   Edit(viewf,  p2 + "03b", (b08warn3) ? "R" : "Q", "勾选推送提醒", x, y,  h, h);
   oft(p2 + "03b", "Wingdings 2");
  }
//+------------------------------------------------------------------+
