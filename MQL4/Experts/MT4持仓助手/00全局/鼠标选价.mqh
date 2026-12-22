//
int i03inx = 0;//分项功能序号
bool b03FollowMouse;//鼠标跟随启动
//图表事件
void OCEmouse(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
  /*  // 点击 二级菜单 “ 鼠标盈损 ” 时  启动 鼠标拖线 BUG修复
   if(B[14])//订单列表
     {
     
      int stLen = StringLen(p  + "14_ms");//用鼠标设置止盈止损
      if(StringFind(sparam, p  + "14_ms", 0) > -1) //选中订单号
        {
         b03FollowMouse = true;//启用鼠标拖线
         i03inx = 7;//鼠标拖线
         v14ticket = (int)StringSubstr(sparam, stLen);//从前置长度开始取订单号
        }
     }
     */
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      if(sparam == p  + "36_p42")
        {
         b03FollowMouse = true;
         i03inx = 1;//止损
        }
      if(sparam == p  + "36_p52")
        {
         b03FollowMouse = true;
         i03inx = 2;//止盈
        }
      if(sparam == p  + "03_鼠标挂多单")
        {
         b03FollowMouse = true;
         i03inx = 5;
        }
      if(sparam == p  + "03_鼠标挂空单")
        {
         b03FollowMouse = true;
         i03inx = 6;
        }
        //7在14订单列表OCE
      if(sparam == p  + "03_批量挂多")
        {
         b03FollowMouse = true;
         i03inx = 8;
        }
      if(sparam == p  + "03_批量挂空")
        {
         b03FollowMouse = true;
         i03inx = 9;
        }
      if(sparam == p  + "03_鼠标设止损")
        {
         i03inx = 11;
         b03FollowMouse = true;
        }
      if(sparam == p  + "03_鼠标设止盈")
        {
         i03inx = 12;
         b03FollowMouse = true;
        }
     }
   if(id == CHARTEVENT_MOUSE_MOVE && b03FollowMouse)
     {
      int      xm1     = (int)lparam;
      int      ym1     = (int)dparam;
      datetime dt    = 0;
      double   price = 0;
      int      window = 0;//窗口id
      if(ChartXYToTimePrice(0, xm1, ym1, window, dt, price))  //--- 依据日期/时间转换X和Y坐标
        {
         HLine(b03FollowMouse, price, p + "b03FollowMouse线", "当前价格 " + DoubleToStr(price, Digits()), Symbol() + " " + DoubleToStr(price, Digits()));
        }
      if(sparam == "1")
        {
         b03FollowMouse = false;
         d03Price = NormalizeDouble(price, Digits());
         ObjectDelete(0, p + "b03FollowMouse线");
         switch(i03inx)
           {
            case  1:
               i36止损价格 = d03Price;
               otxt(p + "36_p41", ds(d03Price));
               break;
            case  2:
               i36止盈价格 = d03Price;
               otxt(p + "36_p51", ds(d03Price));
               break;
            case  5:
               mouseguadan(true, d03Price); //03快捷开仓挂多单
               break;
            case  6:
               mouseguadan(false, d03Price); //03快捷开仓挂空单
               break;
            case  7:
               v14myst(d03Price);//鼠标设置止盈或止损
               break;
            case  8:
               v03批量挂单(true, b03上下, d03Price);
               break;
            case  9:
               v03批量挂单(false, b03上下, d03Price);
               break;
            case  10:
               break;
            case  11://03快捷操作 鼠标修改止盈止损
               SetSLTPgd(d03Price, b03挂单, true);
               break;
            case  12:
               SetSLTPgd(d03Price, b03挂单, false);
               break;
           }
         b03FollowMouse = false;//不起作用,报错的时候会显示
        }
     }
  }
//+------------------------------------------------------------------+
