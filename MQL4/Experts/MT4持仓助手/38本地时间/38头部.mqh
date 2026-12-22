//
//bool B38[4];//按钮数
bool b38启用 = false;
bool b38底标开关 = false; //显示本地时间下标
int i38时差 = 8;//全局变量时差
int i38偏移H = 0;//+-偏移小时数 改全局变量
bool b38自定间隔;//启用自定义间隔小时
int i38自定间隔H = 1;//自定义间隔小时
int i38zt=8;
//隐藏原时间标尺
#include "38OCE.mqh"
#include "38菜单.mqh"
#include "38函数.mqh"
//
void OnInit38()
  {
   i38时差 = (int)GlobalVariableGet("GV38time_cha"); //全局变量获取
   i38偏移H=(int)GlobalVariableGet("GV38time_cha_pianyi");
   //if(!B[38])
   //   return;
   if(b38底标开关)
      a38显示下标();
  }
//
void OnDeinit38()
  {
   if(!B[38])
      return;
   timecha(true);//设置全局变量
   ObjectsDeleteAll(0, p + "38_bottom"); //删除指定对象
  }
//
