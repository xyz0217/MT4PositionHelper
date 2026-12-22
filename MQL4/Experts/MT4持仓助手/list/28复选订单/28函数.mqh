//
bool a28存在号(const int ticket)
  {
   for(int i = 0; i < zs28; i++)
      if(a28订单号[i] == ticket)
         return(true);
   return(false);
  }
//
void a28复选号(const int ticket)
  {
   for(int i = 0; i < zs28; i++)
     {
      if(a28订单号[i] < 1 || a28订单号[i] == ticket)
        {
         a28订单号[i] = ticket;
         return;
        }
     }
   tc("复选号数量已满,最多" + is(zs28) + "个");
   a28清理();
  }
//
void a28删除号(const int ticket)
  {
   for(int i = 0; i < zs28; i++)
     {
      if(a28订单号[i] == ticket)
        {
         a28订单号[i] = 0;
         return;
        }
     }
  }
//
void a28清理()
  {
   int 临时订单数组[];
   ArrayResize(临时订单数组, OrdersTotal());
   for(int pos = OrdersTotal() - 1; pos >= 0; pos--)
      if(OrderSelect(pos, SELECT_BY_POS, MODE_TRADES))
         临时订单数组[pos] = OrderTicket();//写入数组
   for(int i = 0; i < zs28; i++)
      if(!a28存在订单(临时订单数组, a28订单号[i]))
         a28删除号(a28订单号[i]);
  }
//
bool a28存在订单(const int &tem[], const int ticket)
  {
   for(int i = 0; i < ArraySize(tem); i++)
      if(tem[i] == ticket)
         return(true);
   return(false);
  }
//
