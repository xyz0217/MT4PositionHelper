////fw42(fh);
void fw19(const int fh)//文件写
  {
   CC[1] = clrm;//以当前颜色为准
   CC[2] = c0;
   CC[3] = c1;
   CC[4] = clre;
   CC[5] = clrt;
   CC[6] = clrbk;
   CC[7] = cr;
   CC[8] = cb;
   CC[9] = ChartDownColorGet();//阴线
   CC[10] = ChartBearColorGet();//阴烛
   CC[11] = ChartUPColorGet();//阳线
   CC[12] = ChartBullColorGet();//阳烛
   for(int i = 0; i < zsc; i++)
      FileWrite(fh, CC[i]);
   for(int i = 0; i < zsl; i++)
     {
      FileWrite(fh, lc[i]);
      FileWrite(fh, ls[i]);
      FileWrite(fh, lw[i]);
     }
  }
//fr42(fh);
void fr19(const int fh)//文件读
  {
   for(int i = 0; i < zsc; i++)
      CC[i] = (color)FileReadString(fh);
   if((int)CC[1] > 0)//检查
     {
      clrm = CC[1];
      c0 = CC[2];
      c1 = CC[3];
      clre = CC[4];
      clrt = CC[5];
      clrbk = CC[6];
      cr = CC[7];
      cb = CC[8];
      CC[9] = ChartDownColorGet();//阴线
      CC[10] = ChartBearColorGet();//阴烛
      CC[11] = ChartUPColorGet();//阳线
      CC[12] = ChartBullColorGet();//阳烛
     }
   else
     {
      c0 = C'229,229,237';//没按下颜色
      c1 = C'189,189,199';//按下颜色
      clrm = C'200,200,200'; //标题颜色
      clre = clrLightGray;//编辑框
      clrt = clrBlack;
     }
//线型
   for(int i = 0; i < zsl; i++)
     {
      lc[i] = (color)FileReadString(fh);
      if((int)lc[i] < 1)
         lc[i] = clrYellow;
      ls[i] = (ENUM_LINE_STYLE)FileReadString(fh);
      lw[i] = (int)FileReadString(fh);
     }
  }
//
