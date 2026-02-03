
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sunutask/core/constants/app_colors.dart';
import 'package:sunutask/core/constants/app_strings.dart';

class OnboardingScreen extends StatelessWidget{
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(

      body: Center(
        child: Text(
          'Ecran onboarding',
          style: TextStyle(
              fontSize: 24,
              color: AppColors.textPrimary
          ),
        ),
      ),
    );

  }
}