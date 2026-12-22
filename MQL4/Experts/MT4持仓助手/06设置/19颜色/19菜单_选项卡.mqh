//
void menu19()
  {
   int inx = 19;
   string p2 = p + "19_";
   if(!B[inx])
     {
      ObjectsDeleteAll(0, p2);
      return;
     }
//网页颜色
   color clrall[133] = {clrBlack, clrDarkGreen, clrDarkSlateGray, clrOlive, clrGreen, clrTeal, clrNavy, clrPurple, clrMaroon, clrIndigo, clrMidnightBlue, clrDarkBlue, clrDarkOliveGreen, clrSaddleBrown,
                        clrForestGreen, clrOliveDrab, clrSeaGreen, clrDarkGoldenrod, clrDarkSlateBlue, clrSienna, clrMediumBlue, clrBrown, clrDarkTurquoise, clrDimGray, clrLightSeaGreen, clrDarkViolet,
                        clrFireBrick, clrMediumVioletRed, clrMediumSeaGreen, clrChocolate, clrCrimson, clrSteelBlue, clrGoldenrod, clrMediumSpringGreen, clrLawnGreen, clrCadetBlue, clrDarkOrchid,
                        clrYellowGreen, clrLimeGreen, clrOrangeRed, clrDarkOrange, clrOrange, clrGold, clrYellow, clrChartreuse, clrLime, clrSpringGreen, clrAqua, clrDeepSkyBlue, clrBlue, clrMagenta,
                        clrRed, clrGray, clrSlateGray, clrPeru, clrBlueViolet, clrLightSlateGray, clrDeepPink, clrMediumTurquoise, clrDodgerBlue, clrTurquoise, clrRoyalBlue, clrSlateBlue, clrDarkKhaki,
                        clrIndianRed, clrMediumOrchid, clrGreenYellow, clrMediumAquamarine, clrDarkSeaGreen, clrTomato, clrRosyBrown, clrOrchid, clrMediumPurple, clrPaleVioletRed, clrCoral,
                        clrCornflowerBlue, clrDarkGray, clrSandyBrown, clrMediumSlateBlue, clrTan, clrDarkSalmon, clrBurlyWood, clrHotPink, clrSalmon, clrViolet, clrLightCoral, clrSkyBlue, clrLightSalmon,
                        clrPlum, clrKhaki, clrLightGreen, clrAquamarine, clrSilver, clrLightSkyBlue, clrLightSteelBlue, clrLightBlue, clrPaleGreen, clrThistle, clrPowderBlue, clrPaleGoldenrod, clrPaleTurquoise,
                        clrLightGray, clrWheat, clrNavajoWhite, clrMoccasin, clrLightPink, clrGainsboro, clrPeachPuff, clrPink, clrBisque, clrLightGoldenrod, clrBlanchedAlmond, clrLemonChiffon, clrBeige, clrAntiqueWhite,
                        clrPapayaWhip, clrCornsilk, clrLightYellow, clrLightCyan, clrLinen, clrLavender, clrMistyRose, clrOldLace, clrWhiteSmoke, clrSeashell, clrIvory, clrHoneydew, clrAliceBlue, clrLavenderBlush,
                        clrMintCream, clrSnow, clrWhite, clrNONE
                       };
   double x = X[inx], x1 = x, y = Y[inx], y1 = y, h = gh, h2 = gh * 0.9, w, jj = 0.3; //行距
   Rect(B[inx], p2 + "19颜色选项卡", x, y, (h2 + jj) * 11 + jj, h + (h2 + jj) * 12 + jj * 2 + h,  C'240,240,240',  C'130,135,144'); //边框
   Edit(B[inx],  p2 + "x", "r", "关闭", x, y, h, h);
   x += d(h);
   Edit(B[inx],  p2 + "vclr", " ", "样色,不可点击", x + 1, y + 1, h - 0.1, h - 0.1);
   obg(p2 + "vclr", lc[0]);
   x += d(h);
   w = 6;
   Edit(B[inx],  p2 + "clrNONE", "clrNONE", "空颜色\n依背景色", x, y, w, h);
   x += d(w);
   w = 13.35;
   Edit(B[inx], p2 + "m", "19 选择颜色", "标题可拖动", x, y, w, h);
   xm(19);
//
   x = x1;
   y += d(jj);
   string name;
   for(int i = 0; i < 132; i++)
     {
      if(fmod(i, 11) == 0)
        {
         x = x1 + d(jj);//重置横坐标
         y += d(h2 + jj);
        }
      name = (string)clrall[i];
      Rect(B[inx], p2 + name, x, y, h2, h2, clrall[i],  C'130,135,144');
      x += d(h2 + jj);
      otip(p2 + name, name);//悬浮提示
     }
   x = x1;
   y += d(h);
   w = 23.4;
   Edit(B[inx], p2 + "状态栏", (b线型) ? ltxt[lli] : cctxt[cci], "颜色选择状态栏", x, y, w, h);
   y += d(h);
  }
//
