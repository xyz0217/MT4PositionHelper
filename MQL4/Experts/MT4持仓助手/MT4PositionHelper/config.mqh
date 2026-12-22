//+------------------------------------------------------------------+
//|                                                       config.mqh |
//|                                                          xyz0217 |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "xyz0217"
#property link      "https://www.mql5.com"
#property strict

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_fw01(const int fh)//写入文件
  {
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_a+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_b+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_c+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_d+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_dd+is(i)));      

   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_e+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_f+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_g+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_h+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_hh+is(i)));      

   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_i+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_j+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_k+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_l+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_ll+is(i))); 
      
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_m+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_n+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_o+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_p+is(i)));
   for(int i = 0; i < menu_zs3; i++)//
      FileWrite(fh, otxt(pre3_q+is(i)));            
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void config_fr01(const int fh)//读取文件
  {
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_a+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_b+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_c+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_d+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_dd+is(i), FileReadString(fh));
      
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_e+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_f+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_g+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_h+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_hh+is(i), FileReadString(fh));
      
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_i+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_j+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_k+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_l+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_ll+is(i), FileReadString(fh));    

   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_m+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_n+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_o+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_p+is(i), FileReadString(fh));
   for(int i = 0; i < menu_zs3; i++)//
      otxt(pre3_q+is(i), FileReadString(fh));          
  }
//+------------------------------------------------------------------+
