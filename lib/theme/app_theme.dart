import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';



class AppTheme {
  static ThemeData appTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.blackColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blackColor,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.goldColor, size: 22),
      titleTextStyle: TextStyle(
        color: AppColors.goldColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blackColor,
      primary: AppColors.blackColor,
      secondary: AppColors.goldColor,
    ),
    useMaterial3: true,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.goldColor,
      showSelectedLabels: true,
      showUnselectedLabels: false,
      selectedItemColor: AppColors.whiteColor,
      selectedLabelStyle: TextStyle(
        fontFamily: AppConsts.fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: AppColors.whiteColor
      ),
      selectedIconTheme: IconThemeData(color: AppColors.whiteColor),
      unselectedIconTheme: IconThemeData(color: AppColors.blackColor),
    ),
  );
}
