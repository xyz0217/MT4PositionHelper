//图表事件
void OCE17(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[17])
      return;
   string p2 = p  + "17_";
   if(!f(sparam, p2))//如果有鼠标移动不可这样
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //选取订单号
     {
      if(StringFind(sparam, p2 + "list", 0) > -1) //选中序号
        {
         int stLen = StringLen(p2 + "list"); //前置长度
         int index = (int)StringSubstr(sparam, stLen, 2); //从前置长度开始取序号
         if(index < zs15)
            v15显示(index);
         return;
        }
      if(sparam == p2 + "隐藏列")
        {
         b17viewsetall = !b17viewsetall;
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "s")//刷新
        {
         v15清理已止损的结构();
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "全部单")
        {
         a17待执行 = "全部";
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "未开仓")
        {
         a17待执行 = "待开仓";
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "已开仓")
        {
         a17待执行 = "待平仓";
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "不管理")
        {
         a17待执行 = "不管理";
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "上一页")
        {
         ye1 -= i17行数;
         if(ye1 < 0)
            ye1 = 0;
         ye2 = ye1 + i17行数;
         if(ye2 < ye1 + i17行数)
            ye2 = ye1 + i17行数;
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "下一页")
        {
         ye1 += i17行数;
         if(ye1 > zs15 - i17行数)
            ye1 = zs15 - i17行数;
         ye2 = ye1 + i17行数;
         if(ye2 > zs15)
            ye2 = zs15;
         del(p2);
         menu17();
         return;
        }
      if(sparam == p2 + "允许开仓")
        {
         b17允许开仓 = !b17允许开仓;
         obg(p2 + "允许开仓", (b17允许开仓) ? cr : c0);
         otxt(sparam, (b17允许开仓) ? "允许开仓√" : "允许开仓×");
         return;
        }
      if(sparam == p2 + "允许止损")
        {
         b17允许止损 = !b17允许止损;
         obg(p2 + "允许止损", (b17允许止损) ? cr : c0);
         otxt(sparam, (b17允许止损) ? "允许止损√" : "允许止损×");
         return;
        }
      if(sparam == p2 + "允许止盈")
        {
         b17允许止盈 = !b17允许止盈;
         obg(p2 + "允许止盈", (b17允许止盈) ? cr : c0);
         otxt(sparam, (b17允许止盈) ? "允许止盈√" : "允许止盈×");
         return;
        }
      if(sparam == p2 + "允许移动止损")
        {
         b34移动止损 = !b34移动止损;
         obg(sparam, (b34移动止损) ? cr : c0);
         otxt(sparam, (b34移动止损) ? "允许移动止损√" : "允许移动止损×");
         return;
        }
      for(int i = 0; i < zs17; i++)
        {
         if(sparam == p2 + its(i) && b17viewsetall)
           {
            b17view[i] = !b17view[i];
            obg(sparam, (b17view[i]) ? c1 : c0);
            otxt(sparam, (b17view[i]) ? a17txt[i][1] + "√" : a17txt[i][1] + "×");
            return;
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //编辑框
     {
      if(sparam == p2 + "行数")
        {
         i17行数 = si(otxt(sparam));
         if(i17行数 < 5)
            i17行数 = 5;
         ObjectsDeleteAll(0, p2);
         //otxt(sparam, is(i17行数));
         menu17();
         return;
        }
      for(int i = 6; i < 10; i++)
        {
         if(sparam == p2 + its(i) + "注释宽度")
           {
            a17w[i] = si(otxt(sparam));
            if(a17w[i] < 4)
               a17w[i] = 4;
            menu17();
            return;
           }
        }
     }
  }
//+------------------------------------------------------------------+
