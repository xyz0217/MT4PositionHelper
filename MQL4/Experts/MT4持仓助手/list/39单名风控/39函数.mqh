//+------------------------------------------------------------------+
void 保存文件39()
  {
   string m_FileName = "MT4PositionHelper\\39单名风控.txt";
   FileDelete(m_FileName);//先删除,再重新创建
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("文件写入");
      return;
     }//写入
   FileWrite(fh, i39间隔);
   for(int i = 0; i < zs39; i++)
     {
      FileWrite(fh, S39[i]);
      for(int j = 0; j < 5; j++)//2和5不保存
        {
         if(j == 2)
            continue;
         FileWrite(fh, D39[i][j]);
        }
     }
//end写入
   FileClose(fh);//关闭文件
   return;
  }
// 读取文件加载设置到面板。
void 读取文件39()
  {
   string m_FileName = "MT4PositionHelper\\39单名风控.txt";
   if(!FileIsExist(m_FileName))
      return;
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("文件读取");
      return;
     }
   while(!FileIsEnding(fh))//如果不到结束就执行
     {
      i39间隔 = (int)(FileReadString(fh));
      for(int i = 0; i < zs39; i++)
        {
         S39[i] = (FileReadString(fh));
         for(int j = 0; j < 5; j++)
           {
            if(j == 2)
               continue;
            D39[i][j] = (double)(FileReadString(fh));
           }
        }
     }
   FileClose(fh);//关闭文件
  }
//+------------------------------------------------------------------+
