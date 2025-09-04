import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:flutter/material.dart';

class AppTheme {
  
  static ThemeData get lightTheme => AppStyle.apptheme;
  static ThemeData get darkTheme => ThemeData.dark().copyWith(primaryColor: Colors.black);
}
