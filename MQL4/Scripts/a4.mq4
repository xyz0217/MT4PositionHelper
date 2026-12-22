//+------------------------------------------------------------------+
//|                                                  CloseAll.mq4    |
//|                        Copyright 2023, MetaQuotes Software Corp. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2023"
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict

//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {
   int Slippage = 3;       // 允许的滑点数
   int ClosedOrders = 0;   // 成功平仓计数
   int ErrorCount = 0;     // 失败计数

// 倒序遍历所有订单（避免关闭订单时索引变化导致遗漏）
   for(int i = OrdersTotal()-1; i >= 0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
        {
         // 仅处理市价单（持仓单）
         if(OrderType() == OP_BUY || OrderType() == OP_SELL)
           {
            double ClosePrice = 0;

            // 获取正确平仓价格
            if(OrderType() == OP_BUY)
               ClosePrice = Bid;
            else
               if(OrderType() == OP_SELL)
                  ClosePrice = Ask;

            // 尝试平仓
            bool result = OrderClose(
                             OrderTicket(),      // 订单号
                             OrderLots(),        // 手数
                             ClosePrice,         // 平仓价格
                             Slippage,           // 允许滑点
                             clrNONE             // 图表标记颜色（可选）
                          );

            // 处理结果
            if(result)
              {
               ClosedOrders++;
               Print("订单 #", OrderTicket(), " 已平仓");
              }
            else
              {
               ErrorCount++;
               Print("平仓失败 #", OrderTicket(), " 错误代码: ", GetLastError());
              }
           }
        }
     }

// 显示最终结果
   string report = "平仓完成报告：\n";
   report += "成功平仓订单数: " + IntegerToString(ClosedOrders) + "\n";
   report += "失败订单数: " + IntegerToString(ErrorCount);
   MessageBox(report, "一键平仓结果", 0x40);
  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
