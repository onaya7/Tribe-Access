import 'package:flutter/material.dart';
import 'package:radix_colors/radix_colors.dart';

class AppColor {
  AppColor._();

  // Primary color
  static const Color primary = Color(0xFF218358);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color black100 = Color(0xFF171717);

  static const Color mGray = Color(0xFF36343B);
  static const Color grey100 = Color(0xFF333333);
  static const Color grey200 = Color(0xFF171717);
  static const Color grey300 = Color(0xFFA9ACA8);

  static const Color green100 = Color(0xFF202822);

  static const Color surface = Color(0xFF141218);
  static const Color outline = Color(0xFF938F99);

  static const Color borderColor = Color.fromRGBO(28, 28, 31, 0.76);
  static Color borderColor2 = gray10.withValues(alpha: 0.5);

  static const Color scanbgInitial = Color.fromRGBO(0, 0, 0, 0.87);
  static const Color scanbgSuccess = Color.fromRGBO(3, 64, 15, 0.72);
  static const Color scanbgError = Color.fromRGBO(56, 0, 0, 0.72);

  // White colors
  static Color white1 = RadixColors.whiteA.step1;
  static Color white2 = RadixColors.whiteA.step2;
  static Color white3 = RadixColors.whiteA.step3;
  static Color white4 = RadixColors.whiteA.step4;
  static Color white5 = RadixColors.whiteA.step5;
  static Color white6 = RadixColors.whiteA.step6;
  static Color white7 = RadixColors.whiteA.step7;
  static Color white8 = RadixColors.whiteA.step8;
  static Color white9 = RadixColors.whiteA.step9;

  static Color white10 = RadixColors.whiteA.step10;
  static Color white11 = RadixColors.whiteA.step11;
  static Color white12 = RadixColors.whiteA.step12;

  // Black colors
  static Color black1 = RadixColors.blackA.step1;
  static Color black2 = RadixColors.blackA.step2;
  static Color black3 = RadixColors.blackA.step3;
  static Color black4 = RadixColors.blackA.step4;
  static Color black5 = RadixColors.blackA.step5;
  static Color black6 = RadixColors.blackA.step6;
  static Color black7 = RadixColors.blackA.step7;
  static Color black8 = RadixColors.blackA.step8;
  static Color black9 = RadixColors.blackA.step9;
  static Color black10 = RadixColors.blackA.step10;
  static Color black11 = RadixColors.blackA.step11;
  static Color black12 = RadixColors.blackA.step12;

  // Gray colors (light)
  static Color gray1 = RadixColors.gray.step1;
  static Color gray2 = RadixColors.gray.step2;
  static Color gray3 = RadixColors.gray.step3;
  static Color gray4 = RadixColors.gray.step4;
  static Color gray5 = RadixColors.gray.step5;
  static Color gray6 = RadixColors.gray.step6;
  static Color gray7 = RadixColors.gray.step7;
  static Color gray8 = RadixColors.gray.step8;
  static Color gray9 = RadixColors.gray.step9;
  static Color gray10 = RadixColors.gray.step10;
  static Color gray11 = RadixColors.gray.step11;
  static Color gray12 = RadixColors.gray.step12;

  // Gray colors (dark)
  static Color grayDark1 = RadixColors.grayA.step1;
  static Color grayDark2 = RadixColors.grayA.step2;
  static Color grayDark3 = RadixColors.grayA.step3;
  static Color grayDark4 = RadixColors.grayA.step4;
  static Color grayDark5 = RadixColors.grayA.step5;
  static Color grayDark6 = RadixColors.grayA.step6;
  static Color grayDark7 = RadixColors.grayA.step7;
  static Color grayDark8 = RadixColors.grayA.step8;
  static Color grayDark9 = RadixColors.grayA.step9;
  static Color grayDark10 = RadixColors.grayA.step10;
  static Color grayDark11 = RadixColors.grayA.step11;
  static Color grayDark12 = RadixColors.grayA.step12;

  // Red colors
  static Color red1 = RadixColors.red.step1;
  static Color red2 = RadixColors.red.step2;
  static Color red3 = RadixColors.red.step3;
  static Color red4 = RadixColors.red.step4;
  static Color red5 = RadixColors.red.step5;
  static Color red6 = RadixColors.red.step6;
  static Color red7 = RadixColors.red.step7;
  static Color red8 = RadixColors.red.step8;
  static Color red9 = RadixColors.red.step9;
  static Color red10 = RadixColors.red.step10;
  static Color red11 = RadixColors.red.step11;
  static Color red12 = RadixColors.red.step12;

  // Red colors (dark)
  static Color redDark1 = RadixColors.redA.step1;
  static Color redDark2 = RadixColors.redA.step2;
  static Color redDark3 = RadixColors.redA.step3;
  static Color redDark4 = RadixColors.redA.step4;
  static Color redDark5 = RadixColors.redA.step5;
  static Color redDark6 = RadixColors.redA.step6;
  static Color redDark7 = RadixColors.redA.step7;
  static Color redDark8 = RadixColors.redA.step8;
  static Color redDark9 = RadixColors.redA.step9;
  static Color redDark10 = RadixColors.redA.step10;
  static Color redDark11 = RadixColors.redA.step11;
  static Color redDark12 = RadixColors.redA.step12;

