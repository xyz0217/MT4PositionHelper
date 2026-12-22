//+------------------------------------------------------------------+
//|                                                           a3.mq4 |
//|                                  Copyright 2024, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2024, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict
//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {
// string terminal_data_path=TerminalInfoString(TERMINAL_DATA_PATH); 
 //  string name=terminal_data_path+"111.txt";
   
   int fh = FileOpen("ff.txt", FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE| FILE_COMMON, ',');
   if(fh == INVALID_HANDLE)
     {
     Print(INVALID_HANDLE);
      return;
     }
   FileWrite(fh, 1);

   FileClose(fh);//关闭文件
     

  }
//+------------------------------------------------------------------+
