//分析 汇总    //int total = Analyze();
void v07Analyze()
  {
   int    index;
   for(int i = 0; i < OrdersTotal(); i++)
     {
      if(!OrderSelect(i, SELECT_BY_POS))
         continue;
      index = v07SymbolIndex(OrderSymbol());//获取索引号,并且添加数组
     }
  }
//订单索引号函数
int v07SymbolIndex(const string Symbolname)
  {
   int i = 0;
   for(; i < i07Symboltotal; i++)
      if(Symbolname == Symbol07[i])//第二次开始循环,如果找到则返回(i)
         return(i);//第一次不执行循环
   i = i07Symboltotal;//第一次为0,如果没有找到序号为总数-1.
   Symbol07[i] = Symbolname;//保存新一个
   i07Symboltotal++;//总数+1
   return(i);//返回新添加的id
  }