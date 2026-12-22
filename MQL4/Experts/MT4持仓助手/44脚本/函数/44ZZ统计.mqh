//
void v44ZZ多空幅度统计()
  {
   Print("end----------------------");
   double duo[10];
   double kong[10];
   ArrayResize(duo, i44dep);
   ArrayResize(kong, i44dep);
   ArrayInitialize(duo, 0);
   ArrayInitialize(kong, 0);
   int duoi = 0, kongi = 0;
   GetZZarr(T, i44dep);
   //for(int i = 0; i < i44dep - 1; i++)
   //  {
   //   Print(T[i], " ", T[i + 1]);
   //   //Print("多=", duo[duoi], " 空=", kong[kongi]);
   //  }
   for(int i = 0; i < ArraySize(T) - 1; i++)
     {
      if(T[i] > T[i + 1])
        {
         duo[duoi] = T[i] - T[i + 1];
         Print(i, " 多 ",  DoubleToString(duo[duoi], 5));
         duoi++;
        }
      else
        {
         kong[kongi] = T[i + 1] - T[i];
         Print(i, " 空 ", DoubleToString(kong[kongi], 5));
         kongi++;
        }
     }
   for(int i = 0; i < i44dep - 1; i++)
     {
      if(duo[i] > 0 || kong[i] > 0)
         Print(i, " 多空=", T[i], " 多=", DoubleToString(duo[i], 5), " 空=", DoubleToString(kong[i], 5));
     }
   Print("ZZ多空幅度统计---------------------");
  }
//+------------------------------------------------------------------+
