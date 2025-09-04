import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppStyle {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textprimaryColor,
  );
  static const TextStyle heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textprimaryColor,
  );
  static const TextStyle heading3 = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: AppColors.primaryColor,
  );
  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    color: AppColors.textsecondaryColor,
  );
  static const TextStyle labelTextStyle = TextStyle(
    fontSize: 16,
    color: AppColors.primaryColor,
  );
  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );
  static ThemeData apptheme =ThemeData(
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primaryColor,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      centerTitle: true,
    ),
    textTheme:  TextTheme(
      bodyLarge: bodyText,
      bodyMedium: bodyText
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12))
        ),
      ),
    ),
  );

}