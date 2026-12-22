//订单复盘
void DrawOrdHistory2(const bool view = true)
  {
   string fp_head = p  + "OT";//绘图子函数
   if(!view) //仅删除子函数，防止连按钮一块被删除
     {
      ObjectsDeleteAll(0, fp_head); //删除所有包含前缀的物件
      return;
     }
//--
   string obj_name = "",
          ordtype = "",
          ticket = "",
          openprice = "",
          closeprice = "",
          ordlots = "",
          stoploss = "",
          takeprofit = "",
          profit1 = "",
          tooltip = "\n",
          Point1, comm1,
          Timelongs = "";
   color COLOR_ARROW            = clrWhite;//箭头颜色
   color COLOR_line             = clrWhite;//线的颜色
   color COLOR_StopLoss         = clrWhite;//止损价
   color COLOR_Profit           = clrWhite;//止盈价的颜色
   ENUM_LINE_STYLE  InpStyle = STYLE_DASHDOT; // 线的样式
   int line_w = 0        ; //复盘连线的粗细
//--
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      if(OrderSelect(i, SELECT_BY_POS, MODE_TRADES))//历史订单
        {
         if(OrderSymbol() == Symbol() && OrderType() <= 5) //包含挂单
           {
            ticket = its(OrderTicket()); //订单号
            openprice = DoubleToString(OrderOpenPrice(), _Digits); //开仓价
            closeprice = DoubleToString(OrderClosePrice(), _Digits); //平仓价
            ordlots = DoubleToString(OrderLots(), 2);   //头寸持仓量
            if(OrderProfit() >= 0)
               profit1 = "盈利金额: " + DoubleToString(OrderProfit(), 2); //盈亏金额
            else
               profit1 = "亏损金额: " + DoubleToString(OrderProfit(), 2); //盈亏金额
            Point1  = DoubleToString(OrderClosePrice() - OrderOpenPrice(), _Digits); //价差点数，盈亏
            datetime OpenTime1 =  OrderOpenTime();
            datetime CloseTime1 = TimeCurrent();
            datetime Timelong = CloseTime1 - OrderOpenTime();//持仓时长
            Timelongs = "";
            if(Timelong > (1440 * 60))
               Timelongs += (string)TimeDay(Timelong) + "天 ";
            Timelongs +=  TimeToString(Timelong,  TIME_MINUTES | TIME_SECONDS); //时间转字符
            if(OrderComment() != "")
               comm1 = "\n" + OrderComment();
            else
               comm1 = "";
            //-- 定义颜色
            if(OrderType() == OP_SELL)
              {
               ordtype = " 空 ";
               if(OrderProfit() < 0) //空单亏损clrRed
                 {
                  COLOR_ARROW = lc[5];
                  COLOR_line = lc[5];;
                  InpStyle = ls[5];
                  line_w = lw[5];
                 }
               else//空单盈利clrOrange
                 {
                  COLOR_ARROW = lc[6];
                  COLOR_line = lc[6];;
                  InpStyle = ls[6];
                  line_w = lw[6];
                 }
              }
            else
               if(OrderType() == OP_BUY)
                 {
                  ordtype = " 多 ";
                  if(OrderProfit() < 0) //多单亏损clrGreen
                    {
                     COLOR_ARROW = lc[7];
                     COLOR_line = lc[7];;
                     InpStyle = ls[7];
                     line_w = lw[7];
                    }
                  else //多单盈利clrWhite
                    {
                     COLOR_ARROW = lc[8];
                     COLOR_line = lc[8];;
                     InpStyle = ls[8];
                     line_w = lw[8];
                    }
                 }
            tooltip =  OrderSymbol() + ordtype + ordlots + " 手\n" + profit1 +  "\n价差点数：" + Point1 +  "\n持仓时长：" + Timelongs + "\n 订 单 号 ：" + ticket + comm1; //悬浮提示
            obj_name = fp_head + " line " + ticket; //画线名
            Trend(true, obj_name, "", tooltip, OrderOpenTime(), OrderOpenPrice(), CloseTime1, OrderClosePrice(), COLOR_line, InpStyle, line_w);
            obj_name = fp_head + " open " + ticket;  //-- 画开仓价箭头
             Arrow(true, obj_name, tooltip, OrderOpenTime(), OrderOpenPrice(), 1, COLOR_ARROW);
            obj_name = fp_head + " close " + ticket;//-- 画平仓价箭头
             Arrow(true, obj_name, tooltip, CloseTime1, OrderClosePrice(), 3, COLOR_ARROW);
            if(OrderStopLoss() > 0) //-- 止损箭头 StopLossArrow
              {
               if(OrderStopLoss() > 0 && OrderTakeProfit() > 0)
                  tooltip =  "设置止损的位置\n" + OrderSymbol() + ordtype + ordlots + " 手\n计划止盈点数：" + DoubleToString(MathAbs(OrderClosePrice() - OrderTakeProfit()), _Digits) +  "\n计划止损点数：" + DoubleToString(MathAbs(OrderClosePrice() - OrderStopLoss()), _Digits) +  "\n持仓时长：" + Timelongs + "\n 订 单 号：" + ticket + comm1; //悬浮提示
               else
                  tooltip =  "设置止损的位置\n" + OrderSymbol() + ordtype + ordlots + " 手\n" + profit1 +  "\n价差点数：" + Point1 +  "\n持仓时长：" + Timelongs + "\n 订 单 号 ：" + ticket + comm1; //悬浮提示
               stoploss = DoubleToString(OrderStopLoss(), _Digits); //GetStopLoss
               obj_name = fp_head + " StopLoss " + ticket;
                 Arrow(true, obj_name, tooltip, CloseTime1, OrderStopLoss(), 4, COLOR_StopLoss);
              }
            if(OrderTakeProfit() > 0)   //-- 止盈箭头 TakeProfitArrow
              {
               if(OrderStopLoss() > 0 && OrderTakeProfit() > 0)
                  tooltip =  "设置止盈的位置\n" + OrderSymbol() + ordtype + ordlots + " 手\n计划止盈点数：" + DoubleToString(MathAbs(OrderClosePrice() - OrderTakeProfit()), _Digits) +  "\n计划止损点数：" + DoubleToString(MathAbs(OrderClosePrice() - OrderStopLoss()), _Digits) +  "\n持仓时长：" + Timelongs + "\n 订 单 号：" + ticket + comm1; //悬浮提示
               else
                  tooltip =  "设置止赢的位置\n" + OrderSymbol() + ordtype + ordlots + " 手\n" + profit1 +  "\n价差点数：" + Point1 +  "\n持仓时长：" + Timelongs + "\n 订 单 号 ：" + ticket + comm1; //悬浮提示
               takeprofit = DoubleToString(OrderTakeProfit(), _Digits); //GetTakeProfit
               obj_name = fp_head + " Profit " + ticket;
               Arrow(true, obj_name, tooltip, CloseTime1, OrderTakeProfit(), 4, COLOR_Profit);
              }
            //--
           }
        }
     }
//--
  }
//+------------------------------------------------------------------+
