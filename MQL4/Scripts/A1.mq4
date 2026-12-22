//+------------------------------------------------------------------+
//|                                                           A1.mq4 |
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
   string cookie=NULL,headers,responses;

   char   post[],result[];

   string url="https://wx.xtuis.cn/6UsjwsQ1T2tyxSth3QkDEirXQ.send?text=MT5消息&desp=欧元破位啦";

   string newheader="Accept:application/json, text/javascript,charset=utf-8, */*; q=0.0\r\nContent-Type:application/x-www-form-urlencoded";;

//--- To enable access to the server, you should add URL "https://finance.yahoo.com"

//--- to the list of allowed URLs (Main Menu->Tools->Options, tab "Expert Advisors"):

//--- Resetting the last error code

   ResetLastError();

//--- Downloading a html page from Yahoo Finance

   int res=WebRequest("GET",url,newheader,newheader,500,post,0,result,newheader);

   if(res==-1)

     {

      Print("Error in WebRequest. Error code  =",GetLastError());

      //--- Perhaps the URL is not listed, display a message about the necessity to add the address

      MessageBox("Add the address '"+url+"' to the list of allowed URLs on tab 'Expert Advisors'","Error",MB_ICONINFORMATION);

     }

   else

     {

      if(res==200)

        {

         //--- Successful download

         PrintFormat("The file has been successfully downloaded, File size %d byte.",ArraySize(result));

         //PrintFormat("Server headers: %s",headers);

         //--- Saving the data to a file

         int filehandle=FileOpen("url.htm",FILE_WRITE|FILE_BIN);

         if(filehandle!=INVALID_HANDLE)

           {

            //--- Saving the contents of the result[] array to a file
            FileWriteArray(filehandle,result,0,ArraySize(result));

            //--- Closing the file

            FileClose(filehandle);

           }

         else

            Print("Error in FileOpen. Error code =",GetLastError());

        }

      else

         PrintFormat("Downloading '%s' failed, error code %d",url,res);

     }



  }
//+------------------------------------------------------------------+
