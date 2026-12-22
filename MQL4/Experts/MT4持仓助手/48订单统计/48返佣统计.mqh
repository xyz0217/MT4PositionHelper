//无需保存 临时变量
int diancha48[99];
double jlot48[99];
string Symbol48[99];
double fybl48 = 0.4;//返佣比例
//int i48osum;//之前定单总数
int i48Symboltotal = 0;
//+------------------------------------------------------------------+
void  OnTick48()
  {
   if(!B[48])
      return;
//if(i48osum != OrdersHistoryTotal())//如果总数发生变化
//  {
//   i48Symboltotal = 0;
//   del(p  + "48_");
//   menu48();
//   i48osum = OrdersHistoryTotal();
//  }
//v48Analyze();
//for(int i = 0; i < i48Symboltotal; i++)
//  {
//   otxt(p  + "48_" + is(i) + "00", Symbol48[i]);//货币名
//   if(jlot48[i] < 0)
//      s = "空 " + ds2(fabs(jlot48[i])) + "手";
//   else
//      s = "多 " + ds2(jlot48[i]) + "手";
//   otxt(p  + "48_" +  is(i) + "01", s);//手数
//   //otxt(p  + "48_" +  is(i) + "02", ds2(profit48[i]) + usd);//获利
//   jlot48[i] = 0;//重置为0防止累加
//   //profit48[i] = 0;//必须有
//  }
  }
//
void OCE48(const int id, const long & lparam, const double & dparam, const string & sparam)
  {
   if(!B[48])
      return;
   string p2 = p + "48_";
//if(id == CHARTEVENT_OBJECT_CLICK) //单击项目
//  {
//      if(sparam == p2 + "t" + its(i))
//        {
//         i43sele = i;
//         menu43();
//         return;
//        }
//
//  }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //单击项目
     {
      if(sparam == p2 + "fybl48")
         fybl48 = sd(otxt(sparam));
      for(int i = 0; i < i48Symboltotal; i++)
        {
         if(sparam == p2 +  is(i) + "03")
            diancha48[i] = si(otxt(sparam));
        }
     }
  }
//
void menu48()
  {
   int inx = 48;
   string p2 = p  + "48_";
   if(!B[inx])
     {
      del(p2);
      return;
     }
   double w = 6, h = gh, x = X[inx], y = Y[inx], x1 = x, tj = 0, tj2;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h); //Wingdings
   x += d(h);
   w = 6;
   Edit(B[inx], p2 + "fybl2", "返佣比例", "返佣比例", x, y, w, h);
   x += d(w);
   w = 4;
   Edit(B[inx], p2 + "fybl48", ds1(fybl48), "返佣比例乘以此小数,默认0.4", x, y, w, h, false);
   x += d(w);
   w = 18;
   Edit(B[inx], p2 + "m", "48返佣统计", "针对Exness平台返佣统计\n先将历史订单调成返佣交易范围\n基于手工输入的平均点差进行计算\n结果应该与实际有偏差", x, y, w, h); //标题不可编辑,可移动
   xm(inx);
   y += d(h);
   x = x1;
   w = 3.5;
   Edit(B[inx], p2 + "00", "点差", "当前点差,仅作为参考,不进行计算", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "01", "商品名", "", x, y, w, h);
   x += d(w);
   w = 6;
   Edit(B[inx], p2 + "02", "手数", "", x, y, w, h);
   x += d(w);
   w = 4.5;
   Edit(B[inx], p2 + "03", "改点差", "由于点差是变动的,请手工输入平均点差进行计算", x, y, w, h);
   x += d(w);
   w = 8;
   Edit(B[inx], p2 + "04", "小计", "", x, y, w, h);
   x = x1;
   y += d(h);
   v48Analyze();
   for(int i = 0; i < i48Symboltotal; i++)
     {
      w = 3.5;
      Edit(B[inx], p2 + is(i) + "00", is(SymbolInfoInteger(Symbol48[i], SYMBOL_SPREAD)), "当前点差,仅作为参考,不进行计算", x, y, w, h);
      x += d(w);
      w = 8;
      Edit(B[inx], p2 + is(i) + "01", Symbol48[i], "货币名", x, y, w, h);
      x += d(w);
      w = 6;
      Edit(B[inx], p2 +  is(i) + "02", ds2(jlot48[i]), "手数", x, y, w, h);
      x += d(w);
      w = 4.5;
      if(diancha48[i] == 0)
         diancha48[i] = (int)SymbolInfoInteger(Symbol48[i], SYMBOL_SPREAD);
      Edit(B[inx], p2 +  is(i) + "03", is(diancha48[i]), "由于点差是浮动的,基于手工输入的平均点差进行计算,结果可能不准确", x, y, w, h, false);
      x += d(w);
      w = 8;
      tj2 = diancha48[i] * jlot48[i] * fybl48 * SymbolInfoDouble(Symbol48[i],  SYMBOL_TRADE_TICK_VALUE);
      Edit(B[inx], p2 +  is(i) + "04", ds2(tj2), "针对EXNESS平台以指定平均点差的指定比例进行计算", x, y, w, h);
      tj += tj2;
      jlot48[i] = 0;
      //profit48[i] = 0;
      x = x1;
      y += d(h);
     }
   Edit(B[inx], p2 + "10", "总计", "由于点差是浮动的,基于手工输入的平均点差进行计算,结果可能不准确", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "11", ds2(tj), "由于点差是浮动的,基于平均点差进行计算,结果可能不准确", x, y, w, h);
  }
//分析 汇总
void v48Analyze()
  {
//double profit;
   int    index;
   for(int i = 0; i < OrdersHistoryTotal(); i++)
     {
      if(!OrderSelect(i, SELECT_BY_POS, MODE_HISTORY))
         continue;
      if(OrderType() > OP_SELL)//只处理多空
         continue;
      index = Symbol48Index(OrderSymbol());//获取索引号,并且添加数组
      jlot48[index] += OrderLots();//多单手数累加
     }
  }
//订单索引号函数
int Symbol48Index(string Symbolname)
  {
   int i = 0;
   for(; i < i48Symboltotal; i++)
      if(Symbolname == Symbol48[i])//第二次开始循环,如果找到则返回(i)
         return(i);//第一次不执行循环
   i = i48Symboltotal;//第一次为0,如果没有找到序号为总数-1.
   Symbol48[i] = Symbolname;//保存新一个
   jlot48[i] = 0;//清空旧数据
//profit48[i] = 0;
   i48Symboltotal++;//总数+1
   return(i);//返回新添加的id
  }
//+------------------------------------------------------------------+
