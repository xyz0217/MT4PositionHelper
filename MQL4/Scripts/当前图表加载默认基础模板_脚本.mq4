//+------------------------------------------------------------------+
//|                                   新开图表并加载默认基础模板.mq4 |
//|                                  Copyright 2024, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2024, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict
extern string name="#_均线基础黑夜无当前时间测试5.tpl";//模板的全称
//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {


ChartApplyTemplate(0,name);
  }
//+------------------------------------------------------------------+
