//+------------------------------------------------------------------+
struct  struct_getff
  {
   int               i;
   double            p;
   datetime          t;
  } FF[6]; //默认名
//struct_getzz zz[5];//建立结构数组
//GetZZ(ZZ, 5); //读取数组内容
//t1 = ZZ[1].t;//数据运用
//p1 = ZZ[1].p;
//GetFFsut(T, 4);
//上下分型,排除连续分型
void GetFFsut(struct_getff & myarr[], int ne = 0, string symbol = NULL, int period = PERIOD_CURRENT)
  {
   bool sx = true;
   ArrayResize(myarr, ne + 1);
   double upprice = 0, dnprice = 0; //价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      upprice = iFractals(symbol, period, MODE_UPPER, i);
      dnprice = iFractals(symbol, period, MODE_LOWER, i);
      if(upprice != 0 || dnprice != 0)
        {
         if(j == 0)//初始
           {
            if(upprice != 0)
              {
               sx = true;
               myarr[j].p = upprice;
               myarr[j].t = iTime(NULL, period, i);
               myarr[j].i = i;
              }
            else
              {
               sx = false;
               myarr[j].p = dnprice;
               myarr[j].t = iTime(NULL, period, i);
               myarr[j].i = i;
              }
            j ++;
            continue;
           }
         if(!sx && upprice != 0)
           {
            sx = true;
            myarr[j].p = upprice;
            myarr[j].t = iTime(NULL, period, i);
            myarr[j].i = i;
            j ++;//从0开始
            if(j > ne)
               return;
            continue;
           }
         if(sx && dnprice != 0)
           {
            sx = false;
            myarr[j].p = dnprice;
            myarr[j].t = iTime(NULL, period, i);
            myarr[j].i = i;
            j ++;
            if(j > ne)
               return;
            continue;
           }
        }
     }
   Print("下分型没有找到");
  }
//+------------------------------------------------------------------+
