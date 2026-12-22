//
#define zs31 5 //主菜单数量
int  i31;//单选按钮
string T31[zs31][2] =//T31[i31][0]
  {
     {"未选择", "未选择"},
     {"长线单", "长线单"}, {"短线单", "短线单"},
     {"趋势单", "趋势单"}, {"震荡单", "震荡单"},
  };
//
void OnInit31()
  {
   if(!B[31])
      return;
  }
//+------------------------------------------------------------------+
void  OnTick31()
  {
  }
//+------------------------------------------------------------------+
void OCE31(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[31])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      string p2 = p + "31_";
      if(f(sparam, p2))
         for(int i = 0; i < zs31; i++)
           {
            if(sparam == p2 + its(i))
              {
               obg(p2 + its(i31), c0);//取消之前颜色
               obg(sparam, c1);//选中的颜色
               i31 = i;
               return;
              }
           }
     }
  }
//系统显示31
void menu31()
  {
   int inx = 31;
   string p2 = p + "31_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 10;
   double h = gh, x = X[inx], y = Y[inx],  x1 = x;
   Edit(B[inx],  p2 + "x", "r",  "关闭", X[inx], Y[inx],  h, h);  //Wingdings
   Edit(B[inx], p2 + "m", "31 自定类别", "自定义订单类别,未完成", X[inx] + d(h), Y[inx], w - h, h);
   xm(31);
   w = 10;
   for(int i = 0; i < zs31; i++)
     {
      if(fmod(i, 1) == 0)
        {
         x = x1;
         y += d(h);
        }
      Edit(B[inx], p2 + its(i), T31[i][0],  T31[i][1], x, y, w, h);
      x += d(w);
     }
   obg(p2 + its(i31), c1);
//Edit(B[inx], p2 + "07", "亏损单", "", x, y, w, h);
  }
//+------------------------------------------------------------------+
