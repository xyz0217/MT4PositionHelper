//+------------------------------------------------------------------+
double 综合回调[zs44];
double 涨回跌[zs44];
double 跌回涨[zs44];
//
void v44K线回调()
  {
   for(int i = 0; i < zs44 - 1; i++)
     {
      if(dk0i(i + 1))
        {
         综合回调[i] = (h0i(i + 1) - l0i(i)) / hl0i(i + 1) * 100;
         涨回跌[i] = 综合回调[i];
         Print(i, " 涨回跌:", ds1(涨回跌[i]), "%");
        }
      else
        {
         综合回调[i] = (h0i(i) - l0i(i + 1)) / hl0i(i + 1) * 100;
         跌回涨[i] = 综合回调[i];
         Print(i, " 跌回涨:", ds1(跌回涨[i]), "%");
        }
     }
   Avg44();
  }
//
double hl0i(const int i) {return(iHigh(NULL, 0, i) - iLow(NULL, 0, i));}
//
double h0i(const int i) {return(iHigh(NULL, 0, i));}
//
double l0i(const int i) {return(iLow(NULL, 0, i));}
//
bool dk0i(const int i) {return(iClose(NULL, 0, i) < iOpen(NULL, 0, i) ? false : true);}
//
void Avg44()
  {
   double myTotal = 0, max = 0, min = 综合回调[0];
   int 数量;
   for(int cnt = 0; cnt < zs44 - 1; cnt++)
     {
      if(综合回调[cnt] > max)
         max = 综合回调[cnt];
      if(min > 综合回调[cnt])
         min = 综合回调[cnt];
      myTotal +=  综合回调[cnt];
     }
   数量 = zs44 - 3;
   Print("最大:", ds1(max), "%");
   Print("最小:", ds1(min), "%");
   myTotal = myTotal - max - min;
   double avg = myTotal / (zs44 - 1 - 2);
   Print("平均回调:", ds1(avg), "%");
  }
//+------------------------------------------------------------------+
void 全局变量()
  {
//全局变量的类型为日期时间型，不适用保存其他类型的参数
//GlobalVariablesDeleteAll("G");//删除指定前缀的全局变量
//GlobalVariableSet("QJ1", 0.1212); //设置全局变量,如果不存在,则创建
   for(int i = GlobalVariablesTotal() - 1; i >= 0; i--) //循环显示全部全局变量
     {
      Print("全局变量列表 ", i, ".名称:", GlobalVariableName(i), " 值:", GlobalVariableGet(GlobalVariableName(i)), " 上次访问时间 ", GlobalVariableTime(GlobalVariableName(i)));
      //if(dell)//1为删除
      //   GlobalVariableDel(GlobalVariableName(i));//删除全局变量
     }
   Print("全局变量总数:", GlobalVariablesTotal());
  }
//+------------------------------------------------------------------+
