//
bool bl[7];
//主菜单按钮事件
void OCE_mm(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(tickSound)
         PlaySound("tick");
      for(int i = 1; i < mzs; i++)
        {
         if(sparam == p + "m" + its(i)) //如果是菜单项
           {
            mainbclr(sparam, i);//主菜单变色
            if(i == 41)
              {
               B[40] = B[41];
               menu40();
              }
            menu(i);//打开子菜单
            return;
           }
        }
      for(int i = 0; i < mzs; i++)//3行主菜单显示隐藏
        {
         if(sparam == p  + "bl" + is(i))
           {
            bl[i] = !bl[i];//显示/隐藏
            del(p  + "m");
            Mainmenu();
            return;
           }
        }
     }
  }

//主菜单
void Mainmenu()
  {
   double x = X[0], y = Y[0], x1 = x;
   double  w = 1.5, h = gh; //宽度字体的3倍
   Edit(true, p  + "m", "§", "移动 感谢 原作者 无名 的 无私奉献 原作者 QQ 364191868 \n大佬写的太牛了 我本来只是想提取一段代码 发现作者写的是系统化的模块 无法分离 只能全添加进来了 以后我会慢慢修改哈",  x, y, w, h);
   obg(p  + "m", clrm);
   x += d(w);
   w = 1.5;
   Edit(true, p  + "zoom", "2", "显示/隐藏 感谢 原作者 无名 的 无私奉献 原作者 QQ 364191868 \n大佬写的太牛了 我本来只是想提取一段代码 发现作者写的是系统化的模块 无法分离 只能全添加进来了 以后我会慢慢修改哈",  x, y, w, h);  //隐藏开关
   oft(p + "zoom", "Webdings");
   x += d(w);
   w = h / 2;
   Edit(B[0], p  + "f+", "+", "放大+ 复盘模式下移动面板 加载辅助指标后 需要把复盘速度调快一点 按住左键缓慢的移动 ", x, y, w, h / 2);
   Edit(B[0], p  + "f-", "-", "缩小- 复盘模式下移动面板 加载辅助指标后 需要把复盘速度调快一点 按住左键缓慢的移动",  x, y + d(h / 2), w, h / 2);
   x += d(w);
   Edit(B[0], p  + "c+", "+", "改变颜色+", x, y, w, h / 2);
   Edit(B[0], p  + "c-", "-", "改变颜色-",  x, y + d(h / 2), w, h / 2);
   x += d(w);
   s = Symbol();
   w = StringLen(s) / 1.2;
   Edit(B[0],  p + "m01", s, "改变当前图表货币对", x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[0],  p + "m03", "快捷操作", "快捷操作", x, y, w, h);
   x += d(w);
   Edit(B[0], p + "m41", "关键操作", " ",  x, y, w, h);
   x += d(w);
   w = 5;
   Edit(B[0],  p + "m10", "风险控制", "风险控制", x, y, w, h);
   x += d(w);
   Edit(B[0], p + "m36", "止损止盈", " ",  x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[0],  p + "bl0", "操作", "临时可操作内容", x, y, w, h);
   x += d(w);
   Edit(B[0],  p + "bl1", "设置", "参数设置", x, y, w, h);
   x += d(w);
   Edit(B[0],  p + "bl2", "显示", "显示", x, y, w, h);
   x += d(w);
   w = 1;
   Edit(B[0],  p + "bl3", "3", "3 子菜单", x, y, w, h);
   x += d(w);
   Edit(B[0],  p + "bl4", "4", "4 复合订单管理", x, y, w, h);
   x += d(w);
   Edit(B[0],  p + "bl5", "5", "5 未完成", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[0],  p + "bl6", "短线追单", "短线追单 未完成", x, y, w, h);
   obg(p + "bl0", (bl[0]) ? c1 : c0);
   obg(p + "bl1", (bl[1]) ? c1 : c0);
   obg(p + "bl2", (bl[2]) ? c1 : c0);
   obg(p + "bl3", (bl[3]) ? c1 : c0);
   obg(p + "bl4", (bl[4]) ? c1 : c0);
   obg(p + "bl5", (bl[5]) ? c1 : c0);
   obg(p + "bl6", (bl[6]) ? c1 : c0);
   x += d(w);
   w = 1.5;
   Edit(B[0], p  + "m2", "§", "移动",  x, y, w, h);
   obg(p  + "m2", clrm);
   if(bl[0])//操作
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls0", "0", "0设置", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0], p + "m27", "斐波那契", "斐波那契专区",  x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m05", "选项平仓", "选项平仓", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m04", "时间平仓", "收线平仓与定时清仓", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m14", "鼠标盈损", "订单用鼠标设置止盈止损位置", x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m08", "周期共振", "周期共振提醒与开仓",  x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m22", "趋势识别", "趋势提醒与开仓", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m23", "关键列表", "", x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m39", "单名风控", "针对单独的持仓名进行风控平仓",  x, y, w, h);
      x += d(w);
     }
   if(bl[1])//设置
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls1", "1", "1设置", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0],  p + "m06", "参数设置", "参数设置", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m12", "系统显示", "系统显示", x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m20", "颜色列表", "颜色设置",  x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m24", "线形列表", " ", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m16", "鼠标取值", "鼠标取值", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m09", "风险计算", "风险计算", x, y, w, h);
      x += d(w);
     }
   if(bl[2])//显示
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls2", "2", "2显示", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0],  p + "m11", "绘图画线", "绘图画线", x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m25", "报价序列", "每个tick价的增减点数",  x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m13", "方向识别", "方向识别", x, y, w, h);
      x += d(w);
      w = 8;
      Edit(B[0],  p + "m26", "持仓单统计", "持仓单统计", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0], p + "m32", "账户信息", "账户与商品信息",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m30", "单个标签", "单个标签",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m38", "本地时间", " ",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m43", "波动比", "波动比排名",  x, y, w, h);
      x += d(w);
     }
   if(bl[3])//子菜单
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls3", "3", "3子菜单", x, y, w, h);
      x += d(w);
      w = 3;
      Edit(B[0],  p + "m02", TF_view[tfi], "程序对应的周期", x, y, w, h);
      x += d(w);
      w = 4.5;
      Edit(B[0],  p + "m19", "颜色卡", "颜色选项卡",  x, y, w, h);
      x += d(w);
      w = 4;
      Edit(B[0], p + "m21", "线型", "修改线型",  x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0], p + "m33", "均线设置", "均线设置",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m37", "ATR振幅", " ",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m40", "关键点2", " ",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m42", "订单范围", " ",  x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m07", "单名列表", "持仓订单名列表", x, y, w, h);
      x += d(w);
      w = 3.5;
      Edit(B[0], p + "m18", "说明", "说明",  x, y, w, h);
      x += d(w);
     }
   if(bl[4])//结构列表
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls4", "4", "4复合订单管理", x, y, w, h);
      x += d(w);
      w = 7;
      Edit(B[0], p + "m34", "持仓单列表", "持仓单列表管理",  x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0],  p + "m35", "止损修改", "止损修改", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m17", "结构列表", "结构列表\n不要乱动", x, y, w, h);
      x += d(w);
      Edit(B[0],  p + "m15", "结构修改", "结构修改\n不要乱动", x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m28", "复选订单", "复选订单号",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m31", "自定类型", "自定义订单类型",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m45", "简单注释", "简单注释",  x, y, w, h);
      x += d(w);
     }
   if(bl[5])
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls5", "5", "5未完成", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0], p + "m44", "临时脚本", "临时脚本",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m46", "未完成", "关键点预警",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m47", "划线平仓", "划线平仓",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m48", "返佣统计", "用于统计交易量,计算返佣",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m49", "方向", "显示多周期方向",  x, y, w, h);
      x += d(w);
     }
   if(bl[6])
     {
      x = x1;
      y += d(h);
      w = 1;
      Edit(B[0],  p + "mls6", "6", "短线追单 未完成", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[0], p + "m61", "追多", " 追多 追空 追随 自动化 这些模块 可以同时组合使用 开启开关后 关闭窗口 不影响运行 ",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m62", "追空", "追空 ",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m63", "自动跟随", "自动跟随 窗口关闭 不影响运行",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m64", "自动化交易", "未设置",  x, y, w, h);
      x += d(w);
      Edit(B[0], p + "m65", "未设置", "未设置",  x, y, w, h);
      x += d(w);
     }
/////////////////////////////////////////////
   for(int i = 2; i < mzs; i++)//主菜单颜色
     {
      string name = p  + "m" + its(i);
      obg(name, (B[i]) ? c1 : c0);
     }
  }
