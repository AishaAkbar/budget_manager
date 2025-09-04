import 'dart:async';
import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_strings.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration
    (seconds: 3), (){
      Navigator.pushReplacementNamed(context, '/dashboard');
    });

  }
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_balance_wallet,
            size: 80,),
            Text(AppStrings.appTitle,
            style: AppStyle.heading1),

          ],
        ),
      ),
    );

  }
}