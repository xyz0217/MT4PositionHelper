//
bool G_current;//针对当前图表货币,或全部货币
bool sendmail = false;
bool sendapp = false;
bool sendalert = false;
bool sendWeChat =false;
int  i06挂单时效 = 0; //分钟
bool b06挂单确认 = false;
bool b06开仓确认 = false;
bool b06盈损确认 = false;
bool b06平仓确认 = false;
//写文件
void fw06(const int fh)
  {
   FileWrite(fh, i06挂单时效);
   FileWrite(fh, G_comment);//8
   FileWrite(fh, b06挂单确认);//0
   FileWrite(fh, b06开仓确认);
   FileWrite(fh, b06盈损确认);
   FileWrite(fh, b06平仓确认);
   FileWrite(fh, err0tc);
   FileWrite(fh, err9tc);
   FileWrite(fh, err0Sound);
   FileWrite(fh, err9Sound);
   FileWrite(fh, err130);
   FileWrite(fh, sendmail);
   FileWrite(fh, sendapp);//10
   FileWrite(fh, sendalert);
   FileWrite(fh, sendWeChat);
   FileWrite(fh, tickSound);//12
   FileWrite(fh, i40MA);//0
   FileWrite(fh, i40PRICE);//0
   FileWrite(fh, i40METHOD);//0
  }
//文件读
void fr06(const int fh)
  {
   i06挂单时效 = (int)FileReadString(fh);
   G_comment = FileReadString(fh);//8
   b06挂单确认 = sb(FileReadString(fh));//0
   b06开仓确认 = sb(FileReadString(fh));
   b06盈损确认 = sb(FileReadString(fh));
   b06平仓确认 = sb(FileReadString(fh));
   err0tc = sb(FileReadString(fh));
   err9tc = sb(FileReadString(fh));
   err0Sound = sb(FileReadString(fh));
   err9Sound = sb(FileReadString(fh));
   err130 = sb(FileReadString(fh));
   sendmail = sb(FileReadString(fh));
   sendapp = sb(FileReadString(fh));//10
   sendalert = sb(FileReadString(fh));
   sendWeChat = sb(FileReadString(fh));
   tickSound = sb(FileReadString(fh));//12
   i40MA = (int)FileReadString(fh);//0
   i40PRICE = (ENUM_APPLIED_PRICE)FileReadString(fh);//0
   i40METHOD = (ENUM_MA_METHOD)FileReadString(fh);//0
  }
#include "12系统显示.mqh"
#include "33均线设置.mqh"
#include "06参数OCE.mqh"
#include "19颜色\19头部_颜色.mqh"
#include "21选择线形\21头部_线型.mqh"

