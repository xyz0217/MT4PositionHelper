//初始化
void OnInit15()
  {
   v15读取文件();
  }
//反初始化
void OnDeinit15()
  {
   v15保存文件();
  }
//保存文件
bool v15保存文件()
  {
   string m_FileName =   "MT4PositionHelper\\通用条件.CSV";
   int fh = FileOpen(m_FileName, FILE_CSV | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备写入时打开文件失败: " + m_FileName);
      return(false);
     }
   FileWrite(fh, "0订单号",//0
             "1id",  //1
             "2注释",//2
             "3状态",//3
             "4交易品种",
             "5类型",
             "6手数",//4
             "7类别",
             "8开仓时间",//5
             "9开仓价",//6
             "10止损价",//7
             "11止盈价",//8
             "12魔术号",//8
             "13时间限制",
             "14空",
             "15附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾"); //表头
   for(int i = 0; i < zs15; i++)
     {
      FileWrite(fh, OT[i][0], OT[i][1], OT[i][2], OT[i][3], OT[i][4], OT[i][5], OT[i][6], OT[i][7], OT[i][8], OT[i][9], OT[i][10],
                OT[i][11], OT[i][12], OT[i][13], OT[i][14],
                "15附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾");
     }
   FileClose(fh);
//
   m_FileName = "MT4PositionHelper\\开仓条件.CSV";
   fh = FileOpen(m_FileName, FILE_CSV | FILE_READ | FILE_WRITE |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备写入时打开文件失败: " + m_FileName);
      return(false);
     }
   FileWrite(fh, "0订单号",//0
             "1开仓注释",
             "2开仓TF",
             "3开仓依据",
             "4id",
             "5开仓TF",
             "6开仓依据",
             "7id",
             "8开仓TF",
             "9开仓依据",
             "10id",
             "11参数1",
             "12参数2",
             "13重复次数",
             "14间隔分钟",
             "15止损点",
             "16止盈点",
             "17空",
             "18空",
             "19空",
             "20附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾"); //表头
   for(int i = 0; i < zs15; i++)
     {
      FileWrite(fh, OO[i][0], OO[i][1], OO[i][2], OO[i][3], OO[i][4], OO[i][5], OO[i][6], OO[i][7], OO[i][8], OO[i][9], OO[i][10],
                OO[i][11], OO[i][12], OO[i][13], OO[i][14], OO[i][15], OO[i][16], OO[i][17], OO[i][18], OO[i][19],
                "20附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾");
     }
   FileClose(fh);
   m_FileName = "MT4PositionHelper\\止损条件.CSV";
   fh = FileOpen(m_FileName, FILE_CSV | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备写入时打开文件失败: " + m_FileName);
      return(false);
     }
   FileWrite(fh, "0订单号",
             "1止损注释",
             "2止损TF",
             "3止损依据",
             "4止损keyi",
             "5止损TF",
             "6止损依据",
             "7止损keyi",
             "8止损TF",
             "9止损依据",
             "10止损keyi",
             "11参数1",
             "12参数2",
             "13空",
             "14空",
             "15附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾"); //表头
   for(int i = 0; i < zs15; i++)
     {
      FileWrite(fh, OSL[i][0], OSL[i][1], OSL[i][2], OSL[i][3], OSL[i][4], OSL[i][5], OSL[i][6], OSL[i][7], OSL[i][8], OSL[i][9], OSL[i][10],
                OSL[i][11], OSL[i][12], OSL[i][13], OSL[i][14],
                "15附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾");
     }
   FileClose(fh);
   m_FileName = "MT4PositionHelper\\止盈条件.CSV";
   fh = FileOpen(m_FileName, FILE_CSV | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备写入时打开文件失败: " + m_FileName);
      return(false);
     }
   FileWrite(fh, "0订单号",
             "1止盈注释",
             "2止盈TF",
             "3止盈依据",
             "4止盈keyi",
             "5止盈TF",
             "6止盈依据",
             "7止盈keyi",
             "8止盈TF",
             "9止盈依据",
             "10止盈keyi",
             "11参数1",
             "12参数2",
             "13空",
             "14空",
             "15附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾"); //表头
   for(int i = 0; i < zs15; i++)
     {
      FileWrite(fh, OTP[i][0], OTP[i][1], OTP[i][2], OTP[i][3], OTP[i][4], OTP[i][5], OTP[i][6], OTP[i][7], OTP[i][8], OTP[i][9], OTP[i][10],
                OTP[i][11], OTP[i][12], OTP[i][13], OTP[i][14],
                "15附加填充注释壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾壹贰叁肆伍陆柒捌玖拾");
     }
   FileClose(fh);
   return(true);
  }

//保存文件
void v15读取文件()
  {
   string m_FileName = "MT4PositionHelper\\通用条件.CSV";
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备读取时打开文件失败: " + m_FileName);
      return;
     }
   string loadtemp[22];
   FileReadString(fh);//先空读,跳过第一行标题,
   for(int i = 0; i < zs15; i++)
     {
      string loadtxt = FileReadString(fh);
      int zs = StringSplit(loadtxt, StringGetCharacter(",", 0), loadtemp);//分界符,返回数量
      if(zs > lieshu)
         zs = lieshu;
      for(int i2 = 0; i2 < zs; i2++)
        {
         OT[i][i2] = loadtemp[i2];
        }
     }
   FileClose(fh);
//开仓条件
   m_FileName =  "MT4PositionHelper\\开仓条件.CSV";
   fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备读取时打开文件失败: " + m_FileName);
      return;
     }
   FileReadString(fh);//先读取第一行标题
   for(int i = 0; i < zs15; i++)
     {
      string loadtxt = FileReadString(fh);
      int zs = StringSplit(loadtxt, StringGetCharacter(",", 0), loadtemp);//分界符,返回数量
      if(zs > lieshu)
         zs = lieshu;
      for(int i2 = 0; i2 < zs; i2++)
        {
         OO[i][i2] = loadtemp[i2];
        }
     }
   FileClose(fh);
//止损条件
   m_FileName =  "MT4PositionHelper\\止损条件.CSV";
   fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备读取时打开文件失败: " + m_FileName);
      return;
     }
   FileReadString(fh);//先读取第一行标题
   for(int i = 0; i < zs15; i++)
     {
      string loadtxt = FileReadString(fh);
      int zs = StringSplit(loadtxt, StringGetCharacter(",", 0), loadtemp);//分界符,返回数量
      if(zs > lieshu)
         zs = lieshu;
      for(int i2 = 0; i2 < zs; i2++)
        {
         OSL[i][i2] = loadtemp[i2];
        }
     }
   FileClose(fh);//
//止盈条件
   m_FileName =  "MT4PositionHelper\\止盈条件.CSV";
   fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE  |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("准备读取时打开文件失败: " + m_FileName);
      return;
     }
   FileReadString(fh);//先读取第一行标题
   for(int i = 0; i < zs15; i++)
     {
      string loadtxt = FileReadString(fh);
      int zs = StringSplit(loadtxt, StringGetCharacter(",", 0), loadtemp);//分界符,返回数量
      if(zs > lieshu)
         zs = lieshu;
      for(int i2 = 0; i2 < zs; i2++)
        {
         OTP[i][i2] = loadtemp[i2];
        }
     }
   FileClose(fh);
  }
//+------------------------------------------------------------------+