//开关状态与改变颜色
void mainbclr(string sparam, int i)
  {
   B[i] = !B[i];
   obg(sparam, (B[i]) ? c1 : c0);
   return;
  }
//初始化显示所有子菜单
void redraw_submenu()
  {
   Mainmenu();
   for(int i = 0; i < mzs; i++)//初始化子菜单显示
      if(B[i])
         menu(i);
  }
//+------------------------------------------------------------------+
//根据序号执行菜单
void menu(int inx)
  {
   switch(inx)
     {
      case  1:
         menu01();
         return;
      case  2:
         menu02();
         return;
      case  3:
         menu03();
         return;
      case  4:
         menu04();
         return;
      case  5:
         menu05();
         return;
      case  6:
         menu06();
         return;
      case  7:
         menu07();
         return;
      case  8:
         menu08();
         return;
      case  9:
         menu9();
         return;
      case  10:
         menu10();
         return;
      case  11:
         menu11();
         return;
      case  12:
         menu12();
         return;
      case  13:
         menu13();
         return;
      case  14:
         menu14();
         return;
      case  15:
         menu15();
         return;
      case  16:
         menu16();
         return;
      case  17:
         menu17();
         return;
      case  18:
         menu18();
         return;
      case  19:
         menu19();
         return;
      case  20:
         menu20();
         return;
      case  21:
         menu21();
         return;
      case  22:
         menu22();
         return;
      case  23:
         menu23();
         return;
      case  24:
         menu24();
         return;
      case  25:
         menu25();
         return;
      case  26:
         menu26();
         return;
      case  27:
         menu27();
         return;
      case  28:
         menu28();
         return;
      case  29:
         menu29();
         return;
      case  30:
         menu30();
         return;
      case  31:
         menu31();
         return;
      case  32:
         menu32();
         return;
      case  33:
         menu33();
         return;
      case  34:
         menu34();
         return;
      case  35:
         menu35();
         return;
      case  36:
         menu36();
         return;
      case  37:
         menu37();
         return;
      case  38:
         menu38();
         return;
      case  39:
         menu39();
         return;
      case  40:
         menu40();
         return;
      case  41:
         menu41();
         return;
      case  42:
         menu42();
         return;
      case  43:
         menu43();
         return;
      case  44:
         menu44();
         return;
      case  45:
         menu45();
         return;
      case  46:
         menu46();
         return;
      case  47:
         menu47();
         return;
      case  48:
         menu48();
         return;
      case  49:
         menu49();
         return;
      case  61:
         menu61();
         return;
      case  62:
         menu62();
         return;
      case  63:
         menu63();
         return;
      case  64:
         menu64();
         return;    
     }
  }
//+------------------------------------------------------------------+
