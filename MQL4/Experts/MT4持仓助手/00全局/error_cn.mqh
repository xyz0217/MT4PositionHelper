//报错
//#define ts2(a) (Print(a," ",__FILE__," ",__LINE__))
bool err0tc = false;//执行成功是否弹窗
bool err0Sound = true;//执行成功是否有声音
bool err9tc = true;//是否报错弹窗
bool err9Sound = true; //报错声音
bool err130 = true;
bool tickSound = true;
string error(const string outstr ="")
  {
   int myErrorNum = GetLastError();
   if(myErrorNum == 0)//是否显示不报错的情况.
     {
      if(err0Sound)
         PlaySound("ok");//报错声音
      if(err0tc)
         Alert(outstr, " ", "成功执行!");
      return(outstr + " 成功执行!");
     }
   string myLastErrorStr;
   switch(myErrorNum)
     {
      case 0 :
         myLastErrorStr = "交易报错:0 没有错误返回";
         break;
      case 1 :
         myLastErrorStr = "交易报错:1 没有返回错误，可能是反复同价修改";
         break;
      case 2 :
         myLastErrorStr = "交易报错:2 一般错误";
         break;
      case 3 :
         myLastErrorStr = "交易报错:3 交易参数出错";
         break;
      case 4 :
         myLastErrorStr = "交易报错:4 交易服务器繁忙";
         break;
      case 5 :
         myLastErrorStr = "交易报错:5 客户终端软件版本太旧";
         break;
      case 6 :
         myLastErrorStr = "交易报错:6 没有连接交易服务器";
         break;
      case 7 :
         myLastErrorStr = "交易报错:7 操作权限不够";
         break;
      case 8 :
         myLastErrorStr = "交易报错:8 交易请求过于频繁";
         break;
      case 9 :
         myLastErrorStr = "交易报错:9 交易操作故障";
         break;
      case 64 :
         myLastErrorStr = "交易报错:64 账户被禁用";
         break;
      case 65 :
         myLastErrorStr = "交易报错:65 无效账户";
         break;
      case 128 :
         myLastErrorStr = "交易报错:128 交易超时";
         break;
      case 129 :
         myLastErrorStr = "交易报错:129 无效报价";
         break;
      case 130 :
         myLastErrorStr = "交易报错:130 止盈止损错误,距离当前价格太近.";
         if(!err130)
            return(myLastErrorStr);
         break;
      case 131 :
         myLastErrorStr = "交易报错:131 交易量错误";
         break;
      case 132 :
         myLastErrorStr = "交易报错:132 休市";
         break;
      case 133 :
         myLastErrorStr = "交易报错:133 禁止交易,可能是临时休市";
         break;
      case 134 :
         myLastErrorStr = "交易报错:134 资金不足";
         break;
      case 135 :
         myLastErrorStr = "交易报错:135 报价发生改变";
         break;
      case 136 :
         myLastErrorStr = "交易报错:136 建仓价过期 或 有数据发布 保证金不足 exness外汇平台";
         break;
      case 137 :
         myLastErrorStr = "交易报错:137 经纪商很忙";
         break;
      case 138 :
         myLastErrorStr = "交易报错:138 报价使用错误，检查 Ask、Bid";
         break;
      case 139 :
         myLastErrorStr = "交易报错:139 定单被锁定";
         break;
      case 140 :
         myLastErrorStr = "交易报错:140 只允许做买入类型操作";
         break;
      case 141 :
         myLastErrorStr = "交易报错:141 请求过多";
         break;
      case 145 :
         myLastErrorStr = "交易报错:145 过于接近报价，禁止修改";
         break;
      case 146 :
         myLastErrorStr = "交易报错:146 交易繁忙";
         break;
      case 147 :
         myLastErrorStr = "交易报错:147 交易期限被经纪商取消";
         break;
      case 148 :
         myLastErrorStr = "交易报错:148 持仓单数量超过经纪商的规定";
         break;
      case 149 :
         myLastErrorStr = "交易报错:149 禁止对冲";
         break;
      case 150 :
         myLastErrorStr = "交易报错:150 FIFO 禁则";
         break;
      case 4000:
         myLastErrorStr = "运行报错:4000 没有错误返回";
         break;
      case 4001:
         myLastErrorStr = "运行报错:4001 函数指针错误";
         break;
      case 4002:
         myLastErrorStr = "运行报错:4002 数组越界";
         break;
      case 4003:
         myLastErrorStr = "运行报错:4003 调用栈导致内存不足";
         break;
      case 4004:
         myLastErrorStr = "运行报错:4004 递归栈溢出";
         break;
      case 4005:
         myLastErrorStr = "运行报错:4005 堆栈参数导致内存不足";
         break;
      case 4006:
         myLastErrorStr = "运行报错:4006 字符串参数导致内存不足";
         break;
      case 4007:
         myLastErrorStr = "运行报错:4007 临时字符串导致内存不足";
         break;
      case 4008:
         myLastErrorStr = "运行报错:4008 字符串变量缺少初始化赋值";
         break;
      case 4009:
         myLastErrorStr = "运行报错:4009 字符串数组缺少初始化赋值";
         break;
      case 4010:
         myLastErrorStr = "运行报错:4010 字符串数组空间不够";
         break;
      case 4011:
         myLastErrorStr = "运行报错:4011 字符串太长";
         break;
      case 4012:
         myLastErrorStr = "运行报错:4012 因除数为零导致的错误";
         break;
      case 4013:
         myLastErrorStr = "运行报错:4013 除数为零";
         break;
      case 4014:
         myLastErrorStr = "运行报错:4014 错误的命令";
         break;
      case 4015:
         myLastErrorStr = "运行报错:4015 错误的跳转";
         break;
      case 4016:
         myLastErrorStr = "运行报错:4016 数组没有初始化";
         break;
      case 4017:
         myLastErrorStr = "运行报错:4017 禁止调用 DLL ";
         break;
      case 4018:
         myLastErrorStr = "运行报错:4018 库文件无法调用";
         break;
      case 4019:
         myLastErrorStr = "运行报错:4019 函数无法调用";
         break;
      case 4020:
         myLastErrorStr = "运行报错:4020 禁止调用智 EA 函数";
         break;
      case 4021:
         myLastErrorStr = "运行报错:4021 函数中临时字符串返回导致内存不够";
         break;
      case 4022:
         myLastErrorStr = "运行报错:4022 系统繁忙";
         break;
      case 4023:
         myLastErrorStr = "运行报错:4023 DLL 函数调用错误";
         break;
      case 4024:
         myLastErrorStr = "运行报错:4024 内部错误";
         break;
      case 4025:
         myLastErrorStr = "运行报错:4025 内存不够";
         break;
      case 4026:
         myLastErrorStr = "运行报错:4026 指针错误";
         break;
      case 4027:
         myLastErrorStr = "运行报错:4027 过多的格式定义";
         break;
      case 4028:
         myLastErrorStr = "运行报错:4028 参数计数器越界";
         break;
      case 4029:
         myLastErrorStr = "运行报错:4029 数组错误";
         break;
      case 4030:
         myLastErrorStr = "运行报错:4030 图表没有响应";
         break;
      case 4050:
         myLastErrorStr = "运行报错:4050 参数无效";
         break;
      case 4051:
         myLastErrorStr = "运行报错:4051 错误订单序列号,由于订单总数已变化";
         break;
      case 4052:
         myLastErrorStr = "运行报错:4052 字符串函数内部错误";
         break;
      case 4053:
         myLastErrorStr = "运行报错:4053 数组错误";
         break;
      case 4054:
         myLastErrorStr = "运行报错:4054 数组使用不正确";
         break;
      case 4055:
         myLastErrorStr = "运行报错:4055 自定义指标错误";
         break;
      case 4056:
         myLastErrorStr = "运行报错:4056 数组不兼容";
         break;
      case 4057:
         myLastErrorStr = "运行报错:4057 全局变量处理错误";
         break;
      case 4058:
         myLastErrorStr = "运行报错:4058 没有发现全局变量";
         break;
      case 4059:
         myLastErrorStr = "运行报错:4059 复盘模式中函数被禁用";
         break;
      case 4060:
         myLastErrorStr = "运行报错:4060 函数未确认";
         break;
      case 4061:
         myLastErrorStr = "运行报错:4061 发送邮件错误";
         break;
      case 4062:
         myLastErrorStr = "运行报错:4062 String 参数错误";
         break;
      case 4063:
         myLastErrorStr = "运行报错:4063 Integer 参数错误";
         break;
      case 4064:
         myLastErrorStr = "运行报错:4064 Double 参数错误";
         break;
      case 4065:
         myLastErrorStr = "运行报错:4065 数组参数错误";
         break;
      case 4066:
         myLastErrorStr = "运行报错:4066 历史数据有错误";
         break;
      case 4067:
         myLastErrorStr = "运行报错:4067 交易内部错误";
         break;
      case 4068:
         myLastErrorStr = "运行报错:4068 没有发现资源文件";
         break;
      case 4069:
         myLastErrorStr = "运行报错:4069 不支持资源文件";
         break;
      case 4070:
         myLastErrorStr = "运行报错:4070 重复的资源文件";
         break;
      case 4071:
         myLastErrorStr = "运行报错:4071 自定义指标没有初始化";
         break;
      case 4099:
         myLastErrorStr = "运行报错:4099 文件末尾";
         break;
      case 4100:
         myLastErrorStr = "运行报错:4100 文件错误";
         break;
      case 4101:
         myLastErrorStr = "运行报错:4101 文件名称错误";
         break;
      case 4102:
         myLastErrorStr = "运行报错:4102 打开文件过多";
         break;
      case 4103:
         myLastErrorStr = "运行报错:4103 不能打开文件";
         break;
      case 4104:
         myLastErrorStr = "运行报错:4104 不兼容的文件";
         break;
      case 4105:
         myLastErrorStr = "运行报错:4105 没有选择定单";
         break;
      case 4106:
         myLastErrorStr = "运行报错:4106 未知的商品名称";
         break;
      case 4107:
         myLastErrorStr = "运行报错:4107 价格无效";
         break;
      case 4108:
         myLastErrorStr = "运行报错:4108 无效订单号";
         break;
      case 4109:
         myLastErrorStr = "运行报错:4109 禁止交易，请尝试修改 EA 属性";
         break;
      case 4110:
         myLastErrorStr = "运行报错:4110 禁止买入类型交易，请尝试修改 EA属性";
         break;
      case 4111:
         myLastErrorStr = "运行报错:4111 禁止卖出类型交易，请尝试修改 EA属性";
         break;
      case 4200:
         myLastErrorStr = "运行报错:4200 对象已经存在";
         break;
      case 4201:
         myLastErrorStr = "运行报错:4201 未知的对象属性";
         break;
      case 4202:
         myLastErrorStr = "运行报错:4202 对象不存在";
         break;
      case 4203:
         myLastErrorStr = "运行报错:4203 未知的对象类型";
         break;
      case 4204:
         myLastErrorStr = "运行报错:4204 对象没有命名";
         break;
      case 4205:
         myLastErrorStr = "运行报错:4205 对象坐标错误";
         break;
      case 4206:
         myLastErrorStr = "运行报错:4206 没有指定副图窗口";
         break;
      case 4207:
         myLastErrorStr = "运行报错:4207 图形对象错误";
         break;
      case 4210:
         myLastErrorStr = "运行报错:4210 未知的图表属性";
         break;
      case 4211:
         myLastErrorStr = "运行报错:4211 没有发现主图";
         break;
      case 4212:
         myLastErrorStr = "运行报错:4212 没有发现副图";
         break;
      case 4213:
         myLastErrorStr = "运行报错:4210 图表中没有发现指标";
         break;
      case 4220:
         myLastErrorStr = "运行报错:4220 商品选择错误";
         break;
      case 4250:
         myLastErrorStr = "运行报错:4250 消息传递错误";
         break;
      case 4251:
         myLastErrorStr = "运行报错:4251 消息参数错误";
         break;
      case 4252:
         myLastErrorStr = "运行报错:4252 消息被禁用";
         break;
      case 4253:
         myLastErrorStr = "运行报错:4253 消息发送过于频繁";
         break;
      case 5001:
         myLastErrorStr = "运行报错:5001 文件打开过多";
         break;
      case 5002:
         myLastErrorStr = "运行报错:5002 错误的文件名";
         break;
      case 5003:
         myLastErrorStr = "运行报错:5003 文件名过长";
         break;
      case 5004:
         myLastErrorStr = "运行报错:5004 无法打开文件";
         break;
      case 5005:
         myLastErrorStr = "运行报错:5005 文本文件缓冲区分配错误";
         break;
      case 5006:
         myLastErrorStr = "运行报错:5006 文无法删除文件";
         break;
      case 5007:
         myLastErrorStr = "运行报错:5007 文件句柄无效";
         break;
      case 5008:
         myLastErrorStr = "运行报错:5008 文件句柄错误";
         break;
      case 5009:
         myLastErrorStr = "运行报错:5009 文件必须设置为 FILE_WRITE";
         break;
      case 5010:
         myLastErrorStr = "运行报错:5010 文件必须设置为 FILE_READ";
         break;
      case 5011:
         myLastErrorStr = "运行报错:5011 文件必须设置为 FILE_BIN";
         break;
      case 5012:
         myLastErrorStr = "运行报错:5012 文件必须设置为 FILE_TXT";
         break;
      case 5013:
         myLastErrorStr = "运行报错:5013 文件必须设置为 FILE_TXT 或FILE_CSV";
         break;
      case 5014:
         myLastErrorStr = "运行报错:5014 文件必须设置为 FILE_CSV";
         break;
      case 5015:
         myLastErrorStr = "运行报错:5015 读文件错误";
         break;
      case 5016:
         myLastErrorStr = "运行报错:5016 写文件错误";
         break;
      case 5017:
         myLastErrorStr = "运行报错:5017 二进制文件必须指定字符串大小";
         break;
      case 5018:
         myLastErrorStr = "运行报错:5018 文件不兼容";
         break;
      case 5019:
         myLastErrorStr = "运行报错:5019 目录名非文件名";
         break;
      case 5020:
         myLastErrorStr = "运行报错:5020 文件不存在";
         break;
      case 5021:
         myLastErrorStr = "运行报错:5021 文件不能被重复写入";
         break;
      case 5022:
         myLastErrorStr = "运行报错:5022 错误的目录名";
         break;
      case 5023:
         myLastErrorStr = "运行报错:5023 目录名不存在";
         break;
      case 5024:
         myLastErrorStr = "运行报错:5024 指定文件而不是目录";
         break;
      case 5025:
         myLastErrorStr = "运行报错:5025 不能删除目录";
         break;
      case 5026:
         myLastErrorStr = "运行报错:5026 不能清空目录";
         break;
      case 5027:
         myLastErrorStr = "运行报错:5027 改变数组大小错误";
         break;
      case 5028:
         myLastErrorStr = "运行报错:5028 改变字符串大小错误";
         break;
      case 5029:
         myLastErrorStr = "运行报错:5029 结构体包含字符串或者动态数组";
         break;
      default://如果没有找到
         myLastErrorStr = IntegerToString(GetLastError()) + " 这个错误没有找到中文解释,请查阅帮助文档并补齐" ; //
     }
     comment4(myLastErrorStr);
   if(myErrorNum > 1)//排除同价修改
     {
      Print(outstr, " ", myLastErrorStr);
      if(err9tc)
         Alert(myLastErrorStr + "\n" + outstr);
      if(err9Sound)
         PlaySound("stops");//报错声音
     }
   return(myLastErrorStr);
  }

