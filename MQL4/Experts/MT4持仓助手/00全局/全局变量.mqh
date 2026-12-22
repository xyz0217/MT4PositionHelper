//通用全局变量
double G_lot = 0.01; //头寸全局变量
int G_zt = 15;//字体大小 停用字体大小功能 改为缩放比例
int G_zt1 = 10;//字体大小
string Gfont_cn = "微软雅黑"; //中文字体
int G_TP;//止盈点数
int G_SL;//止损点数
int G_slip=20;//滑点G_Slippage
int G_magic;//魔术号
int G_protect_int;//保本止损止盈的附加盈利点数

string G_comment = ""; //注释 15个汉字 27个字符
#define mzs 100 //主菜单数量
bool B[mzs]; //主菜单开关序列+
double X[mzs], Y[mzs];//子菜单坐标序列
//临时变量
string p = "p_"; //prefix前缀
bool b;//临时逻辑变量
int n;//整数型临时
double d;//浮点型
string  s, t; //字符型变量 o,t,m

double gh = 1.8; //高 统一高度
string usd;//存款货币
string select_tickct;//选中的订单号 字符型
bool b隐藏原标尺 = false; //隐藏原时间标尺 慎用
int bars;
#include "保存变量.mqh"
#include "集群数据.mqh"
#include "ZZ与分型\ZZ头部.mqh"
void OnInit00()
  {
   批量读取参数文件();
   读取文件参数();//加载参数文件
   读取文件39();
   读取文件45();
   if(G_zt < 4)//字体大小//参数读取之后进行参数检查
      G_zt = 8;
   if(G_zt > 30) //字体大小//参数读取之后进行参数检查
      G_zt = 30;
   int chart_w = (int)ChartGetInteger(0, CHART_WIDTH_IN_PIXELS, 0); //图表窗口宽
   int chart_h = (int)ChartGetInteger(0, CHART_HEIGHT_IN_PIXELS, 0); //图表窗口高
   for(int i = 0; i < mzs ; i++) //读取全局变量
     {
      if((X[i] <= 0 && Y[i] <= 0) || X[i] > chart_w || Y[i] > chart_h)
        {
         X[i] = chart_w / 3; //如果太靠边,居中显示
         Y[i] = chart_h / 3;
        }
     }
  }
//反初始化保存全局变量
void OnDeinit00()
  {
   保存文件参数();//保存参数文件
   批量保存参数文件();
   保存文件39();
   保存文件45();
   if(isReset) FileDelete("MT4PositionHelper\\参数.txt", 0); 
  }
//b逻辑  h=高,i'j循环常用,p前缀 n整数 d浮点
//a 临时c收盘颜色   e   g,m,o开盘,q,r,z,
//s字符,t=txt字符,x=坐标,y=坐标,w=宽;k,关键点 l字符串长度 f查找自串

//+------------------------------------------------------------------+
