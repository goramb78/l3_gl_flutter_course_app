
import 'package:flutter/material.dart';
import 'package:sunutask/core/constants/app_colors.dart';
  /**
   * ThemeData est la classe qui définit l'apparence globale de l'application :
   * - Couleurs
   * - Typographie
   * - Style de composants (buttonsTheme, inputDecorationTheme)
   */
  class AppTheme{

    AppTheme._();

    //====== Theme claire =======
  static ThemeData get lighTheme{
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        //Surcharges personalisees
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error
      ),
        // Couleur de fond
        scaffoldBackgroundColor: AppColors.backgroud,
       //AppBar
        appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor:AppColors.backgroud,
        foregroundColor: AppColors.textPrimary,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700
        ), //Textile

      ),
      // Les bouttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor:AppColors.textPrimary,
          foregroundColor: AppColors.backgroud,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            //RoundedRectangleBorder
          ),
          textStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700

          )
        )
      ),
      // Les champs de texte
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        hintStyle: TextStyle(color: AppColors.textDisable),
        labelStyle: TextStyle(color: AppColors.textSecondary),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16
        ),
        border: OutlineInputBorder(
         borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border)

        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary)
        ),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.error)
        ),
      )

    );

  }
// ========= THEME SOMBRE =============
    static ThemeData get darkTheme{
      return ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: Brightness.dark,
          ),
      );
    }

}