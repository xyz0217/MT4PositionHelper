//#define zs42 12 //主菜单数量
bool all_current;//全部/当前
bool b42[4];
bool b42fuxuan;
bool b42ziding;
double d42dy = 0;//获利大于
double d42xy = 0;//获利小于
//fw42(fh);
void fw42(const int fh)//文件写
  {
   for(int i = 0; i < 4; i++)
      FileWrite(fh, b42[i]);
   FileWrite(fh, all_current);
   FileWrite(fh, b42fuxuan);
   FileWrite(fh, b42ziding);
   FileWrite(fh, d42dy);
   FileWrite(fh, d42xy);
  }
//fr42(fh);
void fr42(const int fh)//文件读
  {
   for(int i = 0; i < 4; i++)
      b42[i] = sb(FileReadString(fh));
   all_current = sb(FileReadString(fh));
   b42fuxuan = sb(FileReadString(fh));
   b42ziding = sb(FileReadString(fh));
   d42dy = (double)(FileReadString(fh));
   d42xy = (double)(FileReadString(fh));
  }
//返回订单范围状态
string v42t()
  {
   string txt;
   if(all_current)
      txt += "全";
   if(b42[0])
      txt += "多";
   if(b42[1])
      txt += "空";
   if(b42[2] || b42[3])
      txt += "挂";
   if(d42dy != 0)
      txt += "大";
   if(d42xy != 0)
      txt += "小";
   if(b42fuxuan)
      txt += "复";
   if(b42ziding)
      txt += "自";
   return(txt);
  }
//
void OnInit42()
  {
   if(!B[42])
      return;
  }
//
void  OnTick42()
  {
  }
//
void OCE42(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[42])
      return;
   string p2 = p + "42_";
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      for(int i = 0; i < 4; i++)
        {
         if(sparam == p2 + "type" + its(i))
           {
            b42[i] = !b42[i];
            obg(sparam, b42[i] ? c1 : c0);
            return;
           }
        }
      if(sparam == p2 + "current")
        {
         all_current = !all_current;
         obg(p2 + "current", all_current ? c0 : c1);
         obg(p2 + "all", all_current ? c1 : c0);
         return;
        }
      if(sparam == p2 + "all")
        {
         all_current = !all_current;
         obg(p2 + "current", all_current ? c0 : c1);
         obg(p2 + "all", all_current ? c1 : c0);
         return;
        }
      if(sparam == p2 + "41")//复选订单
        {
         B[28] = !B[28];
         menu28();
         return;
        }
      if(sparam == p2 + "42")//启用复选订单
        {
         b42fuxuan = !b42fuxuan;
         obb(sparam, b42fuxuan);
         otxt(sparam, "启用" + bx(b42fuxuan));
         return;
        }
      if(sparam == p2 + "51")//自定类别
        {
         B[31] = !B[31];
         menu31();
         return;
        }
      if(sparam == p2 + "52")//启用
        {
         b42ziding = !b42ziding;
         obb(sparam, b42ziding);
         otxt(sparam, "启用" + bx(b42ziding));
         return;
        }
      if(B[36] && f(sparam, p2))
         otxt(p + "36_01", v42t());
      if(B[41] && f(sparam, p2))
         otxt(p + "41_dd", v42t());
      if(B[23] && f(sparam, p2))
        {
         v23结构转录(i23选范围);
         otxt(p + "23_" + its(i23选范围) + "08", v23范围显示(i23选范围));
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p2 + "22")//大于
        {
         d42dy = si(otxt(sparam));
         otxt(p2 + "23", bx(d42dy != 0));
         obg(p2 + "23", (d42dy != 0) ? cr : c0);
         return;
        }
      if(sparam == p2 + "32")//小于
        {
         d42xy = si(otxt(sparam));
         otxt(p2 + "33", bx(d42xy != 0));
         obg(p2 + "33", (d42xy != 0) ? cr : c0);
         return;
        }
     }
  }
//
void menu42()
  {
   int inx = 42;
   string p2 = p + "42_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   if(!b42[0] && !b42[1] && !b42[2] && !b42[3])
      b42[0] = b42[1] = true;
   double w = 14;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", x, y,  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "42 订单范围", "未完成", x + d(h), y, w - h, h);
   xm(42);
   y += d(h);
   w = 8;
   Edit(B[inx], p2 + "current", Symbol(),  "以当前图表对应商品名为准", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "all", "全部订单", "全部订单\n如果不是基于当前图表\n价格不对应当前图表\n价格容易出错谨慎选择", x, y, w, h);
   obg(p2 + "current", all_current ? c0 : c1);
   obg(p2 + "all", all_current ? c1 : c0);
   x = x1;
   y += d(h);
   w = 3.5;//复选
   Edit(B[inx], p2 + "type00", "多单",  "多单", x, y, w, h);
   obg(p2 + "type00", b42[0] ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "type01", "空单",  "空单", x, y, w, h);
   obg(p2 + "type01", b42[1] ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "type02", "挂多",  "挂多", x, y, w, h);
   obg(p2 + "type02", b42[2] ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "type03", "挂空",  "挂空", x, y, w, h);
   obg(p2 + "type03", b42[3] ? c1 : c0);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "21", "获利大于",  "获利大于等于", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "22", ds2(d42dy),  "获利大于等于,0为停用", x, y, w, h, false);
   x += d(w);
   w = 1;
   Edit(B[inx], p2 + "23", bx(d42dy != 0), "非0时启动,0为关闭", x, y, w, h);
   obg(p2 + "23", (d42dy != 0) ? cr : c0);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "31", "获利小于",  "获利小于等于", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "32", ds2(d42xy),  "获利小于等于,0为停用", x, y, w, h, false);
   x += d(w);
   w = 1;
   Edit(B[inx], p2 + "33", bx(d42xy != 0), "非0时启动,0为关闭", x, y, w, h);
   obg(p2 + "33", (d42xy != 0) ? cr : c0);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "41", "复选订单", "复选订单\n仅操作选中的订单\n其他跳过", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "42", bxx(p2 + "42", b42fuxuan), "复选订单\n仅操作选中的订单\n其他跳过", x, y, w, h);
   bxx(p2 + "42", b42fuxuan);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "51", "自定类别", "自定类别\n仅操作自定类别的订单\n其他跳过", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "52", bxx(p2 + "52", b42ziding), "自定类别\n仅操作自定类别的订单\n其他跳过", x, y, w, h);
   bxx(p2 + "52", b42ziding);
  }
//
