import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class AppUtils {
  //snackbar utils
  static void showSnackBar(BuildContext context,String message,
  {Color backgroundColor = Colors.black87}){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: backgroundColor,));
  }
  //currency formatting
  static String formatCurrency(double amount){
    final formatter = NumberFormat.currency(
    locale: 'en_PK', // or 'en_US' / 'ur_PK' depending on your region
    symbol: 'Rs ',
  );
    return formatter.format(amount);
  }
  //date formatting
  static String formatDate(DateTime date){
 return "${date.day}-${date.month}-${date.year}";
  }
  //validation helpers
  static bool isNotEmpty(String?value){
    return value != null && value.trim().isNotEmpty;
  }
  static bool isValidAmount(String value){
    final parsed = double.tryParse(value);
    return parsed != null && parsed > 0;
  }
  //design system constents
  
}
class AppDemsions {
  //padding
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge =24.0;
  //spacing
  static const double spaceSmall = 8.0;
  static const double spaceMedium = 16.0;
  static const double spaceLarge = 24.0;
  //Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 20.0;
  }