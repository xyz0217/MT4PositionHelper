//样板 不要删
////
//void fw00(const int fh)
//  {
//   FileWrite(fh, );
//   FileWrite(fh, );
//   FileWrite(fh, );
//   FileWrite(fh, );
//   FileWrite(fh, );
//  }
////
//void fr00(const int fh)
//  {
//    = sb(FileReadString(fh));
//    = (int)(FileReadString(fh));
//    = (double)(FileReadString(fh));
//  }
// 将面板中的设置保存到文件中。
void 保存文件参数()
  {
   string m_FileName = "MT4PositionHelper\\参数.txt";
   FileDelete(m_FileName);//先删除,再重新创建
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("文件写入");
      return;
     }
   FileWrite(fh, d08lot);
   FileWrite(fh, d22lot);
   for(int i = 0; i < zs28; i++)//28复选订单号
      FileWrite(fh, a28订单号[i]);
   FileWrite(fh, i31);
   FileWrite(fh, i37N);
   FileWrite(fh, i37sele);
   FileWrite(fh, b38启用);
   FileWrite(fh, b38底标开关);
   fw00(fh);
   fw06(fh);
   fw10(fh);//11在27
   fw19(fh);
   FileWrite(fh, "22趋势识别---------------------------------");
   fw22(fh);
   FileWrite(fh, "23关键点列表操作---------------------------------");
   fw23(fh);
   FileWrite(fh, "27---------------------------------");
   fw27(fh);
   fw36(fh);
   fw40(fh);//41在40
   fw42(fh);
   FileWrite(fh, i43dep);
   fw47(fh);
   fw61(fh);
   FileWrite(fh, "end");
   FileClose(fh);//关闭文件
   return;
  }
// 读取文件加载设置到面板。 
void 读取文件参数()
  {
   string m_FileName = "MT4PositionHelper\\参数.txt";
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
      d08lot = (double)FileReadString(fh);
      if(d08lot < 0.01)
         d08lot = 0.01;
      d22lot = (double)FileReadString(fh);
      if(d22lot < 0.01)
         d22lot = 0.01;
      for(int i = 0; i < zs28; i++)//28复选订单号
         a28订单号[i] = (int)(FileReadString(fh));
      i31 = (int)(FileReadString(fh));
      i37N = (int)(FileReadString(fh));
      i37sele = (int)(FileReadString(fh));
      b38启用 = sb(FileReadString(fh));
      b38底标开关 = sb(FileReadString(fh));
      fr00(fh);
      fr06(fh);
      fr10(fh);//11在27
      fr19(fh);
      FileReadString(fh);//空
      fr22(fh);
      FileReadString(fh);//空
      fr23(fh);
      FileReadString(fh);//空
      fr27(fh);
      fr36(fh);
      fr40(fh);
      fr42(fh);
      i43dep = (int)FileReadString(fh);
      fr47(fh);
      fr61(fh);
      if(FileReadString(fh) != "end")
         Print("初始参数");
     }
   FileClose(fh);//关闭文件
  }
//保存文件
void 批量保存参数文件()
  {
   string m_FileName =   "MT4PositionHelper\\坐标.CSV";
   int fh = FileOpen(m_FileName, FILE_CSV | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备写入时打开文件失败: " + m_FileName);
      return;
     }
   for(int i = 0; i < mzs; i++)
      FileWrite(fh, B[i], X[i], Y[i]);
   FileClose(fh);
  }
//保存文件
void 批量读取参数文件()
  {
   string loadtxt;
   string arr[4];//最大行
   string m_FileName = "MT4PositionHelper\\坐标.CSV";
   if(!FileIsExist(m_FileName))
     {
      Print("初次运行");
      X[0]=0;
      Y[0]=400;
      B[0] = false;//主菜单关闭
    if(MQLInfoInteger(MQL_TESTER)==0)
     {
      X[0]=0;
      Y[0]=400;
      B[0] = false;//主菜单关闭
     }
      return;
     }
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备读取时打开文件失败: " + m_FileName);
      return;
     }
   for(int i = 0; i < mzs; i++)
     {
      if(FileIsEnding(fh))
         return;
      loadtxt = FileReadString(fh);
      int zs = StringSplit(loadtxt, StringGetCharacter(",", 0), arr);//分界符,返回数量
      if(zs < 3)
        {
         FileClose(fh);
         return;
        }
      B[i] = sb(arr[0]);
      X[i] = (double)arr[1];
      Y[i] = (double)arr[2];
     }
   FileClose(fh);
  }
//字符转逻辑
bool sb(string txt)
  {
   if(txt == "true" || txt == "TRUE")
      return(true);
   else
      return(false);
  }
//
