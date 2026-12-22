//
double a17w[zs17] = {2, 4.5, 8, 8, 5, 5, 5, 5, 5, 5};
bool b17view[zs17] = {true, true, true, true, true, true, true, true, true, true};
string a17txt[zs17][3] =
  {
     {"", "", "序号"},
     {"", "状态", "状态"},
     {"", "订单号", "订单号"},
     {"", "货币名", "货币名"},
     {"", "类型", "订单类型"},
     {"", "手数", "手数"},
     {"", "系统注释", "系统注释"},
     {"", "开仓注释", "开仓注释"},
     {"", "止损注释", "止损注释"},
     {"", "止盈注释", "止盈注释"},
  };
//+------------------------------------------------------------------+
void menu17()
  {
   int inx = 17;
   string p2 = p  + "17_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double i17w = 0;
   double w = 6;
   double h = gh, x = X[inx], x1 = x, y = Y[inx];
   w = 3;
   Edit(B[inx],  p2 + "行数2", "行数", "行数", x, y,  w, h);
   x += d(w);
   w = 2;
   Edit(B[inx],  p2 + "行数", is(i17行数), "行数", x, y,  w, h, false);
   x += d(w);
   w = 5;
   Edit(B[inx],  p2 + "隐藏列", "隐藏列", "显示隐藏列\n按下后再按\n按列表名切换是否显示", x, y,  w, h);
   obg(p2 + "隐藏列", (b17viewsetall) ? c1 : c0);
   x += d(w);
   Edit(B[inx],  p2 + "全部单", "全部", "全部待管理的策略,包括空白位", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + "未开仓", "待开仓", "等待开仓的订单列表", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + "已开仓", "待平仓", "已开仓待平仓的订单列表", x, y,  w, h);
   x += d(w);
   Edit(B[inx],  p2 + "不管理", "不管理", "已开仓待平仓的订单列表", x, y,  w, h);
   x += d(w);
   x = x1;
   y = y + d(h);
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h);
   x += d(h);
   for(int i = 0; i < zs17; i++)
     {
      if(b17view[i] || b17viewsetall)
         i17w += a17w[i];//宽度计算
     }
   w = i17w - 2; //减去前按钮
   if(w < 10)
      w = 10;
   Edit(B[inx], p2 + "m", "17 针对订单号的策略管理列表", "标题可拖动", x, y, w, h); //标题不可编辑,可移动
   xm(17);
   x = x1;
   y = y + d(h);
   for(int i = 0; i < zs17; i++)
     {
      if(b17view[i] || b17viewsetall)
        {
         w = a17w[i];
         if(i > 5 && i < 10)
            w -= 2;
         Edit(B[inx], p2 + its(i), a17txt[i][1] + ((b17viewsetall) ? (b17view[i]) ? "√" : "×" : ""), a17txt[i][2], x, y, w, h);
         obg(p2 + its(i), (b17view[i]) ? c1 : c0);
         x += d(w);
         if(i > 5 && i < 10)
           {
            w = 2;
            Edit(B[inx], p2 + its(i) + "注释宽度", DoubleToStr(a17w[i], 0), "注释显示宽度\n字符数量", x, y, w, h, false);
            x += d(w);
           }
        }
     }
   if(ye1 < 0)
      ye1 = 0;
   ye2 = ye1 + i17行数;
   if(ye2 > zs15)
      ye2 = zs15;
   for(int i =  ye1 ; i < ye2; i++)//显示列表
     {
      if(a17待执行 != "全部")
        {
         if(a17待执行 == "待开仓" && OT[i][3] != "待开仓")
            continue;
         if(a17待执行 == "待平仓" && OT[i][3] != "待平仓")
            continue;
         if(a17待执行 == "不管理" && OT[i][3] != "不管理")
            continue;
        }
      x = X[inx];
      y = y + d(h);
      string index = "list" + its(i);
      for(int j = 0; j < zs17; j++)
        {
         if(b17view[j] || b17viewsetall)
           {
            switch(j)
              {
               case  0:
                  s = its(i);
                  break;
               case  1:
                  s = OT[i][3];
                  break;
               case  2:
                  s = OT[i][0];
                  break;
               case  3:
                  s = OT[i][4];
                  break;
               case  4:
                  s = OT[i][5];
                  break;
               case  5:
                  s = OT[i][6];
                  break;
               case  6:
                  s = OT[i][2];
                  break;
               case  7:
                  s = OO[i][1];
                  break;
               case  8:
                  s = OSL[i][1];
                  break;
               case  9:
                  s = OTP[i][1];
                  break;
               default:
                  s = "待定";
                  break;
              }
            w = a17w[j];
            Edit(B[inx], p2 + index + its(j), s, a17txt[j][2], x, y, w, h);
            x += d(w);
           }
        }
     }
   x = x1;
   y += d(h);
   w = 5;
   Edit(B[inx], p2 + "上一页", "上一页↑", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "下一页", "下一页↓", "", x, y, w, h);
   x += d(w);
   w = 7;
   Edit(B[inx],  p2 + "允许开仓", (b17允许开仓) ? "允许开仓√" : "允许开仓×", "是否允许允许开仓条件总开关\n针对所有持仓单", x, y, w, h);
   obg(p2 + "允许开仓", (b17允许开仓) ? cr : c0);
   x += d(w);
   Edit(B[inx],  p2 + "允许止损", (b17允许止损) ? "允许止损√" : "允许止损×", "是否允许允许条件止损总开关\n针对所有持仓单", x, y, w, h);
   obg(p2 + "允许止损", (b17允许止损) ? cr : c0);
   x += d(w);
   Edit(B[inx],  p2 + "允许止盈", (b17允许止盈) ? "允许止盈√" : "允许止盈×", "是否允许允许条件止盈总开关\n针对所有持仓单", x, y, w, h);
   obg(p2 + "允许止盈", (b17允许止盈) ? cr : c0);
   x += d(w);
   w=9.5;
   Edit(B[inx],  p2 + "允许移动止损", (b34移动止损) ? "允许移动止损√" : "允许移动止损×", "针对所有持仓单\n不停的修改止损位.", x, y, w, h);
   obg(p2 + "允许移动止损", (b34移动止损) ? cr : c0);
   x += d(w);
   w = 4;
   Edit(B[inx],  p2 + "s", "刷新", "刷新列表,删除多余订单", x, y,  w, h);
  }
//+------------------------------------------------------------------+
