
//写文件
void fw00(const int fh)
  {
   FileWrite(fh, G_lot);
   FileWrite(fh, G_zt);//0
   FileWrite(fh, G_SL);
   FileWrite(fh, G_TP);
   FileWrite(fh, G_slip);
   FileWrite(fh, G_protect_int);
   FileWrite(fh, G_magic);
   FileWrite(fh, tfi);
  }
//文件读
void fr00(const int fh)
  {
   G_lot = (double)FileReadString(fh);
   if(G_lot < 0.01 || G_lot > 20)
      G_lot = 0.01;
   G_zt = (int)FileReadString(fh);//0
   G_SL = (int)FileReadString(fh);
   G_TP = (int)FileReadString(fh);
   G_slip = (int)FileReadString(fh);
   G_protect_int = (int)FileReadString(fh);
   G_magic = (int)FileReadString(fh);
   tfi = (int)FileReadString(fh);
  }
//+------------------------------------------------------------------+
