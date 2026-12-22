//8删挂单
bool delgua(const bool dqf = true, const  int dk = 0)
  {
   bool guaok = false;
   int iOrders = OrdersTotal(), i;//订单序号是从0开始，订单总数是1开始。所以要减1
   for(i = iOrders - 1; i >= 0; i--)//这个必须用倒序,因为平仓之后订单总总数变化
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         if(dqf && OrderSymbol() != Symbol())
            continue;//只处理当前货币对
         if(dk != 0)
           {
            if(dk == 1 && (OrderType() != OP_BUYLIMIT || OrderType() != OP_BUYSTOP))
               continue;
            if(dk == -1 && (OrderType() != OP_SELLLIMIT || OrderType() != OP_SELLSTOP))
               continue;
           }
         if(OrderType() > OP_SELL)
           {
            if(!OrderDelete(OrderTicket()))//平仓
               error("删挂单时");
            else
               guaok = true;
           }
        }
      else
         error("订单选择时");
     }
   return(guaok);
  }
//8删挂单
void v03删除批量挂单(const bool msh = true) //针对魔术号
  {
   int iOrders = OrdersTotal();//订单序号是从0开始，订单总数是1开始。所以要减1
   if(iOrders < 1)
      return;
   string title = Symbol()+"确定要删除批量挂单吗?";
   string txt = "批量删除 "+Symbol()+" 全部挂单";
   if(box(b06平仓确认, title, txt))
      for(int i = iOrders - 1; i >= 0; i--)//这个必须用倒序,因为平仓之后订单总总数变化
        {
         if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
           {
            if(OrderSymbol() != Symbol())
               continue;//只处理当前货币对
            if(msh && OrderMagicNumber() != 54321)
               continue;
            if(!msh && OrderMagicNumber() == 54321)
               continue;
            if(OrderType() > OP_SELL)
              {
               if(!OrderDelete(OrderTicket()))//删除批量挂单
                  error("删批量挂单");
              }
           }
         else
            error("订单选择时");
        }
  }
//+------------------------------------------------------------------+
