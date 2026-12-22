//+------------------------------------------------------------------+
//|                     批量修改止盈止损点数或直接输入价位的脚本.mq4 |
//|                                                           xyz    |
//|                                                  xyz0217@live.cn |
//+------------------------------------------------------------------+
#property copyright "Copyright 2016, MetaQuotes Software Corp."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict
//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
#property show_inputs
input int StopLoss=500; // 止损点数设置
input int TargetProfit=500; // 止盈点数设置
input double FixedStopLoss=0.0; //或直接输入止损价位
input double FixedTargetProfit=0.0; //或直接输入止盈价位

extern string 全为0时取消止盈止损="点数和价位可以混合使用，价位优先";
extern string 单独使用其中的一项，不影响之前的设定="";

int iTp=TargetProfit,iSl=StopLoss;
//+------------------------------------------------------------------+
//| 本脚本参考了 批量设置止盈止损的脚本.mq4 感谢原作者 boolapi  
//|   xyz  2016.07.09 xyz0217@live.cn
//+------------------------------------------------------------------+
void OnStart()
  {
//---

   bool bOrderModify;
   double dTargetProfit,cStopLoss;

   if(Digits==3 || Digits==5) { iTp*=10; iSl*=10; }

   for(int i=OrdersTotal(); i>=0; i--)
     {

      if(!OrderSelect(i,SELECT_BY_POS,MODE_TRADES)) continue;

      if(OrderSymbol()==Symbol() && OrderType()==OP_BUY)
        {
         if(StopLoss==0 && TargetProfit==0 && FixedStopLoss==0.0 && FixedTargetProfit==0.0)
           {
            dTargetProfit=0;
            cStopLoss=0;
           }
         else
           {
            if(FixedTargetProfit!=0.0) dTargetProfit=FixedTargetProfit;
            else
              {
               if(iTp==0) dTargetProfit=OrderTakeProfit();
               else dTargetProfit=OrderOpenPrice()+Point*iTp;
              }
            if(FixedStopLoss!=0.0) cStopLoss=FixedStopLoss;
            else
              {
               if(iSl==0) cStopLoss=OrderStopLoss();
               else  cStopLoss=OrderOpenPrice()-Point*iSl;
              }
           }
         bOrderModify=OrderModify(OrderTicket(),
                                  OrderOpenPrice(),
                                  cStopLoss,
                                  dTargetProfit,
                                  0);
         if(GetLastError()==4109)
           {
            MessageBox("请在\"工具\"->\"选项\"->\"EA交易\"里勾选\"启用EA交易系统\"","设置止盈止损",0);
            return;
           }
        }

      if(OrderSymbol()==Symbol() && OrderType()==OP_SELL)
        {
         if(StopLoss==0 && TargetProfit==0 && FixedStopLoss==0.0 && FixedTargetProfit==0.0)
           {
            dTargetProfit=0;
            cStopLoss=0;
           }
         else
           {
            if(FixedTargetProfit!=0.0) dTargetProfit=FixedTargetProfit;
            else
              {
               if(iTp==0) dTargetProfit=OrderTakeProfit();
               else dTargetProfit=OrderOpenPrice()-Point*iTp;
              }
            if(FixedStopLoss!=0.0) cStopLoss=FixedStopLoss;
            else
              {
               if(iSl==0) cStopLoss=OrderStopLoss();
               else cStopLoss=OrderOpenPrice()+Point*iSl;
              }
           }
         bOrderModify=OrderModify(OrderTicket(),
                                  OrderOpenPrice(),
                                  cStopLoss,
                                  dTargetProfit,
                                  0);
         if(!bOrderModify)
            if(GetLastError()==4109)
              {
               MessageBox("请在\"工具\"->\"选项\"->\"EA交易\"里勾选\"启用EA交易系统\"","设置止盈止损",0);
               return;
              }
        }

     }

  }
//+------------------------------------------------------------------+
