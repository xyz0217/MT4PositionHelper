//自动计算英语和汉字混合的宽度
double slencn(const string txt, const double enb = 0.9, const double cnb = 1.3)
  {
   int slen = StringLen(txt); //获取字符的长度
   double Lenxx = 0;
   int Char;
   for(int i = 0; i < slen; i++)
     {
      Char = StringGetCharacter(txt, i);
      if(Char < 256)//英文
         Lenxx = Lenxx + enb;//英文宽度对英文高度的比率 //不同的字体需要微调
      else
         Lenxx = Lenxx + cnb; //汉字宽度对于英文高度的比率
     }
   return(Lenxx);
  }

//发送信息
bool SendInfo(string msgTitle, string msgContent=NULL)
  {
   if(sendalert)
      Alert(msgTitle+" "+msgContent);
   if(sendmail&& !menu3[23])
      SendMail(msgTitle, msgContent);
   if(sendapp&& !menu3[23])
      SendNotification(msgTitle+" "+msgContent);
   if(sendWeChat && !menu3[23])
      SendMessage(msgTitle, msgContent);
   return(true);
  }




//+------------------------------------------------------------------+
