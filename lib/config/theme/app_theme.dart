import 'package:flutter/material.dart';
import 'package:tribe/config/theme/custom_theme/appbar_theme.dart';
import 'package:tribe/config/theme/custom_theme/checkbox_theme.dart';
import 'package:tribe/config/theme/custom_theme/scrollbar_theme.dart';
import 'package:tribe/config/theme/custom_theme/text_theme.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/gen/fonts.gen.dart';

class AppTheme {
  AppTheme._();

  //Light theme
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
    ),
    fontFamily: FontFamily.sf,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scrollbarTheme: TScrollBarTheme.lightScrollBarTheme,
    checkboxTheme: TCheckBoxTheme.lightCheckBoxTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    textTheme: TTextTheme.lightTextTheme,
    scaffoldBackgroundColor: AppColor.black,
  );

  //Dark theme
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      brightness: Brightness.dark,
    ),
    fontFamily: FontFamily.sf,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scrollbarTheme: TScrollBarTheme.darkScrollBarTheme,
    checkboxTheme: TCheckBoxTheme.darkCheckBoxTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    textTheme: TTextTheme.lightTextTheme,
    scaffoldBackgroundColor: AppColor.white,
  );
}
