import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sunutask/core/constants/app_colors.dart';
import 'package:sunutask/core/constants/app_strings.dart';
import 'package:sunutask/screens/home/home_screen.dart';
import 'package:sunutask/screens/onboarding/onboarding_screen.dart';
import 'package:sunutask/services/storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override

  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _showLogo = false;
  bool _showText = false;
  //==== Cycle de vie ====
  @override
  void initState() {

    super.initState();
    _startAnimations();
    _startTimer();

  }
  @override
  void dispose() {
    // Important: Annuler le timer pour eviter les droit de
    _timer?.cancel();
    super.dispose();


  }
  void _startAnimations(){
    Future.delayed(Duration(milliseconds: 100),() {
      if(mounted){
        setState(() =>_showLogo =true);
      }
    });


    Future.delayed(Duration(milliseconds: 2000),() {
      if(mounted){
      setState(() =>_showText =true);
      }

    });

  }
  void _startTimer(){
    _timer = Timer(const Duration(seconds: 3), _navigateToNextScreen);
  }
// Navigateur pour Animations
  void _navigateToNextScreen(){
    if(!mounted) return;
    final bool onboardingComplete = StorageService.instance.isOnboardingComplete;
     // Navigation

    /*
    Navigator.pushReplacement(
       context,
      MaterialPageRoute(
       builder: (context) =>
       onboardingComplete ? const HomeScreen() : const OnboardingScreen(),
      ),
    );
    */
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
        onboardingComplete
            ? const HomeScreen()
            : const OnboardingScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              //Logo
            _buildLogo(),
            SizedBox(height: 24),
            // Nom de L'Application
            _buildAppName(),
            SizedBox(height: 48),
            // Slogan
            _buildAppSlogan(),
            // Chargement
            _buildLoadingIndicator()
          ],
        ),
      ),
    );
  }
  Widget _buildLogo(){
    return AnimatedOpacity( // Rendu fondu: lent puis accéleration progressive
      opacity: _showLogo ? 1 : 0,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeOut,
      child: AnimatedScale( // Démarrage Rapide puis deceleration
        scale: _showLogo ? 1 : 0,
        duration: Duration(milliseconds: 500),
        child: Container(
          width: 124,
          height: 124,
          decoration: BoxDecoration(
            color: AppColors.primary,
               borderRadius: BorderRadius.circular(25),
               boxShadow: [
                 BoxShadow(
                   color: AppColors.primary.withAlpha(180),
                   blurRadius: 20,
                   offset: Offset(0, 10)
                 )
               ]
               // shape: BoxShape.circle
          ),
          child: Icon(
            Icons.task_alt,
            size: 65,
            color: AppColors.white.withAlpha(200),

          ),
        ),
      ),
    );
  }
  Widget _buildAppName(){
    return AnimatedOpacity(
          opacity: _showText ? 1 : 0,
          duration: Duration(milliseconds: 500),
      child: Text(
        AppStrings.appName,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          letterSpacing: 1.2
        ),
      ),
    );
  }
  Widget _buildAppSlogan(){
    return AnimatedOpacity(
    opacity: _showText ? 1 : 0,
    duration: Duration(milliseconds: 500),
      child: Text(
        AppStrings.appSlogan,
        style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary
        ),
      ),
    );
  }
  Widget _buildLoadingIndicator(){
    return AnimatedOpacity(
      opacity: _showText ? 1 : 0,
      duration: Duration(milliseconds: 500),
      child: SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          value: 0.7,
          color: AppColors.primary,
          strokeWidth: 8.0,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),

        ),
      ),
    );
}
}