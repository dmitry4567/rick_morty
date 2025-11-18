import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryPurple = Color(0xFF8924E7);
  static const Color primaryBlue = Color(0xFF6A46F9);
  static const Color accentError = Colors.red;

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.grey;
  static const Color textHint = Colors.grey;

  static const LinearGradient mainGradient = LinearGradient(
    colors: [primaryPurple, primaryBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const Color grey = Colors.grey;
  static const Color greyLight = Color(0xffC3BCD3);

  static const Color dialogBackgroundColor = Color.fromARGB(255, 35, 35, 35);
}