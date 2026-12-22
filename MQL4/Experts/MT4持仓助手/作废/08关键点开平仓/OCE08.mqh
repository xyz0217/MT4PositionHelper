//关键点
void OCE08(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[8])
      return;
   if(id == CHARTEVENT_OBJECT_ENDEDIT)
     {
      string p2 = p  + "08_";
      if(sparam ==  p2 + "12")
        {
         G_lots = sd(otxt(sparam));
         if(G_lots < 0.01)
            G_lots = 0.01;
         otxt(p + "04_手", ds2(G_lots));
         otxt(p + "06_00", ds2(G_lots));
         otxt(sparam, ds2(G_lots));
        }
      if(sparam ==  p2 + "21")
        {
         i08lag = si(otxt(sparam));//重新写入
         otxt(sparam, is(i08lag));
        }
      if(sparam ==  p2 + "23")
        {
         i08redo = si(otxt(sparam));
         otxt(sparam, is(i08redo));
        }
      if(sparam ==  p2 + "25")
        {
         i08short = si(otxt(sparam));
         otxt(sparam, is(i08short));
        }
      if(sparam ==  p2 + "31")
        {
         i08gaptime = si(otxt(sparam));
         otxt(sparam, is(i08gaptime));
        }
      if(sparam ==  p2 + "33")
        {
         i08gaplevel = si(otxt(sparam));
         otxt(sparam, is(i08gaplevel));
        }
     }
   if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
     {
      string p2 = p  + "08_";
      if(sparam == p2 + "z")//缩放
        {
         bview08b = !bview08b;
         menu08();
         obg(sparam, (bview08b) ? c1 : c0);
        }
      if(sparam == p2 + "00")//周期
        {
         B[2] = !B[2];
         obg(sparam, (B[2]) ? c1 : c0);
         if(B[2])
           {
            bTFoff = true;
            menu02();
           }
         else
           {
            bTFoff = false;
            menu02();
           }
        }
      if(sparam == p2 + "01")//商品
        {
         B[2] = !B[2];
         obg(sparam, (B[3]) ? c1 : c0);
         if(B[2])
           {
            bsymoff = true;
            menu01();
           }
         else
           {
            bsymoff = false;
            menu01();
           }
         return;
        }
      if(sparam == p2 + "02")//大于小于
        {
         view0802(true);
         return;
        }
      if(sparam == p2 + "03")
        {
         B[7] = !B[7];
         menu07();
         return;
        }
      if(sparam == p2 + "04")//显示线
        {
         b08viewline = !b08viewline;
         a08viewline();
         menu20();
         if(b08viewline)
            obg(sparam, c1);
         else
            obg(sparam, c0);
         return;
        }
      if(sparam == p2 + "0200")//大于
        {
         i08dayu = 0;
         otxt(s + "02", otxt(sparam));
         view0802(false);
         menu08();
         return;
        }
      if(sparam == p2 + "0201")//小于
        {
         i08dayu = 1;
         otxt(s + "02", otxt(sparam));
         view0802(false);
         menu08();
         return;
        }
      if(sparam == p2 + "0202")//
        {
         i08dayu = 2;
         otxt(s + "02", otxt(sparam));
         view0802(false);
         menu08();
         return;
        }
      if(sparam == p2 + "0203")//接近
        {
         i08dayu = 3;
         otxt(s + "02", otxt(sparam));
         view0802(false);
         menu08();
         return;
        }
      if(sparam == p2 + "10")//
        {
         b08oc = !b08oc;
         if(b08oc)
            otxt(sparam, "开仓");
         else
            otxt(sparam, "平仓");
         return;
        }
      if(sparam == p2 + "11")//
        {
         b08bs = !b08bs;
         if(b08bs)
            otxt(sparam, "多单");
         else
            otxt(sparam, "空单");
         return;
        }
      if(sparam == p2 + "15")//提醒
        {
         b08warn0 = !b08warn0;
         warn0815(b08warn0);//显示提醒菜单选项
         提醒颜色();
         return;
        }
      if(sparam == p2 + "1501" || sparam == p2 + "1501b") //提醒
        {
         b08warn1 = !b08warn1;
         提醒颜色();
         return;
        }
      if(sparam == p2 + "1502" || sparam == p2 + "1502b") //提醒
        {
         b08warn2 = !b08warn2;
         提醒颜色();
         return;
        }
      if(sparam == p2 + "1503" || sparam == p2 + "1503b") //提醒
        {
         b08warn3 = !b08warn3;
         提醒颜色();
         return;
        }
      if(sparam == p2 + "16")//启动停止
        {
         b08start = !b08start;
         if(b08start)
           {
            otxt(p2 + "16", "启动√");
            obg(p2 + "16", cr);
           }
         else
           {
            otxt(p2 + "16", "停止×");
            obg(p2 + "16", c0);
           }
         return;
        }
      if(sparam == p2 + "22") //重复
        {
         b08redo = !b08redo;
         重复clr();
         return;
        }
      if(sparam == p2 + "20")
        {
         b08lag = !b08lag;
         滞后clr();
         return;
        }
      if(sparam == p2 + "41")
        {
         mouseguadan(true, KeyPrice); //挂多单
        }
      if(sparam == p2 + "42")
        {
         mouseguadan(false, KeyPrice); //挂多单
        }
     }
  }