//编辑输入
void menu06()
  {
   int inx = 6;
   string p2 = p + "06_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
   double  h = gh, x = X[inx], x1 = x, y = Y[inx], w = 5;
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y,  h, h);  //
   x += d(h);
   w = 30;
   Edit(B[inx], p2 + "m", "06 参数设置", "标题可拖动", x, y, w, h);
   xm(6);
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "弹窗信息标签", "弹窗确认", "选择是否弹窗", x, y, w, h);
   x += d(w);
   w = 5.5;
   Edit(B[inx], p2 + "开仓确认", (b06开仓确认) ? "开仓时√" : "开仓时×", "开仓时是否弹窗确认", x, y, w, h);
   obg(p2 + "开仓确认", (b06开仓确认) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "挂单确认", (b06挂单确认) ? "挂单时√" : "挂单时×", "挂单时是否弹窗确认", x, y, w, h);
   obg(p2 + "挂单确认", (b06挂单确认) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "平仓确认", (b06平仓确认) ? "平仓时√" : "平仓时×", "平仓时是否弹窗确认", x, y, w, h);
   obg(p2 + "平仓确认", (b06平仓确认) ? c1 : c0);
   x += d(w);
   w = 9.5;
   Edit(B[inx], p2 + "盈损确认", (b06盈损确认) ? "修改止盈止损√" : "修改止盈止损×", "修改止盈止损时是否弹窗确认", x, y, w, h);
   obg(p2 + "盈损确认", (b06盈损确认) ? c1 : c0);
   x += d(w);
   w = 7;
   x = x1;
   y += d(h);
   Edit(B[inx], p2 + "成功弹窗", (err0tc) ? "成功弹窗√" : "成功弹窗×", "执行成功时是否弹窗", x, y, w, h);
   obg(p2 + "成功弹窗", (err0tc) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "报错弹窗", (err9tc) ? "报错弹窗√" : "报错弹窗×", "报错时是否弹窗", x, y, w, h);
   obg(p2 + "报错弹窗", (err9tc) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "130报错", (err130) ? "130报错√" : "130报错×", "单独关闭130报错\n移动止损时距离价格过近", x, y, w, h);
   obg(p2 + "130报错", (err130) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "成功声音", (err0Sound) ? "成功声音√" : "成功声音×", "执行成功时是否发出下单的声音", x, y, w, h);
   obg(p2 + "成功声音", (err0Sound) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "报错声音", (err9tc) ? "报错声音√" : "报错声音×", "报错时是否发出超时的声音", x, y, w, h);
   obg(p2 + "报错声音", (err9tc) ? c1 : c0);
   x += d(w);
   Edit(B[inx], p2 + "点击声音", (tickSound) ? "点击声音√" : "点击声音×", "点击时是否发出声音", x, y, w, h);
   obg(p2 + "点击声音", (tickSound) ? c1 : c0);
   x += d(w);
   x = x1;
   y += d(h);
   w = 3;
   Edit(B[inx], p2 + "滑点标签", "滑点", "设置滑点数", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "滑点", (string)G_slip, "设置滑点数", x, y, w, h, false);
   x += d(w);
   w = 4.5;
   Edit(B[inx], p2 + "魔术号标签", "魔术号", "设置魔术号\n程序内部识别码", x, y, w, h);
   x += d(w);
   Edit(B[inx], p2 + "魔术号", (string)G_magic, "设置魔术号\n程序内部识别码", x, y, w, h, false);
   x += d(w);
   w = 4.5;
   Edit(B[inx], p2 + "注释标签", "注释:", "用本程序下单时,加上注释", x, y, w, h);
   x += d(w);
   w = 15;
   Edit(B[inx], p2 + "注释", G_comment, "用本程序下单时,加上注释\n注释有字符数量限制,多余的字符将被删除\n纯中文限制15个以内,纯英文限制27个\n混合未知多余删除", x, y, w, h, false);
   ObjectSetInteger(0,  p2 + "注释", OBJPROP_ALIGN, ANCHOR_LEFT); //ANCHOR_LOWER
   x = x1;
   y += d(h);
   w = 6;
   Edit(B[inx], p2 + "发送提醒", "发送提醒", "发送消息提醒的不同方式 需要提前设置好参数 不需要全部开启", x, y, w, h);
   x += d(w);
   w = 9.5;
   Edit(B[inx], p2 + "App", (sendapp) ? "发送App推送√" : "发送App推送×", "向MT4手机端发送推送通知 先在 设置 里配置好MetaQuotes ID 可以向MT4/MT5手机端发送\n建议苹果手机使用 国内的安卓机由于屏蔽了谷歌服务无法收到消息 据传部分华为机型可用 使用前先测试\n谨慎开启交易变动提醒 有发送频率限制", x, y, w, h);
   obg(p2 + "App", (sendapp) ? c1 : c0);
   x += d(w);
   w = 7.5;
   Edit(B[inx], p2 + "Email", (sendmail) ? "发送Email√" : "发送Email×", "邮件报警 需要提前在 MT4软件设置好邮件相关配置  这个功能设置时会有问题 比较坑 具体看\n快捷键说明书一步一步按说明走 不然一定掉坑里 哈哈", x, y, w, h);
   obg(p2 + "Email", (sendmail) ? c1 : c0);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "弹窗", (sendalert) ? "发送弹窗√" : "发送弹窗×", "弹窗提醒 可以在MT4设置里设置提醒声音", x, y, w, h);
   obg(p2 + "弹窗", (sendalert) ? c1 : c0);
   x += d(w);
   w = 7;
   Edit(B[inx], p2 + "微信", (sendWeChat) ? "发送微信√" : "发送微信×", "先打开网站 xtuis.cn 微信扫码关注下公众号 生成的Token ID 填入EA设置参数e3中 再把 https://wx.xtuis.cn/ 这个网址 符号不要打错 添加到 MT4软件-配置-EA交易\n下面允许的网站里 免费的服务 请不要滥用 使用过度频繁 可能会封号 如果好用也请捐赠支持下 谢谢", x, y, w, h);
   obg(p2 + "微信", (sendWeChat) ? c1 : c0);
   x += d(w);
   x = x1;
   y += d(h);
   w = 7;
   Edit(B[inx], p2 + "0301", "挂单有效期", "挂单有效期N分钟\n以开始挂单的时间算\n到期后取消挂单\n如果是0不限期", x, y, w, h);
   x += d(w);
   w = 3;
   Edit(B[inx], p2 + "0302", is(i06挂单时效), "挂单有效期N分钟\n以开始挂单的时间算\n到期后取消挂单\n如果是0不限期", x, y, w, h, false);
   x += d(w);
   Edit(B[inx], p2 + "0303", "分钟", "分钟,可以大于60\n比如120分钟,随意设置\n如果是0不限期", x, y, w, h);
   x += d(w);
  }
//
//+------------------------------------------------------------------+
