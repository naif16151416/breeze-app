import 'package:flutter/material.dart';

class AppColors {
  static const purple = Color(0xFF72338E);
  static const purpleMid = Color(0xFF8B3DAA);
  static const purpleLight = Color(0xFFAA6AC4);
  static const purpleBg = Color(0xFFF5EDF9);
  static const purpleBg2 = Color(0xFFEEE0F5);
  static const orange = Color(0xFFFFA300);
  static const orangeDark = Color(0xFFE69200);
  static const textDark = Color(0xFF1A1A2E);
  static const muted = Color(0xFF888888);
  static const border = Color(0xFFF0EDF8);
  static const green = Color(0xFF22C55E);
  static const red = Color(0xFFC62828);
  static const redBg = Color(0xFFFDECEA);
  static const greenBg = Color(0xFFE8F5E9);
}

class AppTextStyles {
  static const String fontFamily = 'Cairo';

  static TextStyle heading(double size, {Color color = AppColors.textDark, FontWeight weight = FontWeight.w800}) =>
      TextStyle(fontFamily: fontFamily, fontSize: size, fontWeight: weight, color: color);

  static TextStyle body(double size, {Color color = AppColors.textDark, FontWeight weight = FontWeight.w400}) =>
      TextStyle(fontFamily: fontFamily, fontSize: size, fontWeight: weight, color: color);
}

ThemeData appTheme() {
  return ThemeData(
    fontFamily: AppTextStyles.fontFamily,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purple),
    scaffoldBackgroundColor: const Color(0xFFF9F6FC),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.purple,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: AppTextStyles.fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: Colors.white,
      ),
    ),
  );
}
