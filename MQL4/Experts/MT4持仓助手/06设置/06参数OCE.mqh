//图表事件
void OCE06(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(!B[6])
      return;
   string p2 = p  + "06_";
   if(id == CHARTEVENT_OBJECT_CLICK)//单击项目
     {
      if(sparam == p2  + "开仓确认")
        {
         b06开仓确认 = !b06开仓确认;
         otxt(sparam, (b06开仓确认) ? "开仓时√" : "开仓时×");
         obg(sparam, (b06开仓确认) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "挂单确认")
        {
         b06挂单确认 = !b06挂单确认;
         otxt(sparam, (b06挂单确认) ? "挂单时√" : "挂单时×");
         obg(sparam, (b06挂单确认) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "平仓确认")
        {
         b06平仓确认 = !b06平仓确认;
         otxt(p  + "05_确认", (b06平仓确认) ? "确认" : "立即");
         obg(p  + "05_确认", (b06平仓确认) ? c1 : c0);
         otxt(sparam, (b06平仓确认) ? "平仓时√" : "平仓时×");
         obg(sparam, (b06平仓确认) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "盈损确认")
        {
         b06盈损确认 = !b06盈损确认;
         otxt(sparam, (b06盈损确认) ? "修改止盈止损√" : "修改止盈止损×");
         obg(sparam, (b06盈损确认) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "成功弹窗")
        {
         err0tc = !err0tc;
         otxt(sparam, (err0tc) ? "成功弹窗√" : "成功弹窗×");
         obg(sparam, (err0tc) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "报错弹窗")
        {
         err9tc = !err9tc;
         otxt(sparam, (err9tc) ? "报错弹窗√" : "报错弹窗×");
         obg(sparam, (err9tc) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "报错声音")
        {
         err9Sound = !err9Sound;
         otxt(sparam, (err9Sound) ? "报错声音√" : "报错声音×");
         obg(sparam, (err9Sound) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "成功声音")
        {
         err0Sound = !err0Sound;
         otxt(sparam, (err0Sound) ? "成功声音√" : "成功声音×");
         obg(sparam, (err0Sound) ? c1 : c0);
         return;
        }
      if(sparam == p2  + "130报错")
        {
         err130 = !err130;
         otxt(sparam, (err130) ? "130报错√" : "130报错×");
         obg(sparam, (err130) ? c1 : c0);
         return;
        }
      if(sparam == p2 + "App")
        {
         sendapp = !sendapp;
         obg(p2 + "App", (sendapp) ? c1 : c0);
         otxt(sparam, (sendapp) ? "发送App推送√" : "发送App推送×");
         return;
        }
      if(sparam == p2 + "Email")
        {
         sendmail = !sendmail;
         obg(p2 + "Email", (sendmail) ? c1 : c0);
         otxt(sparam, (sendmail) ? "发送Email√" : "发送Email×");
         return;
        }
      if(sparam == p2 + "弹窗")
        {
         sendalert = !sendalert;
         obg(p2 + "弹窗", (sendalert) ? c1 : c0);
         otxt(sparam, (sendalert) ? "发送弹窗√" : "发送弹窗×");
         return;
        }
        
              if(sparam == p2 + "微信")
        {
         sendWeChat = !sendWeChat;
         obg(p2 + "微信", (sendWeChat) ? c1 : c0);
         otxt(sparam, (sendWeChat) ? "发送微信√" : "发送微信×");
         return;
        }
        
      if(sparam == p2 + "点击声音")
        {
         tickSound = !tickSound;
         obg(sparam, (tickSound) ? c1 : c0);
         otxt(sparam, (tickSound) ? "点击声音√" : "点击声音×");
         return;
        }
     }
   if(id == CHARTEVENT_OBJECT_ENDEDIT) //编辑框
     {
      if(sparam ==  p2 + "滑点")
        {
         G_slip = (int)StrToInteger(otxt(sparam));
         otxt(sparam, is(G_slip));
         otxt(p  + "03_" + "huadian", is(G_slip));
         return;
        }
      if(sparam ==  p2 + "魔术号")
        {
         G_magic = (int)StrToInteger(otxt(sparam));
         otxt(sparam, is(G_magic));
         return;
        }
      if(sparam ==  p2 + "注释")
        {
         G_comment = otxt(sparam);
         StringSetLength(G_comment, 27);
         otxt(sparam, G_comment);
         return;
        }
      if(sparam ==  p2 + "0302")
        {
         i06挂单时效 = si(otxt(sparam));
         if(i06挂单时效 != 0 && i06挂单时效 < 11)
           {
            i06挂单时效 = 0;
            tc("挂单有效期必须大于10分钟,或者改为0取消有效期");
           }
         otxt(sparam, is(i06挂单时效));
         return;
        }
     }
  }
//+------------------------------------------------------------------+
