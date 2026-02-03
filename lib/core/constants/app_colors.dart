import 'dart:ui';

import 'package:flutter/material.dart';

/**
 * Polette de couleur de l'application sunutask
 */


class AppColors {
  AppColors._(); // Constructeur privé pour empecher l'instanciation
   //============= Couleurs principales ============
/**
 * le format hexadecimal se decompose ainsi
 * 0x : prefixe hexadecimal en dart
 * FF: Opacite(FF =100)
 * - 293ED code couleur RGB(Rouge-vert-Bleue)
  */
   static const Color primary = Color(0xFF27B4F5);
   static const Color primaryLight = Color(0xFF3F86A7);
   static const Color primaryDark = Color(0xFF031C25);
  static const Color white = Color(0xFFFFFFFF);
   //====== Couleurs secondaires ============
  static const Color secondary = Color(0xFF20E611);
  static const Color secondaryLight = Color(0xFF194714);
  static const Color secondaryDark = Color(0xFF050C05);
  //========== Couleurs Neutre ============
  //// Fond de l'Application
  static const Color backgroud = Color(0xFFFFFFFF);
  // Fond des cartes et surfces
  static const Color surface = Color(0xFFFFFFFF);
  // Texte principal
  static const Color textPrimary = Color(0xFF3F63A7);
// Texte secondaire
  static const Color textSecondary = Color(0xFF523FA7);
// Texte desactive
  static const Color textDisable = Color(0xFFFFFFFF);
// Bordures et separateurs
  static const Color border = Color(0xFFFFFFFF);
  //==== Les couleurs neutres ========
/// succes - vert
  static const Color success = Color(0xFF20E611);
  static const Color successLight = Color(0xFFFFFFFF);
/// erreur - rouge
  static const Color error = Color(0xFFE61118);
  static const Color errorLight = Color(0xFFFFFFFF);
  /// avertissement - orange
  static const Color warning = Color(0xFF1143E6);
  static const Color warningLight= Color(0x841143E6);

}