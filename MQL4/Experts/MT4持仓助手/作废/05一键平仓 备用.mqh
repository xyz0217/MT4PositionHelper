//一键平仓功能函数
void OCE_keyclose(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam == G + "4_0") //当前/全部
        {
         keyAll = !keyAll;
         if(keyAll)
            ObjectSetString(0, G + "4_0", OBJPROP_TEXT, Symbol());
         else
            ObjectSetString(0, G + "4_0", OBJPROP_TEXT, "全部货币");
        }
      if(sparam == G + "4_1")
         key_Close(keyAll);
      if(sparam == G + "4_2")
         CloseBuy(keyAll);
      if(sparam == G + "4_3")
         CloseSell(keyAll);
      if(sparam == G + "4_4")
         CloseProfit(keyAll);
      if(sparam == G + "4_5")
         CloseLoss(keyAll);
      if(sparam == G + "4_6")
         evenLoss(keyAll);
      if(sparam == G + "4_7")
         even_Profit(keyAll);
      if(sparam == G + "4_8")
         Closegua(keyAll);
      if(sparam == G + "4_9")
         删止损止盈(keyAll);
     }
   if(id == CHARTEVENT_MOUSE_MOVE)//移动事件
     {
      if(B[4])
         for(int i = 1; i < 10; i++)
           {
            按钮变色(G + "4_" + IntegerToString(i), lparam, dparam, sparam);
           }
     }
  }
  //一键平仓//绘制菜单
void menu4()
  {
   int inx = 4;
   string G2 = G + "4_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, G2);
      return;
     }
   double w = 9;
   double h = gh;
   string keyclosetxt[] = {"当前/全部", "全平仓", "平多单", "平空单", "平盈利", "平亏损", "保本止损", "保本止盈", "删挂单", "删止损止盈"};
   Edit(B[inx], G2 + "m", "平仓工具", "可拖动" , X[inx], Y[inx], w - h, h); //标题不可编辑,可移动
   Edit(B[inx],  G2 + "x", "r", "关闭" , X[inx] + d(w - h), Y[inx],  h, h); //Wingdings
   oft(G2 + "x", "Webdings");
   for(int i = 0; i < 10 ; i++)
     {
      string name = G2 + IntegerToString(i);
      Edit(B[inx], name, keyclosetxt[i], keyclosetxt[i] , X[inx], Y[inx] + d(h) * (i + 1), w, h);
     }
   if(keyAll)
      ObjectSetString(0, G + "4_0", OBJPROP_TEXT, Symbol());
   else
      ObjectSetString(0, G + "4_0", OBJPROP_TEXT, "全部货币");
  }