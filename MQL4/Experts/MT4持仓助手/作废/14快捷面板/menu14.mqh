//快捷面板
void menu14()
  {
   int inx = 14;
   string G2 = p + "14_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, G2);
      return;
     }
   int x = X[inx]; //横坐标
   int y = Y[inx]; //纵坐标
   double w = 4; //w 宽
   double h = 1.5; //h 高
   double xj = 0.1; //xj 横间距
   double yj = 0.1; //yj 竖间距
   double bj = 0.3; //bj 边框边距
//int hy = 0; //行数
//int lie = 0; //列数
   double zw = w * 6 + xj * 4; //总宽,不含边距
   int x1 = X[inx] + d(bj);//左边线
   int x3 = X[inx] + d(bj + zw / 2); //中线
   if(view_mv)//右侧移动与显示开关
      bgk = zw + bj * 2 + h * 2 + xj * 2;//背景宽
   else
      bgk = zw + bj * 2;
   int x4 = X[inx] + d(bgk - bj);
   int x5 = X[inx] + d(bgk); //最右边
   string itos;
   bh = 0;
   bgRect(B[inx], G2 + "bg", X[inx], Y[inx], bgk, bh, col_bgbk, col_bgbj);
   Edit(B[inx], G2 + "m", " 一键下单", "可拖动", x, y, bgk - 3 * h - 3 * xj, h);
