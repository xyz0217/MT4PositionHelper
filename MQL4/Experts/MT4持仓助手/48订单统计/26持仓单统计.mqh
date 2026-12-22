//无需保存 临时变量
double profit26[99];
double jlot26[99];
string Symbol26[99];
int i26osum;//之前定单总数
int i26Symboltotal = 0;
//+------------------------------------------------------------------+
void  OnTick26()
  {
   if(!B[26])
      return;
   if(i26osum != OrdersTotal())//如果总数发生变化
     {
      i26Symboltotal = 0;
      del(p  + "26_");
      menu26();
      i26osum = OrdersTotal();
     }
   v26Analyze();
   for(int i = 0; i < i26Symboltotal; i++)
     {
      otxt(p  + "26_" + is(i) + "00", Symbol26[i]);//货币名
      if(jlot26[i] < 0)
         s = "空 " + ds2(fabs(jlot26[i])) + "手";
      else
         s = "多 " + ds2(jlot26[i]) + "手";
      otxt(p  + "26_" +  is(i) + "01", s);//手数
      otxt(p  + "26_" +  is(i) + "02", ds2(profit26[i]) + usd);//获利
      jlot26[i] = 0;//重置为0防止累加
      profit26[i] = 0;//必须有
     }
  }
//
void menu26()
  {
   int inx = 26;
   string p2 = p  + "26_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x = x + d(h);
   w = 22;
   Edit(B[inx], p2 + "m", "26持仓单统计", "持仓单统计.\n拖动时重绘", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   y += d(h);
   x = x1;
   w = 8;
   Edit(B[inx], p2 + "00", "商品名", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "01", "净手数", "", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "02", "净盈亏", "", x, y, w, h);
   x = x1;
   y += d(h);
   v26Analyze();
   for(int i = 0; i < i26Symboltotal; i++)
     {
      Edit(B[inx], p2 + is(i) + "00", Symbol26[i], "", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 +  is(i) + "01", "", "", x, y, w, h);
      x += d(w);
      Edit(B[inx], p2 +  is(i) + "02", "", "", x, y, w, h);
      jlot26[i] = 0;
      profit26[i] = 0;
      x = x1;
      y += d(h);
     }
  }
//分析 汇总
void v26Analyze()
  {
   double profit;
   double buylot = 0, selllot = 0;
   int    index;
   for(int i = 0; i < OrdersTotal(); i++)
     {
      if(!OrderSelect(i, SELECT_BY_POS))
         continue;
      if(OrderType() > OP_SELL)//只处理多空
         continue;
      index = Symbol26Index(OrderSymbol());//获取索引号,并且添加数组
      profit = OrderProfit() + OrderCommission() + OrderSwap();//盈亏+手续费+库存费
      profit26[index] += profit;//利润累加
      if(OrderType() == OP_BUY)
         jlot26[index] += OrderLots();//多单手数累加
      if(OrderType() == OP_SELL)
         jlot26[index] += OrderLots() * -1; //空单手数累减
     }
  }
//订单索引号函数
int Symbol26Index(string Symbolname)
  {
   int i = 0;
   for(; i < i26Symboltotal; i++)
      if(Symbolname == Symbol26[i])//第二次开始循环,如果找到则返回(i)
         return(i);//第一次不执行循环
   i = i26Symboltotal;//第一次为0,如果没有找到序号为总数-1.
   Symbol26[i] = Symbolname;//保存新一个
   jlot26[i] = 0;//清空旧数据
   profit26[i] = 0;
   i26Symboltotal++;//总数+1
   return(i);//返回新添加的id
  }
//+------------------------------------------------------------------+
