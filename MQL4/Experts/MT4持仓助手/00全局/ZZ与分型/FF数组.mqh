//GetFHarr(fxh, suliang);
//GetFLarr(fxl, suliang);
//获取上分型
void GetFHarr(double &myarr[], int ne = 0, string symbol = NULL, int period = PERIOD_CURRENT)
  {
   ArrayResize(myarr, ne + 1);
   double price;//价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      price = iFractals(symbol, period, MODE_UPPER, i);
      if(price != 0)
        {
         myarr[j] = price;//从0开始
         j ++;
         if(j > ne)
            return;
        }
     }
   Print("上分型没有找到");
  }

//下分型
void GetFLarr(double & myarr[], int ne = 0, string symbol = NULL, int period = PERIOD_CURRENT)
  {
   ArrayResize(myarr, ne + 1);
   double price;//价格
   for(int i = 0, j = 0 ; i < iBars(symbol, 0); i++)   //(初始变量,条件,执行) // i = 0;//初始位置 j = 0;//循环次数计数
     {
      price = iFractals(symbol, period, MODE_LOWER, i);
      if(price != 0)
        {
         myarr[j] = price;
         j ++;//从0开始
         if(j > ne)
            return;
        }
     }
   Print("下分型没有找到");
  }
//GetFFHLarr(T, 4);
//上下分型,排除连续分型
void GetFFarr(double & myarr[], int ne = 0, string symbol = NULL, int period = PERIOD_CURRENT)
  {
   bool sx = true;
   ArrayResize(myarr, ne + 1);
   double upprice, dnprice; //价格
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
               myarr[j] = upprice;
               sx = true;
              }
            else
              {
               sx = false;
               myarr[j] = dnprice;
              }
            j ++;
            continue;
           }
         if(!sx && upprice != 0)
           {
            myarr[j] = upprice;
            sx = true;
            j ++;//从0开始
            if(j > ne)
               return;
            continue;
           }
         if(sx && dnprice != 0)
           {
            myarr[j] = dnprice;
            sx = false;
            j ++;
            if(j > ne)
               return;
            continue;
           }
        }
     }
   Print("下分型没有找到");
  }