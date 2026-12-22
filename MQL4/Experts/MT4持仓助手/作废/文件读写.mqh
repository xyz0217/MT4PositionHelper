//--- 历史单信息
struct  struct_DD
  {
   int               状态1;          //状态 0不管理 未开仓 挂单 已开仓 已平仓
   int               状态2;         //动态价格还是静态价格
   int               方向;           //方向
   int               时间框架;       //时间框架
   int               开仓条件;       //开仓条件 序号
   int               平仓条件;       //平仓条件 序号
   int               重复次数;       //重复次数1
   int               间隔点数;       //间隔点数0
   datetime          间隔时长;       //间隔时长 0
   datetime          有效期;         //有效期
   string            注释;           //注释2
   int               止损点数;       //止损点数
   int               止盈点数;       //止盈点数
   int               ticket;         //订单号
   string            symbol;         //商品名称
   int               type;           //订单类型
   double            lots;           //建仓量
   datetime          opentime;       //建仓时间
   double            openprice;      //建仓价
   datetime          closetime;      //平仓时间
   double            closeprice;     //平仓价
   double            stoploss;       //止损价
   double            takeprofit;     //止盈价
   double            profit;         //利润
   double            commission;     //手续费
   double            swap;           //库存费
   string            comment;        //注释
   int               magicnumber;    //魔术号
  };
struct_DD DD[];
//end
