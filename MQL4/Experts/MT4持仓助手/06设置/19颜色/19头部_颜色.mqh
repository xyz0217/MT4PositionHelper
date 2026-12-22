//纯颜色选项
#define zsc 21 //总数颜色
#define zsl 20 //线型总数
color CC[zsc] ; //色
string cctxt[zsc] = {" ", "标题", "按钮", "按下", "编辑框", "字体", "边框", "启动", "停止", "阴线", "阴烛",
                     "阳线", "阳烛"
                    }; //注释
int Carr_i;//+-面板颜色序列切换序号i
int cci; //颜色选中序号
bool b线型;//线形颜色切换
#include "19文件读写.mqh"
#include "19临时_变量颜色.mqh"
#include "19OCE_颜色.mqh"
#include "19子函数_K线颜色.mqh"
#include "19菜单_选项卡.mqh"
#include "20菜单_颜色列表.mqh"
#include "20OCE.mqh"
