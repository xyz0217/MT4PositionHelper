//+------------------------------------------------------------------+
void 保存文件45()
  {
   string m_FileName = "MT4PositionHelper\\45简单注释.txt";
   FileDelete(m_FileName);//先删除,再重新创建
   int fh = FileOpen(m_FileName, FILE_TXT | FILE_READ | FILE_WRITE | FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      error("文件写入");
      return;
     }
   FileWrite(fh, zs45w);
   for(int i = 0; i < zs45; i++)
     {
      for(int j = 0; j < 5; j++)
         FileWrite(fh, s45arr[i][j]);
     }
   FileClose(fh);//关闭文件
   return;
  }
// 读取文件加载设置到面板。
void 读取文件45()
  {
   string m_FileName = "MT4PositionHelper\\45简单注释.txt";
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
      zs45w = (int)(FileReadString(fh));
      if(zs45w < 4)
         zs45w = 4;
      if(zs45w > 30)
         zs45w = 30;
      zs45 = OrdersTotal();
      ArrayResize(s45arr, zs45);
      for(int i = 0; i < zs45; i++)
        {
         for(int j = 0; j < 5; j++)
            s45arr[i][j] = FileReadString(fh);
        }
     }
   FileClose(fh);//关闭文件
  }
//
void v45订单删存()
  {
   for(int i = 0; i < zs45; i++)
     {
      if(l(s45arr[i][4]) > 2 && l(s45arr[i][0]) > 7 && !存在订单((int)s45arr[i][0]))
        {
         v45保存历史(i);
         for(int j = i; j < zs45 - 1; j++)
           {
            for(int j2 = 0; j2 < 5; j2++)
               s45arr[j][j2] = s45arr[j + 1][j2];
           }
         zs45--;
        }
     }
  }
//
void v45保存历史(const int i)
  {
   string m_FileName =  "MT4PositionHelper\\" + is(Year()) + "已平仓简单注释45.CSV";
   Print("保存", m_FileName);
   int fh = FileOpen(m_FileName, FILE_CSV | FILE_READ | FILE_WRITE |  FILE_SHARE_READ | FILE_SHARE_WRITE, ',');
   if(fh == INVALID_HANDLE)
     {
      tc("保存 " + m_FileName + " 文件时出错");
      return;//出错返回
     }
   if(FileSeek(fh, 0, SEEK_END))//到结尾
      FileWrite(fh, s45arr[i][0], s45arr[i][1], s45arr[i][2], s45arr[i][3], s45arr[i][4]);
   FileClose(fh);//文件关闭
  }
//
void v45添加订单()
  {
   for(int i = 0; i < OrdersTotal(); i++)
     {
      if(!OrderSelect(i, SELECT_BY_POS, MODE_TRADES))
         continue;//选择失败
      if(数组存在订单45(OrderTicket()))
         continue;
      else
         v45添加订单2(OrderTicket());
     }
  }
//
void v45添加订单2(const int tickct)
  {
   for(int i = 0; i < zs45; i++)
     {
      if(l(s45arr[i][0]) < 8)
        {
         s45arr[i][0] = is(tickct);
         s45arr[i][1] = OrderSymbol();
         s45arr[i][2] = outOrderType(OrderType());
         s45arr[i][3] = ds2(OrderLots());
         s45arr[i][4] = "";
         return;
        }
     }
  }
//
bool 数组存在订单45(const int tickct)
  {
   for(int i = 0; i < zs45; i++)
     {
      if(tickct == (int)s45arr[i][0])
         return(true);
     }
   return(false);
  }
//+------------------------------------------------------------------+
