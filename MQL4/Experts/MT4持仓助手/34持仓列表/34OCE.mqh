//图表事件
void OCE34(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[34])
      return;
   string p2 = p  + "34_";
   if(id == CHARTEVENT_OBJECT_CLICK) //选取订单号
     {
      if(sparam == p2 + "移动止损")
        {
         b34移动止损 = !b34移动止损;
         otxt(sparam, (b34移动止损) ? "已启用移动止损" : "已停止移动止损");
         obg(sparam, (b34移动止损) ? cr : c0);
         return;
        }
      if(sparam == p2 + "隐藏列")
        {
         b34viewsetall = !b34viewsetall;
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "s" || sparam == p2 + "s2") //刷新
        {
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "全部")
        {
         a34类型 = "全部";
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "多单")
        {
         a34类型 = "多单";
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "空单")
        {
         a34类型 = "空单";
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "挂单")
        {
         a34类型 = "挂单";
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "上一页")
        {
         a34ye1 -= i34行数;
         if(a34ye1 < 0)
            a34ye1 = 0;
         a34ye2 = a34ye1 + i34行数;
         if(a34ye2 < a34ye1 + i34行数)
            a34ye2 = a34ye1 + i34行数;
         del(p2);
         menu34();
         return;
        }
      if(sparam == p2 + "下一页")
        {
         int iOrders = OrdersTotal();
         a34ye1 += i34行数;
         a34ye2 += i34行数;
         if(a34ye1 > iOrders - i34行数)
           {
            a34ye1 = iOrders - i34行数;
            a34ye2 = a34ye1 + i34行数;
           }
         if(a34ye2 > iOrders)
            a34ye2 = a34ye1 + i34行数;
         del(p2);
         menu34();
         return;
        }
      for(int i = 0; i < zs34 - 3; i++)
        {
         if(sparam == p2 + its(i) && b34viewsetall)
           {
            b = b34view[i] = !b34view[i];
            obg(sparam, (b) ? c1 : c0);
            otxt(sparam, (b) ? a34txt[i][1] + "√" : a34txt[i][1] + "×");
            return;
           }
        }
      if(sparam == p2 + "盈损" && b34viewsetall)
        {
         b = b34view[5] = !b34view[5];
         obg(sparam, (b) ? c1 : c0);
         return;
        }
      if(sparam == p2 + "_止损" && b34viewsetall)
        {
         b = b34view[6] = !b34view[6];
         obg(sparam, (b) ? c1 : c0);
         otxt(sparam, (b) ? "止损√" : "止损×");
         return;
        }
      if(sparam == p2 + "_止盈" && b34viewsetall)
        {
         b = b34view[7] = !b34view[7];
         obg(sparam, (b) ? c1 : c0);
         otxt(sparam, (b) ? "止盈√" : "止盈×");
         return;
        }
      if(f(sparam, p2 + "止损")) //选中订单号
        {
         int stLen = l(p2 + "止损");//前置长度
         string ticket = StringSubstr(sparam, stLen);//从前置长度开始取订单号
         B[35] = true;
         a35tick(ticket);
         menu35(ticket);
         return;
        }
      if(f(sparam, p2 + "list")) //选中序号
        {
         select_tickct = sub(sparam, l(p2 + "list"), 9); //从前置长度开始取序号
         B[35] = true;
         menu35();
         a35tick(select_tickct);
           return;}
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2 + "注释宽度")
        {
         a34w[4] = si(otxt(sparam));
         menu34();
           return;}
      if(sparam == p2  + "行数")//手数
        {
         i34行数  = si(otxt(sparam));
         if(i34行数 < 5)
            i34行数 = 5;
         del(p2);
         menu34();
           return;}
      if(sparam == p2  + "参数")//手数
        {
         a35txt[7]  = otxt(sparam);
         a35保存();
           return;}
      if(sparam == p2  + "止损注释")//手数
        {
         a35txt[9]  = otxt(sparam);
         a35保存();
           return;}
     }
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
