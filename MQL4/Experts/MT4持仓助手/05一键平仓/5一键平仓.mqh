//一键平仓功能函数

#include "menu5.mqh"
#include "05条件平仓.mqh"

//点击事件
void OCE05(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[5])
      return;
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      string p2 = p + "05_";
      if(sparam == p2 + "确认") //当前/全部
        {
         b06平仓确认 = !b06平仓确认;
         otxt(p2 + "确认", (b06平仓确认) ? "确认" : "立即");
         obg(p2 + "确认", (b06平仓确认) ? c1 : c0);
         return;
        }
      if(sparam == p2 + "current") //当前/全部
        {
         G_current = true;
         obg(p2 + "current", c1);
         obg(p2 + "all", c0);
         return;
        }
      if(sparam ==  p2 + "all") //当前/全部
        {
         G_current = false;
         obg(p2 + "current", c0);
         obg(p2 + "all", c1);
         return;
        }
      p2 = p + "05_" + p3s05;
      string currentsym = (G_current) ? "仅" + Symbol() : "全部持仓的全部货币"  ;
      if(sparam ==  p2 + "cb1/2") //当前/全部
         closeN(OP_BUY, 1.0 / 2.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cb1/3") //当前/全部
         closeN(OP_BUY, 1.0 / 3.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cb1/4") //当前/全部
         closeN(OP_BUY, 1.0 / 4.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cb2/3") //当前/全部
         closeN(OP_BUY, 2.0 / 3.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cs1/2") //当前/全部
         closeN(OP_SELL, 1.0 / 2.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cs1/3") //当前/全部
         closeN(OP_SELL, 1.0 / 3.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cs1/4") //当前/全部
         closeN(OP_SELL, 1.0 / 4.0); //平多单总数的N分之一
      if(sparam ==  p2 + "cs2/3") //当前/全部
         closeN(OP_SELL, 2.0 / 3.0); //平多单总数的N分之一
      if(sparam ==  p2 + "closeall")
         Closedkyk(G_current);
      if(sparam ==  p2 + "delgua")
         delgua(G_current);
      if(sparam ==  p2 + "delTP")
         DelTP(G_current);
      if(sparam ==  p2 + "delSL") //
         DelSL(G_current);
      if(sparam ==  p2 + "cb") //
         Closedkyk(G_current, 1, 0);
      if(sparam ==  p2 + "cs") //
         Closedkyk(G_current, -1, 0);
      if(sparam ==  p2 + "cTP") //
         Closedkyk(G_current, 0, 1);
      if(sparam ==  p2 + "cSL") //
         Closedkyk(G_current, 0, -1);
      if(sparam ==  p2 + "cbTP") //
         Closedkyk(G_current, 1, 1);
      if(sparam ==  p2 + "csTP") //
         Closedkyk(G_current, -1, 1);
      if(sparam ==  p2 + "cbSL") //
         Closedkyk(G_current, 1, -1);
      if(sparam ==  p2 + "csSL") //平空亏损
         Closedkyk(G_current, -1, -1);
      if(sparam ==  p2 + "firstb") //
         closefirst(G_current, 1, 0);
      if(sparam ==  p2 + "lastb") //
         closelast(G_current, 1, 0);
      if(sparam ==  p2 + "firsts") //
         closefirst(G_current, -1);
      if(sparam ==  p2 + "lasts") //
         closelast(G_current, -1);
      if(sparam ==  p2 + "maxb") //
         closemaxmindk(G_current, 1, 0, true);
      if(sparam ==  p2 + "minb") //
         closemaxmindk(G_current, 1, 0, false);
      if(sparam ==  p2 + "maxs") //
         closemaxmindk(G_current, -1, 0, true);
      if(sparam ==  p2 + "mins") //
         closemaxmindk(G_current, -1, 0, false);
      if(sparam ==  p2 + "maxtpb") //
         closemaxminyk(G_current, 1, 1, true);
      if(sparam ==  p2 + "maxslb") //
         closemaxminyk(G_current, 1, -1, true);
      if(sparam ==  p2 + "maxtps") //
         closemaxminyk(G_current, -1, 1, true);
      if(sparam ==  p2 + "maxsls") //
         closemaxminyk(G_current, -1, -1, true);
      if(sparam ==  p2 + "mintpb") //
         closemaxminyk(G_current, 1, 1, false);
      if(sparam ==  p2 + "minslb") //最小亏损多
         closemaxminyk(G_current,  1, -1, false);
      if(sparam ==  p2 + "mintps") //当前盈利单空最小
         closemaxminyk(G_current, -1, 1, false);
      if(sparam ==  p2 + "minsls") //当前亏损单空最小
         closemaxminyk(G_current, -1, -1, false);
     }
   if(id == CHARTEVENT_MOUSE_MOVE)//移动事件
     {
      if(B[5] && !mo_drag) //排除拖动事件
        {
         for(int pos = ArraySize(keybutclrall) - 1 ;  pos >= 0;  pos--)
           {
            s = keybutclrall[pos];
            moclr(s, lparam, dparam, sparam);
           }
        }
     }
  }
//+------------------------------------------------------------------+
//需要悬停变色的对象名数组
string keybutclrall[];
//保存需要悬停变色的对象名数组
void butclrarr()//在绘图结尾保存
  {
   int oTotal = ObjectsTotal(0, 0, OBJ_EDIT);
   int index = 0;
   ArrayResize(keybutclrall, oTotal); //初始化大小
   for(int pos = oTotal - 1 ;  pos >= 0;  pos--)
     {
      s = ObjectName(0, pos, 0, OBJ_EDIT);
      if(StringFind(s, p + "05_" + p3s05, 0) > -1)
        {
         index++;
         keybutclrall[index] = ObjectName(0, pos, 0, OBJ_EDIT);
        }
     }
  }
//+------------------------------------------------------------------+