  // Blue colors
  static Color blue1 = RadixColors.blue.step1;
  static Color blue2 = RadixColors.blue.step2;
  static Color blue3 = RadixColors.blue.step3;
  static Color blue4 = RadixColors.blue.step4;
  static Color blue5 = RadixColors.blue.step5;
  static Color blue6 = RadixColors.blue.step6;
  static Color blue7 = RadixColors.blue.step7;
  static Color blue8 = RadixColors.blue.step8;
  static Color blue9 = RadixColors.blue.step9;
  static Color blue10 = RadixColors.blue.step10;
  static Color blue11 = RadixColors.blue.step11;
  static Color blue12 = RadixColors.blue.step12;

  // Blue colors (dark)
  static Color blueDark1 = RadixColors.blueA.step1;
  static Color blueDark2 = RadixColors.blueA.step2;
  static Color blueDark3 = RadixColors.blueA.step3;
  static Color blueDark4 = RadixColors.blueA.step4;
  static Color blueDark5 = RadixColors.blueA.step5;
  static Color blueDark6 = RadixColors.blueA.step6;
  static Color blueDark7 = RadixColors.blueA.step7;
  static Color blueDark8 = RadixColors.blueA.step8;
  static Color blueDark9 = RadixColors.blueA.step9;
  static Color blueDark10 = RadixColors.blueA.step10;
  static Color blueDark11 = RadixColors.blueA.step11;
  static Color blueDark12 = RadixColors.blueA.step12;

  // Green colors
  static Color green1 = RadixColors.green.step1;
  static Color green2 = RadixColors.green.step2;
  static Color green3 = RadixColors.green.step3;
  static Color green4 = RadixColors.green.step4;
  static Color green5 = RadixColors.green.step5;
  static Color green6 = RadixColors.green.step6;
  static Color green7 = RadixColors.green.step7;
  static Color green8 = RadixColors.green.step8;
  static Color green9 = RadixColors.green.step9;
  static Color green10 = RadixColors.green.step10;
  static Color green11 = RadixColors.green.step11;
  static Color green12 = RadixColors.green.step12;

  // Green colors (dark)
  static Color greenDark1 = RadixColors.greenA.step1;
  static Color greenDark2 = RadixColors.greenA.step2;
  static Color greenDark3 = RadixColors.greenA.step3;
  static Color greenDark4 = RadixColors.greenA.step4;
  static Color greenDark5 = RadixColors.greenA.step5;
  static Color greenDark6 = RadixColors.greenA.step6;
  static Color greenDark7 = RadixColors.greenA.step7;
  static Color greenDark8 = RadixColors.greenA.step8;
  static Color greenDark9 = RadixColors.greenA.step9;
  static Color greenDark10 = RadixColors.greenA.step10;
  static Color greenDark11 = RadixColors.greenA.step11;
  static Color greenDark12 = RadixColors.greenA.step12;

  // Yellow colors
  static Color yellow1 = RadixColors.yellow.step1;
  static Color yellow2 = RadixColors.yellow.step2;
  static Color yellow3 = RadixColors.yellow.step3;
  static Color yellow4 = RadixColors.yellow.step4;
  static Color yellow5 = RadixColors.yellow.step5;
  static Color yellow6 = RadixColors.yellow.step6;
  static Color yellow7 = RadixColors.yellow.step7;
  static Color yellow8 = RadixColors.yellow.step8;
  static Color yellow9 = RadixColors.yellow.step9;
  static Color yellow10 = RadixColors.yellow.step10;
  static Color yellow11 = RadixColors.yellow.step11;
  static Color yellow12 = RadixColors.yellow.step12;

  // Yellow colors (dark)
  static Color yellowDark1 = RadixColors.yellowA.step1;
  static Color yellowDark2 = RadixColors.yellowA.step2;
  static Color yellowDark3 = RadixColors.yellowA.step3;
  static Color yellowDark4 = RadixColors.yellowA.step4;
  static Color yellowDark5 = RadixColors.yellowA.step5;
  static Color yellowDark6 = RadixColors.yellowA.step6;
  static Color yellowDark7 = RadixColors.yellowA.step7;
  static Color yellowDark8 = RadixColors.yellowA.step8;
  static Color yellowDark9 = RadixColors.yellowA.step9;
  static Color yellowDark10 = RadixColors.yellowA.step10;
  static Color yellowDark11 = RadixColors.yellowA.step11;
  static Color yellowDark12 = RadixColors.yellowA.step12;

  // finalStep Colors
  static const Color lightGreen = Color(0xFF28BA8D);
  static const Color orange = Color(0xFFED9F2D);
  static const Color skyBlue = Color(0xFF459CB0);
  static const Color lightPurple = Color(0xFF6A51A4);
  static const Color red = Color(0xFFD52637);
  static const Color navyBlue = Color(0xFF065796);

  static List<Color> colorOptions = [
    AppColor.lightGreen,
    AppColor.orange,
    AppColor.skyBlue,
    AppColor.lightPurple,
    AppColor.red,
    AppColor.navyBlue,
  ];
}
