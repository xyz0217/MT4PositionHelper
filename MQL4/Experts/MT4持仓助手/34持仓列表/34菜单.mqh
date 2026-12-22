//+------------------------------------------------------------------+
bool b34view[zs34] = {true, true, true, true, false, false, true, false};
double a34w[zs34] = {8, 8, 4, 4, 8, 2, 4.5, 4.5};
string a34txt[zs34][3] =
  {
     {"", "订单号", "订单号"},
     {"", "货币名", "货币名"},
     {"", "类型", "订单类型"},
     {"", "手数", "手数"},
     {"", "止损注释", "止损注释"},
     {"", "", "用鼠标设置止损或止盈"},
     {"", "止损", "设置止损"},
     {"", "止损", "设置止盈"},
  };
//+------------------------------------------------------------------+
void menu34()
  {
   int inx = 34;
   string p2 = p  + "34_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double i34w = 0;
   double w = 6, h = gh, x = X[inx], x1 = x, y = Y[inx], x3;
   w = 3.2;
   Edit(B[inx],  p2 + "行数2", "行数", "行数", x, y,  w, h);
   x += d(w);
   w = 2;
   Edit(B[inx],  p2 + "行数", is(i34行数), "行数", x, y,  w, h, false);
   x += d(w);
   w = 4.6;
   Edit(B[inx],  p2 + "隐藏列", "隐藏列", "显示隐藏列\n按下后再按\n按列表名切换是否显示", x, y,  w, h);
   obg(p2 + "隐藏列", (b34viewsetall) ? c1 : c0);
   x += d(w);
   w = 3.6;
   Edit(B[inx],  p2 + "全部", "全部", "", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + "多单", "多单", "此按钮bug:点击下一页才能显示完整", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + "空单", "空单", "此按钮bug:点击下一页才能显示完整", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + "挂单", "挂单", "此按钮bug:点击下一页才能显示完整", x, y,  w, h);
   w = 4;
   Edit(B[inx],  p2 + "s2", "刷新", "刷新列表,删除多余订单", x, y,  w, h);
   x += d(w);
   x = x1;
   y = y + d(h);
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h);
   x += d(h);
   for(int i = 0; i < zs34; i++)
     {
      if(b34view[i] || b34viewsetall)
         i34w += a34w[i];
     }
   w = i34w - h; //减去关闭按钮
   x3 = x + d(w);
   if(w < 10)
      w = 10;
   Edit(B[inx], p2 + "m", "34 持仓列表管理", "标题可拖动", x, y, w, h); //标题不可编辑,可移动
   xm(34);
   x = x1;
   y = y + d(h);
   for(int i = 0; i < zs34 - 3; i++)
     {
      if(b34view[i] || b34viewsetall)
        {
         w = a34w[i];
         if(i == 4)
            w -= 2;
         Edit(B[inx], p2 + its(i), a34txt[i][1] + ((b34viewsetall) ? (b34view[i]) ? "√" : "×" : ""), a34txt[i][2], x, y, w, h);
         obg(p2 + its(i), (b34view[i]) ? c1 : c0);
         x += d(w);
         if(i == 4)
           {
            w = 2;
            Edit(B[inx], p2 + "注释宽度", DoubleToStr(a34w[i], 0), "注释显示宽度\n字符数量", x, y, w, h, false);
            x += d(w);
           }
        }
     }
   if(b34view[5] || b34viewsetall)
     {
      w = a34w[5];
      Edit(B[inx], p2 + "盈损", "8", "用鼠标设置止盈或者止损\n鼠标点哪里,哪里就设置止盈或者止损", x, y, w, h);
      oft(p2 + "盈损", "Wingdings");
      obg(p2 + "盈损", (b34view[5]) ? c1 : c0);
      x += d(w);
     }
   if(b34view[6] || b34viewsetall)
     {
      w = a34w[6];
      Edit(B[inx], p2 + "_止损", " ", "设置止损", x, y, w, h);
      obg(p2 + "_止损", (b34view[6]) ? c1 : c0);
      x += d(w);
     }
   if(b34view[7] || b34viewsetall)
     {
      w = a34w[7];
      Edit(B[inx], p2 + "_止盈", " ", "设置止盈", x, y, w, h);
      obg(p2 + "_止盈", (b34view[7]) ? c1 : c0);
      x += d(w);
     }
   int iOrders = OrdersTotal() ;
   if(a34ye1 < 0)
      a34ye1 = 0;
   a34ye2 = a34ye1 + i34行数;
   if(a34ye2 > iOrders)
      a34ye2 = iOrders;
   for(int pos =  a34ye1 ; pos < a34ye2; pos++)//显示列表
     {
      if(!OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
         continue;//订单选择失败
      int type = OrderType();
      if(a34类型 != "全部")//订单类型过滤
        {
         if(a34类型 == "多单" &&  type != OP_BUY)
           {
            continue;
           }
         if(a34类型 == "空单" && type != OP_SELL)
           {
            continue;
           }
         if(a34类型 == "挂单" && type <= OP_SELL)
           {
            continue;
           }
        }
      string ticket = is(OrderTicket());
      x = X[inx];
      y = y + d(h);
      string index = "list" + ticket;
      if(b34view[0] || b34viewsetall)
        {
         w = a34w[0];
         Edit(B[inx], p2 + index + "订单号", is(OrderTicket()), "订单号", x, y, w, h);
         x += d(w);
        }
      if(b34view[1] || b34viewsetall)
        {
         w = a34w[1];
         Edit(B[inx], p2 + index + "货币名",  OrderSymbol(), "货币名", x, y, w, h);
         x += d(w);
        }
      if(b34view[2] || b34viewsetall)
        {
         w = a34w[2];
         Edit(B[inx], p2 + index + "订单类型", outOrderType(OrderType()), "订单类型", x, y, w, h);
         x += d(w);
        }
      if(b34view[3] || b34viewsetall)
        {
         w = a34w[3];
         Edit(B[inx], p2 + index + "手数", ds2(OrderLots()), "手数", x, y, w, h);
         x += d(w);
        }
      if(b34view[4] || b34viewsetall)
        {
         w = a34w[4];
         Edit(B[inx], p2 + index + "注释", OrderComment(), "注释", x, y, w, h);
         ol(p2 + index + "注释");
         x += d(w);
        }
      if(b34view[5] || b34viewsetall)
        {
         w = a34w[5];
         Edit(B[inx], p2 + "ms" + ticket, "8", "用鼠标设置止盈或者止损\n鼠标点哪里,哪里就设置止盈或者止损", x, y, w, h);
         oft(p2 + "ms" + ticket, "Wingdings");
         x += d(w);
        }
      if(b34view[6] || b34viewsetall)
        {
         w = a34w[6];
         Edit(B[inx], p2 + "止损" + ticket, "止损", "设置止损", x, y, w, h);
         x += d(w);
        }
      if(b34view[7] || b34viewsetall)
        {
         w = a34w[7];
         Edit(B[inx], p2 + "止盈" + ticket, "止盈", "设置止盈", x, y, w, h);
         x += d(w);
        }
     }
   x = x3 - d(24);
   y += d(h);
   w = 10;
   Edit(B[inx], p2 + "移动止损", (b34移动止损) ? "已启用移动止损" : "已停止移动止损", "", x, y, w, h);
   obg(p2 + "移动止损", (b34移动止损) ? cr : c0);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "上一页", "上一页↑", "", x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[inx], p2 + "下一页", "下一页↓", "", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx],  p2 + "s", "清理", "刷新列表,删除多余订单", x, y,  w, h);
  }
//+------------------------------------------------------------------+
