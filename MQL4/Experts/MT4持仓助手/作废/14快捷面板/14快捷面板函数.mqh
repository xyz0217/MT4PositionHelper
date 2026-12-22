//+------------------------------------------------------------------+
bool 排序(const  string o_name, const long &lparam, const double &dparam, const string sparam)
  {
   if(!mo_drag)//没移动才执行
     {
      int o_x = (int)ObjectGetInteger(0, o_name, OBJPROP_XDISTANCE);
      int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
      int o_w = (int)ObjectGetInteger(0, o_name, OBJPROP_XSIZE);
      int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
      if((lparam > o_x  && lparam  < o_x + o_w) && (dparam > o_y  && dparam  < o_y + o_h))
        {
         ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, false);//关闭滚动背景图表
         if(sparam == "1" && mo_drag == false)
           {
            pyx = (int)lparam - o_x;
            pyy = (int)dparam - o_y;
            mo_name = o_name;
            mo_drag = true;
           }
        }
     }
   if(mo_drag && sparam == "1")
     {
      if(mo_name == o_name)//这一步必须要有,不能与上边组合
        {
         //坐标修正与保存
         dn_name = o_name;
         交替开始 = true;
         return(true);
        }
     }
   else
     {
      mo_drag = false;
      mo_name = "";
      ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, true);//拖动后重启滚动背景图表
      return(false);
     }
   return(false);
  }
////子菜单的拖动,主功能函数
//bool 缩放(const int i, const  string o_name, const long &lparam, const double &dparam, const string sparam)
//  {
//   int o_x = (int)ObjectGetInteger(0, o_name, OBJPROP_XDISTANCE);
//   int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
//   int o_w = (int)ObjectGetInteger(0, o_name, OBJPROP_XSIZE);
//   int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
//   if(!mo_drag)
//     {
//      if((lparam > o_x  && lparam  < o_x + o_w) && (dparam > o_y  && dparam  < o_y + o_h))
//        {
//         ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, false);//关闭滚动背景图表
//         if(sparam == "1" && mo_drag == false)
//           {
//            pyx = (int)lparam - o_x;
//            pyy = (int)dparam - o_y;
//            mo_name = o_name;
//            mo_drag = true;
//            pyl = int(dparam);
//           }
//        }
//     }
//   if(mo_drag && sparam == "1")
//     {
//      if(mo_name == o_name)//这一步必须要有,不能与上边组合,防止多个可移动对象串联
//        {
//         double  偏移量 = (dparam - pyl);
//         py = (int)(偏移量 / 50) + 1 ;
//         G_zt = G_zt + G_ztpy ;
//         if(zt < 6)
//            G_zt = 6;
//         if(zt > 30)
//            G_zt = 30;
//         menu5();
//         return(true);
//        }
//     }
//   else
//     {
//      mo_drag = false;
//      mo_name = "";
//      ChartSetInteger(0, CHART_MOUSE_SCROLL, 0, true);//拖动后重启滚动背景图表
//      return(false);
//     }
//   return(false);
//  }
//交替
bool 交替(const int j, const  string o_name, const long &lparam, const double &dparam)
  {
   int o_y = (int)ObjectGetInteger(0, o_name, OBJPROP_YDISTANCE);
   int o_h = (int)ObjectGetInteger(0, o_name, OBJPROP_YSIZE);
   if(dparam > o_y   && dparam  < o_y + o_h)
     {
      松开j = j;
      交替开始 = false;
      return(true);
     }
   return(false);
  }
//主面板
void 交换ij(const int i, const  int j)
  {
   int k = 0;
   int i2 = 0, j2 = 0;
   for(k = 0 ; k < kjzs; k++)
     {
      if(i == m_i[k])
         i2 = k;
      if(j == m_i[k])
         j2 = k;
     }
   mySwap = m_i[j2];//先保存松开的位置的内容
   m_i[j2]  = m_i[i2];//松开保存为按下按钮
   m_i[i2] = mySwap;
  }
//+------------------------------------------------------------------+
