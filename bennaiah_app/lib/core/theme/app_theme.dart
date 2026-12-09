import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static const _body = 'Lato';
  static const _heading = 'Playfair';

  static TextStyle _headingStyle(double size, {Color? color}) => TextStyle(
        fontFamily: _heading,
        fontSize: size,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textDark,
      );

  static ThemeData get light {
    final base = ThemeData.light().textTheme.apply(
          fontFamily: _body,
          bodyColor: AppColors.textDark,
          displayColor: AppColors.textDark,
        );

    final textTheme = base.copyWith(
      headlineLarge: _headingStyle(30),
      headlineMedium: _headingStyle(26),
      headlineSmall: _headingStyle(22),
      titleLarge: _headingStyle(20),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: _body,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.olive,
        surface: AppColors.background,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: _headingStyle(22, color: AppColors.primary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle:
              const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: AppColors.paper,
        elevation: 0,
        height: 68,
      ),
      dividerColor: AppColors.border,
    );
  }
}