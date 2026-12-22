//+------------------------------------------------------------------+
void OCE15(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[15])
      return;
   string p2 = p + "15_";
   if(!f(sparam, p2))//如果有鼠标移动不可这样
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p2 + "A03")
        {
         if(s15edit1[1] != "")//1.id
            if(s15edit1[3] != "待开仓" && s15edit1[3] != "待平仓" && s15edit1[3] != "不管理")
               s15edit1[3] = "不管理";
            else
               if(s15edit1[3] == "不管理")
                  s15edit1[3] = "待开仓";
               else
                  if(s15edit1[3] == "待开仓")
                     s15edit1[3] = "待平仓";
                  else
                     if(s15edit1[3] == "待平仓")
                        s15edit1[3] = "不管理";
         otxt(sparam, s15edit1[3]);
         待开仓可编辑();
         v15保存();
         return;
        }
      if(s15edit1[1] != "" && StringLen(s15edit1[0]) < 8)//有id,没有订单号.待开单
        {
         if(sparam == p2 + "A04")
           {
            s15edit1[4] = Symbol();//写入交易品种
            otxt(p2 + "A04", s15edit1[4]);//显示货币名
            v15保存();
           }
         if(sparam == p2 + "A05" && s15edit1[3] == "待开仓")//类型
           {
            if(s15edit1[5] != "开多" && s15edit1[5] != "开空")
               s15edit1[5] = "开多";
            else
               if(s15edit1[5] == "开多")
                  s15edit1[5] = "开空";
               else
                  if(s15edit1[5] == "开空")
                     s15edit1[5] = "开多";
            otxt(sparam, s15edit1[5]);
            s15edit2[13] = "3";
            s15edit2[14] = "15";
            otxt(p2 + "B13", s15edit2[13]);
            otxt(p2 + "B14", s15edit2[14]);
            s15edit1[12] = "0";
            otxt(p2 + "A12", s15edit1[12]);//时间重置
            v15保存();
            return;
           }
         if(sparam == p2 + "A13" && s15edit1[3] == "待开仓")//重复时间限制
           {
            s15edit1[13] = "0";
            otxt(p2 + "A13", s15edit1[13]);
           }
        }
      if(sparam == p2 + "B03")
        {
         B[7] = true;
         b15开仓依据 = true;
         b15止损依据 = false;
         b15止盈依据 = false;
         obg(p2 + "B03", (b15开仓依据) ? c1 : c0);
         obg(p2 + "C03", (b15止损依据) ? c1 : c0);
         obg(p2 + "D03", (b15止盈依据) ? c1 : c0);
         menu07();
         return;
        }
      if(sparam == p2 + "C03")
        {
         B[7] = true;
         b15开仓依据 = false;
         b15止损依据 = true;
         b15止盈依据 = false;
         obg(p2 + "B03", (b15开仓依据) ? c1 : c0);
         obg(p2 + "C03", (b15止损依据) ? c1 : c0);
         obg(p2 + "D03", (b15止盈依据) ? c1 : c0);
         menu07();
         return;
        }
      if(sparam == p2 + "D03")
        {
         B[7] = true;
         b15开仓依据 = false;
         b15止损依据 = false;
         b15止盈依据 = true;
         obg(p2 + "B03", (b15开仓依据) ? c1 : c0);
         obg(p2 + "C03", (b15止损依据) ? c1 : c0);
         obg(p2 + "D03", (b15止盈依据) ? c1 : c0);
         menu07();
         return;
        }
      if(sparam == p  + "15_view")//隐藏列
        {
         b15view = !b15view;
         del(p  + "15_");
         menu15();
         return;
        }
      if(b15view)//隐藏列
        {
         for(int i = 0; i < zs15a; i++)
           {
            if(sparam == p  + "15_" + ostr1[i][0] + "txt")
              {
               bview1[i] = !bview1[i];
               del(p  + "15_");
               menu15();
               return;
              }
           }
         for(int i = 0; i < zs15b; i++)
           {
            if(sparam == p  + "15_" + ostr2[i][0] + "txt")
              {
               bview2[i] = !bview2[i];
               obg(sparam, (bview2[i]) ? c1 : c0);
               del(p  + "15_");
               menu15();
               return;
              }
           }
         for(int i = 0; i < zs15c; i++)
           {
            if(sparam == p  + "15_" + ostr3[i][0] + "txt")
              {
               bview3[i] = !bview3[i];
               del(p  + "15_");
               menu15();
               return;
              }
           }
         for(int i = 0; i < zs15d; i++)
           {
            if(sparam == p  + "15_" + ostr4[i][0] + "txt")
              {
               bview4[i] = !bview4[i];
               del(p  + "15_");
               menu15();
               return;
              }
           }
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      if(sparam == p2  + "A02")//注释
         s15edit1[2]  = otxt(sparam);
      if(sparam == p2  + "A06")//手数
         s15edit1[6]  = otxt(sparam);
      if(sparam == p2  + "A12")//魔术号
         s15edit1[12] = otxt(sparam);
      if(sparam == p2  + "B01")
         s15edit2[1] = otxt(sparam);
      if(sparam == p2  + "B11")
         s15edit2[11] = otxt(sparam);
      if(sparam == p2  + "B12")
         s15edit2[12] = otxt(sparam);
      if(sparam == p2  + "B13")
         s15edit2[13] = otxt(sparam);
      if(sparam == p2  + "B14")
         s15edit2[14] = otxt(sparam);
      if(sparam == p2  + "B15")
         s15edit2[15] = otxt(sparam);
      if(sparam == p2  + "B16")
         s15edit2[16] = otxt(sparam);
      if(sparam == p2  + "C01")
         s15edit3[1] = otxt(sparam);
      if(sparam == p2  + "C11")
         s15edit3[11] = otxt(sparam);
      if(sparam == p2  + "C12")
         s15edit3[12] = otxt(sparam);
      if(sparam == p2  + "D01")
         s15edit4[1] = otxt(sparam);
      if(sparam == p2  + "D11")
         s15edit4[11] = otxt(sparam);
      if(sparam == p2  + "D12")
         s15edit4[12] = otxt(sparam);
      if(StringFind(sparam, p2, 0) > -1)//如果编辑包含p+15_,则执行保存
         v15保存();//将修改的内容保存到结构数组
     }
  }
//
void 待开仓可编辑()
  {
   if(StringLen(s15edit1[2]) < 8 && s15edit1[3] == "待开仓")
     {
      ObjectSetInteger(0, p + "15_A02", OBJPROP_READONLY, false);
      ObjectSetInteger(0, p + "15_A06", OBJPROP_READONLY, false);
      ObjectSetInteger(0, p + "15_A12", OBJPROP_READONLY, false);
      obg(p + "15_A02", clre);
      obg(p + "15_A06", clre);
      obg(p + "15_A12", clre);
     }
   else
     {
      ObjectSetInteger(0, p + "15_A02", OBJPROP_READONLY, true);
      ObjectSetInteger(0, p + "15_A06", OBJPROP_READONLY, true);
      ObjectSetInteger(0, p + "15_A12", OBJPROP_READONLY, true);
      obg(p + "15_A02", c0);
      obg(p + "15_A06", c0);
      obg(p + "15_A12", c0);
     }
  }
//
