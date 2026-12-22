//列表拖动时刷新数据需要优化
void menu22()
  {
   int inx = 22;
   string p2 = p  + "22_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x += d(h);
   w = 4;
   Edit(B[inx], p2 + "lot", ds2(d22lot), "手数", x, y, w, h, false); //标题不可编辑,可移动
   x += d(w);
   w = 2;
   Edit(B[inx], p2 + "手", "手", "", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 22;
   Edit(B[inx], p2 + "m", "22 趋势识别", "趋势识别.", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   x = x1;
   y += d(h);
   w = 3;
   Edit(B[inx], p2 + "周期", "周期", "点击设定周期为当前图表", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "最大", "当前", "当前的最大值", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 10;
   Edit(B[inx], p2 + "内容", "内容", "趋势识别内容", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "限额", "限额", "达到限额执行条件", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "提醒", "提醒", "全选or全取消", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   Edit(B[inx], p2 + "txjg", "间隔", "提醒间隔(分钟)\n点击重置提醒间隔时间\n立即提醒", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "开仓", "开仓", "开仓,只执行一次\n与提醒间隔无关\n满足限额就执行", x, y, w, h); //标题不可编辑,可移动
   x += d(w);
   for(int i = 0; i < zs22; i++)
     {
      y += d(h);
      x = x1;
      w = 3;
      Edit(B[inx], p2 + its(i) + "tf", TFToStr(a22tf[i]), "点击后改为当前图表周期", x, y, w, h);
      x += d(w);
      w = 4;
      if(i != 12)
         Edit(B[inx], p2 + its(i) + "max", is(i22max[i]), "相应的提醒打开的时候\n这个值才会即时刷新", x, y, w, h);
      else
         Edit(B[inx], p2 + its(i) + "max", ds1(a22flbmax), "相应的提醒打开的时候\n这个值才会即时刷新", x, y, w, h);
      x += d(w);
      w = (i > 3 && i < 6) ? 8 : 10;
      Edit(B[inx], p2 + its(i) + "txt", a22txt[i], a22tip[i], x, y, w, h);
      x += d(w);
      if(i == 4)
        {
         w = 3;
         Edit(B[inx], p2 +  "maup", is(a22maup), "均线值", x, y, w, h, false);
         x += d(w);
        }
      if(i == 5)
        {
         w = 3;
         Edit(B[inx], p2 +  "madn", is(a22madn), "均线值", x, y, w, h, false);
         x += d(w);
        }
      w = (i > 3 && i < 6) ? 3 : 4;
      if(i != 12)
         Edit(B[inx], p2 + its(i) + "can", is(i22can[i]), a22tip[i], x, y, w, h, false);
      else
         Edit(B[inx], p2 + its(i) + "can", ds1(a22flb), a22tip[i], x, y, w, h, false);//放量比
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + its(i) + "tx", "提醒", "提醒", x, y, w, h);
      obg(p2 + its(i) + "tx", (B22a[i]) ? c1 : c0);
      x += d(w);
      Edit(B[inx], p2 + its(i) + "txjg", is(i22间隔[i]), "提醒间隔(分钟)", x, y, w, h, false);
      //obg(p2 + its(i) + "tx", (B22a[i]) ? c1 : c0);
      x += d(w);
      w = 3;
      Edit(B[inx], p2 + its(i) + "kc", "开仓", "只开仓一次\n手数在快捷操作里面设置", x, y, w, h);
      obg(p2 + its(i) + "kc", (B22b[i]) ? c1 : c0);
     }
  }
//+------------------------------------------------------------------+
