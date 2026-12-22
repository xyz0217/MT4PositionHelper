//结构 订单范围
struct  struct_dingdanfanwei
  {
   bool              all;
   bool              b0;
   bool              b1;
   bool              b2;
   bool              b3;
   bool              b42fuxuan;
   bool              b42ziding;
   double            d42dy;
   double            d42xy;
  } jg23[zs23];
//订单范围结构转录
void v23结构转录(const int i)
  {
   jg23[i].all = all_current;
   jg23[i].b0 = b42[0];
   jg23[i].b1 = b42[1];
   jg23[i].b2 = b42[2];
   jg23[i].b3 = b42[3];
   jg23[i].b42fuxuan = b42fuxuan;
   jg23[i].b42ziding = b42ziding;
   jg23[i].d42dy = d42dy;
   jg23[i].d42xy = d42xy;
  }
//返回订单范围状态
string v23范围显示(const int i)
  {
   string txt;
   if(jg23[i].all)
      txt += "全";
   if(jg23[i].b0)
      txt += "多";
   if(jg23[i].b1)
      txt += "空";
   if(jg23[i].b2 || jg23[i].b3)
      txt += "挂";
   if(jg23[i].d42dy != 0)
      txt += "大";
   if(jg23[i].d42xy != 0)
      txt += "小";
   if(jg23[i].b42fuxuan)
      txt += "复";
   if(jg23[i].b42ziding)
      txt += "自";
   return(txt);
  }
//+------------------------------------------------------------------+
void v23隐藏(const int i)
  {
   string p2 = p + "23_";
   if(I23[i][05] == 0)
     {
      ObjectSetInteger(0, p2 + its(i) + "07", OBJPROP_TIMEFRAMES, OBJ_ALL_PERIODS);
      ObjectSetInteger(0, p2 + its(i) + "08", OBJPROP_TIMEFRAMES, OBJ_ALL_PERIODS);
      ObjectSetInteger(0, p2 + its(i) + "09", OBJPROP_TIMEFRAMES, OBJ_NO_PERIODS);
      ObjectSetInteger(0, p2 + its(i) + "10", OBJPROP_TIMEFRAMES, OBJ_NO_PERIODS);
     }
   else
     {
      ObjectSetInteger(0, p2 + its(i) + "07", OBJPROP_TIMEFRAMES, OBJ_NO_PERIODS);
      ObjectSetInteger(0, p2 + its(i) + "08", OBJPROP_TIMEFRAMES, OBJ_NO_PERIODS);
      ObjectSetInteger(0, p2 + its(i) + "09", OBJPROP_TIMEFRAMES, OBJ_ALL_PERIODS);
      ObjectSetInteger(0, p2 + its(i) + "10", OBJPROP_TIMEFRAMES, OBJ_ALL_PERIODS);
     }
  }
//+------------------------------------------------------------------+
