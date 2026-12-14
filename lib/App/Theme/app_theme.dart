import 'package:chat_app/App/Theme/app_colors.dart';
import 'package:chat_app/App/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundColor,
    colorScheme: ColorScheme.fromSeed(
        seedColor:AppColors.primaryColor,
      error: AppColors.errorColor,
      surface: AppColors.surfaceColor,
      primary: AppColors.primaryColor,
      secondary: AppColors.secondaryColor
    ),

    ///App Bar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surfaceColor,
      elevation: 0,
      foregroundColor: AppColors.textPrimary,
      titleTextStyle: AppTextStyles.title,
    ),

    ///Text Theme
    textTheme: TextTheme(
      headlineMedium: AppTextStyles.heading,
      titleMedium: AppTextStyles.title,
      bodyMedium:AppTextStyles.body,
      bodySmall: AppTextStyles.caption,
    ),

    ///Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceColor,
      contentPadding: .symmetric(horizontal: 16 , vertical: 14),

      border: OutlineInputBorder(
        borderRadius: .circular(12),
        borderSide: BorderSide(color: AppColors.borderColor)
      ),

      enabledBorder: OutlineInputBorder(
      borderRadius: .circular(12),
      borderSide: BorderSide(color: AppColors.borderColor)
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(12),
        borderSide: BorderSide(color: AppColors.primaryColor , width: 1.5)
      ),
    ),

    ///Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.surfaceColor,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.textSecondary
    ),

    ///Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: .circular(12)),
        textStyle: AppTextStyles.button,
        minimumSize: .fromHeight(52)
      )
    )

  );
}