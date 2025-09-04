import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:flutter/material.dart';

class CustomTextfiled extends StatelessWidget {
    final TextEditingController controller;
    final String label;
    final TextInputType keyboardType;
    final bool obsecureText;
  const CustomTextfiled({
    Key? key,
    required this.controller,
    required this.label,
    this.keyboardType = TextInputType.text,
    this.obsecureText=false}): super(key: key);
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obsecureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppStyle.labelTextStyle,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 14,horizontal: 16),
      ),
    );
  }
}