//if(box(b06开仓确认,"标题","内容"))
//if(box(b05平仓确认,"标题","内容"))
//if(box(b06盈损确认,"标题","内容"))
bool box(bool isout, string title = "标题", string txt = "")
  {
   if(!isout)//否,不需要确认
      return(true);
   int mb_res = MessageBox(txt + "\n按[确定]执行! 否者取消", title, MB_OKCANCEL | MB_ICONQUESTION); //几个按钮//警示图标//默认按钮
   if(mb_res == IDOK)
      return(true);
   else
      return(false);
  }
//弹窗
void tc(string txt = "", string txt1 = "", string txt2 = "", string txt3 = "")
  {
   if(!err9tc)//报错不弹窗
      return;
   Alert(txt, txt1, txt2, txt3);
  }

//#define ts2 ; //常量 可以是任意类型,包括变量名
//调试
//void ts(const string txt, const string txt2 =  __FILE__, const string txt3 = "") {Print(txt + txt2 + txt3 + " ", __LINE__); }
//交易许可
void trade_allowed()
  {
   if(!TerminalInfoInteger(TERMINAL_CONNECTED))
      Print("没有连上服务器");
   if(!MQLInfoInteger(MQL_TRADE_ALLOWED))//允许为已生效的程序交易//EA需要这个
      Comment("\n\n  请按F7设置EA常用属性,勾选允许实时自动交易");
   if(!TerminalInfoInteger(TERMINAL_TRADE_ALLOWED))
      Comment("\n\n  请按上边工具栏@自动交易,或 Ctrl+E");//脚本只需要这个
   if(MQLInfoInteger(MQL_TRADE_ALLOWED) && TerminalInfoInteger(TERMINAL_TRADE_ALLOWED))
      Comment("");
  }
