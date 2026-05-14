import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextTheme textTheme = TextTheme(
    displayLarge:  TextStyle(fontSize: 32, fontWeight: FontWeight.bold,   color: AppColors.textPrimary),
    displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold,   color: AppColors.textPrimary),
    headlineMedium:TextStyle(fontSize: 22, fontWeight: FontWeight.w600,   color: AppColors.textPrimary),
    titleLarge:    TextStyle(fontSize: 18, fontWeight: FontWeight.w600,   color: AppColors.textPrimary),
    bodyLarge:     TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.textPrimary),
    bodyMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textSecondary),
    labelLarge:    TextStyle(fontSize: 14, fontWeight: FontWeight.w600,   color: AppColors.primary),
  );
}