// ObjectSetInteger(0, G2 + "m", OBJPROP_ALIGN, ALIGN_LEFT);//文字靠左
   Edit(B[inx], G2 + "z1", "z", "", x, y, h / 2, h / 2);
   oft(G2 + "z1",  "Wingdings 3");
   Edit(B[inx], G2 + "z2", "x", "", x, y + d(h / 2), h / 2, h / 2);
   oft(G2 + "z2",  "Wingdings 3");
   x = x + d(h / 2);
   Edit(B[inx], G2 + "z3", "{", "", x, y, h / 2, h / 2);
   oft(G2 + "z3",  "Wingdings 3");
   Edit(B[inx], G2 + "z4", "y", "", x, y + d(h / 2), h / 2, h / 2);
   oft(G2 + "z4",  "Wingdings 3");
   x = x1 + d(h * 2 + xj * 2);
   Edit(B[inx], G2 + "set", "]", "设置", x, y, h, h);
   oft(G2 + "set",  "Wingdings");
   x = x1 + d(h);
   Edit(B[inx], G2 + "EN", "EN", "中英切换", x, y, h, h);
   oft(G2 + "EN",  "Trebuchet MS");
   x = X[inx] + d(bgk - h * 1 - xj);
   Edit(B[inx], G2 + "x", "r", "关闭", x, y, h, h);
   oft(G2 + "x",  "Webdings");
   x = X[inx] + d(bgk - h * 2 - xj);
   Edit(B[inx], G2 + "min", "2", "最大化与最小化", x, y, h, h);
   oft(G2 + "min",  "Webdings");
   x = X[inx] + d(bgk - h * 3 - xj * 2);
   Edit(B[inx], G2 + "mv", "3", "排序整理", x, y, h, h);
   oft(G2 + "mv",  "Wingdings");
   x = x1;
   y = Y[inx] + d(yj + h);
   for(int i = 0; i < kjzs; i++)
     {
      itos = is(m_i[i]) + "_";
      int i2 = m_i[i];
      switch(i2)
        {
         case 0 :
            if(b5[i2])
              {
               x = x1;
               w = (zw - xj * 2.99) / 4;
               Edit(B[inx], G2 + itos + "0", "全部清空", "平仓所有持仓单\n多单和空单\n不包含未成交的挂单", x, y, w, h);
               x += d(w + xj);
               Edit(B[inx], G2 + itos + "1", "删挂单", "删除所有挂单\n包含limit单与stop单", x, y, w, h);
               x += d(w + xj);
               Edit(B[inx], G2 + itos + "2", "删止损", "清除所有订单订单止损\n改为0", x, y, w, h);
               x += d(w + xj);
               Edit(B[inx], G2 + itos + "3", "删止盈", "清除所有订单订单止盈\n改为0", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "0", x, y, h, h);
               x = x1;
               y = y + d(yj + h);
              }
            break;
         case 1 :
            if(b5[i2])
              {
               w = 4;
               x = X[inx] + d(zw + bj - w);
               Edit(B[inx], G2 + itos + "0", "启动", "启动", x, y, w, h);
               x = X[inx] + d(bj + zw - w * 2 - xj);
               Edit(B[inx], G2 + itos + "1", "金额00", "金额00", x, y, w, h);
               x = x1;
               w = zw - w * 2 - xj * 2;
               Edit(B[inx], G2 + itos + "2", "盈利大于自动平仓", "盈利金额大于自动平仓", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "1", x, y, h, h);
               x = x1;
               y = y + d(yj + h);
              }
            break;
         case 2 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 5) / 6;
               Edit(B[inx], G2 + itos + "0", "0.01", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "0.05", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "0.10", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "0.20", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "4", "0.50", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "6", "修改", "修改", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "2", x, y, h, h);
               x = x1;;
               y += d(yj + h);
              }
            break;
         case 3 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 4) / 5;
               Edit(B[inx], G2 + itos + "0", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "4", " ", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "3", x, y, h, h);
               x = x1;;
               y += d(yj + h);
              }
            break;
         case 4 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 4) / 4;
               Edit(B[inx], G2 + itos + "0", " XAUUSDm", "累加或倍率", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "点差", "启动关闭", x, y, w, h);//灰色失效
               w = (zw - xj * 3) / 4;
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "0.00", "手", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "+", "加1手", x, y, h / 2, h / 2);
               x += d(xj + h/2);
               Edit(B[inx], G2 + itos + "4", "+", "加0.1手", x, y, h / 2, h / 2);
               x += d(xj + h/2);
               Edit(B[inx], G2 + itos + "5", "+", "加0.01手", x, y, h / 2, h / 2);
               x += d(xj + h/2);
               Edit(B[inx], G2 + itos + "6", "x", "加上乘以倍率", x, y, h / 2, h / 2);
               x = x - d(xj + h/2 * 3 + xj*2);
               y = y + d(h / 2);
               Edit(B[inx], G2 + itos + "7", "-", "减1手", x, y, h / 2, h / 2);
               x += d(xj + h/2);
               Edit(B[inx], G2 + itos + "8", "-", "减0.1手", x, y, h / 2, h / 2);
               x += d(xj + h/2);
               Edit(B[inx], G2 + itos + "9", "-", "减0.01手", x, y, h / 2, h / 2);
               x += d(xj + h/2);
               Edit(B[inx], G2 + itos + "10", "x", "减去乘以倍率", x, y, h / 2, h / 2);
               x += d(xj +h/2);
               y = y - d(h / 2); //恢复y重要勿动
               Edit(B[inx], G2 + itos + "11", "倍率", "减去乘以倍率", x, y, w/2, h );
               x += d(xj * 2 + w);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "4", x, y, h, h);
               x = x1;;
               y += d(yj + h);
              }
            break;
         case 5 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 2.99) / 4;
               y = y + d(yj);
               Edit(B[inx], G2 + itos + "0", "卖空", "于市价卖 下空单", x, y, w, h * 2);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "买多", "与市价买 下多单", x, y, w, h * 2);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "平多", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "平盈利", " ", x, y, w, h);
               x = x - d(xj + w);
               y = y + d(yj + h);
               Edit(B[inx], G2 + itos + "4", "平空", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "5", "平亏损", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               y = y - d(yj + h);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h * 2);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "5", x, y, h, h * 2);
               y += d(yj + h);
               y += d(yj + h);
               y = y + d(yj);
               x = x1;;
              }
            break;
         case 6 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", "反手", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "锁仓", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "平空1单", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "平多1单", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "6", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 7 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", "止盈", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "200", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "止损", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "200", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "7", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 8 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", "魔术号", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "123456", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "注释", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "注释内容", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "8", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 9 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", "平空亏损", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "平空盈利", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "平多亏损", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "平多盈利", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "9", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 10 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", "最大盈利", "平仓最大盈利一单", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "最小盈利", "平仓最小盈利一单", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "最大亏损", "平仓最大亏损一单", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "最小亏损", "平仓最小亏损一单", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "10", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 11 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", "最早建仓", "平仓最早建仓一单", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "最晚建仓", "平仓最晚建仓一单", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "平多反手", "平多反手", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "平空反手", "平空反手", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "11", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 12 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 3) / 4 ;
               Edit(B[inx], G2 + itos + "0", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", " ", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", " ", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "12", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 13 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 4) / 5 ;
               Edit(B[inx], G2 + itos + "0", "鼠标挂单", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "挂多1", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "挂多2", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "挂空1", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "4", "挂空2", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "14", x, y, h, h);
               y += d(yj + h);
               x = x1;;
               x = x1;;
              }
            break;
         case 14 :
            if(b5[i2])
              {
               x = x1;;
               w = (zw - xj * 4) / 5 ;
               Edit(B[inx], G2 + itos + "0", "画线平仓", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "1", "多平1", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "2", "多平2", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "3", "空平1", " ", x, y, w, h);
               x += d(xj + w);
               Edit(B[inx], G2 + itos + "4", "空平2", " ", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "14", x, y, h, h);
               y += d(yj + h);
               x = x1;;
              }
            break;
         case 15 :
            if(b5[i2])
              {
               w = 5;
               x = X[inx] + d(zw + bj - w);
               Edit(B[inx], G2 + itos + "0", "保本止损", "启动", x, y, w, h);
               x = X[inx] + d(zw + bj - w * 2 - xj);
               Edit(B[inx], G2 + itos + "1", "点数00", "金额00", x, y, w, h);
               x = x1;;
               w = zw - w * 2 - xj * 2;
               Edit(B[inx], G2 + itos + "2", "附加盈利点数", "附加盈利点数", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "15", x, y, h, h);
               x = x1;;
               y = y + d(yj + h);
              }
            break;
         case 16 :
            if(b5[i2])
              {
               x = x1;;
               w = zw / 2;
               Edit(B[inx], G2 + itos + "0", "显示历史路径", "附加盈利点数", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "16", x, y, h, h);
               x = x1;;
               y = y + d(yj + h);
              }
            break;
         case 17 :
            if(b5[i2])
              {
               w = zw;//状态栏
               x = x1;;
               string name = G2 + itos + "0";
               Edit(B[inx], name, "状态栏", "附加盈利点数", x, y, w, h);
               x = X[inx] + d(bj * 2 + zw);
               Edit(view_mv, G2 + itos + n_mv1, "显", "显示|隐藏 这一行", x, y, h, h);
               x = X[inx] + d(bj * 2 + zw + h);
               Edit(view_mv, G2 + itos + n_mv2, "移", "16", x, y, h, h);
               x = x1;;
               y = y + d(yj + h);
              }
            break;
        }
     }
   bh =  y - Y[inx] + d(bj);
   ObjectSetInteger(0, G2 + "bg", OBJPROP_YSIZE, bh);
  }
//end
//+------------------------------------------------------------------+