string com[6];
void comment()
  {
   string txt = "\n";
   if(com[0] > "")
      txt += "\n" + com[0];
   if(com[1] > "")
      txt += "\n" + com[1];
   if(com[2] > "")
      txt += "\n" + com[2];
   Comment(txt);
  }



//if(AccountInfoDouble(ACCOUNT_EQUITY) == 0)
//   Comment("\n\n  净值为0时,服务器不允许EA挂单");
//下面是旧的能否交易判断
//if(!IsConnected())
//   Print("没连接服务器!");
//if(!IsTradeAllowed())//允许交易或者订单忙
//   Print("不允许交易或者订单忙!");//订单忙可能用于连续的订单执行

//  //| 点差检查.点差是否大于1分钟图平均振幅                                                                 |
//bool spread_check()
//  {
//   double atr2 = iATR(NULL, PERIOD_M1, 60, 0); //60根K线的平均振幅
//   double SPREAD1 = SymbolInfoInteger(Symbol(), SYMBOL_SPREAD) * SymbolInfoDouble(Symbol(), SYMBOL_POINT);
//   if(SPREAD1 > atr2)
//     {
//      Print("停止运行 ", "点差", SPREAD1, "大于平均振幅", atr2);
//      return(false);
//     }
//   else
//      return(true);
//  }
//+------------------------------------------------------------------+
////|循环显示多行报错信息.
////+------------------------------------------------------------------+
//void err_c(string andendstr = "") export //目标数组
//  {
//   int dy = d(15); //初始行距
//   int zt = 7; //字体大小
//   int hj =  d(zt * 1.5); //行距
//   int i = 0;
//   int size_tmp = ArraySize(error_Array4);
//   if(andendstr == "" || andendstr == error_Array4[size_tmp - 1]) //不重复
//      return;
//   if(size_tmp == 1)
//     {
//      error_Array4[0] = andendstr;
//      egLableOut(true,  "error_1",  error_Array4[0], d(0), dy + hj, zt, clrRed);
//      return;
//     }
//   for(i = 0; i < size_tmp - 1; i++)
//      error_Array4[i] = error_Array4[i + 1]; //进行交换
//   error_Array4[size_tmp - 1] = andendstr;
//   for(i = 0; i < size_tmp ; i++)
//      egLableOut(true,  "error_" + (string)i,  error_Array4[i], d(0), dy + hj * (i + 1), zt, clrRed);
//   return;
//  }