//+------------------------------------------------------------------+
void 提醒颜色()
  {
   string p2 = p  + "08_";
   if(b08warn1 || b08warn2 || b08warn3)
     {
      otxt(p2 + "15", "提醒√");
      obg(p2 + "15", cr);
     }
   else
     {
      otxt(p2 + "15", "提醒×");
      obg(p2 + "15", c0);
     }
   if(b08warn1)
     {
      obg(p2 + "1501b", cr);
      otxt(p2 + "1501b", "R");
     }
   else
     {
      obg(p2 + "1501b", c0);
      otxt(p2 + "1501b", "Q");
     }
   if(b08warn2)
     {
      obg(p2 + "1502b", cr);
      otxt(p2 + "1502b", "R");
     }
   else
     {
      obg(p2 + "1502b", c0);
      otxt(p2 + "1502b", "Q");
     }
   if(b08warn3)
     {
      obg(p2 + "1503b", cr);
      otxt(p2 + "1503b", "R");
     }
   else
     {
      obg(p2 + "1503b", c0);
      otxt(p2 + "1503b", "Q");
     }
  }


//+------------------------------------------------------------------+
void 滞后clr()
  {
   string p2 = p + "08_20";
   if(b08lag && i08滞后次数 > 0)
     {
      obg(p2, cr); //启动颜色
      otip(p2, "滞后执行" + "\n已启用滞后执行,待归0后才开始执行\n" + s);
     }
   if(b08lag && i08滞后次数 <= 0)
     {
      obg(p2, cb);
      otip(p2, "滞后执行已归0,允许开始执行\n" + s);
     }
   if(!b08lag)
     {
      obg(p2, c0);
      otip(p2, "滞后执行已关闭,允许开始执行\n" + s);
     }
  }
//+------------------------------------------------------------------+
void 重复clr()
  {
   string p2 = p + "08_22";
   if(b08redo && i08重复次数 > 0)
     {
      obg(p2, cr);
      otip(p2, "已启用重复执行,待归0后停止运行\n" + s);
     }
   if(b08redo && i08重复次数 <= 0)
     {
      obg(p2, c1); //按下但是已归零
      otip(p2, "重复次数归0,已停止执行\n" + s);
     }
   if(!b08redo)
     {
      obg(p2, c0);
      otip(p2, "没有启用重复执行\n启动时允许运行\n" + s);
     }
  }
//+------------------------------------------------------------------+
