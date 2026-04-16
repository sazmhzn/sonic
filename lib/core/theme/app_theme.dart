import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryContainer,
        secondary: AppColors.secondary,
        secondaryContainer: AppColors.secondaryContainer,
        surface: AppColors.surface,
        error: AppColors.error,
        errorContainer: AppColors.errorContainer,
        onPrimary: AppColors.onPrimary,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        onSecondary: AppColors.onSecondary,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        onSurface: AppColors.onSurface,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        onError: AppColors.onError,
        onErrorContainer: AppColors.onErrorContainer,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
        inverseSurface: AppColors.inverseSurface,
        onInverseSurface: AppColors.inverseOnSurface,
        inversePrimary: AppColors.inversePrimary,
        surfaceTint: AppColors.surfaceTint,
      ),
      textTheme: _buildTextTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      useMaterial3: true,
    );
  }

  static TextTheme _buildTextTheme() {
    final headline = GoogleFonts.plusJakartaSansTextTheme();
    final body = GoogleFonts.interTextTheme();

    return TextTheme(
      // Display / Headline – Plus Jakarta Sans
      displayLarge: headline.displayLarge?.copyWith(color: AppColors.onSurface),
      displayMedium:
          headline.displayMedium?.copyWith(color: AppColors.onSurface),
      displaySmall:
          headline.displaySmall?.copyWith(color: AppColors.onSurface),
      headlineLarge:
          headline.headlineLarge?.copyWith(color: AppColors.onSurface),
      headlineMedium:
          headline.headlineMedium?.copyWith(color: AppColors.onSurface),
      headlineSmall:
          headline.headlineSmall?.copyWith(color: AppColors.onSurface),
      titleLarge: headline.titleLarge?.copyWith(color: AppColors.onSurface),
      titleMedium: headline.titleMedium?.copyWith(color: AppColors.onSurface),
      titleSmall: headline.titleSmall?.copyWith(color: AppColors.onSurface),

      // Body / Labels – Inter
      bodyLarge: body.bodyLarge?.copyWith(color: AppColors.onSurface),
      bodyMedium: body.bodyMedium?.copyWith(color: AppColors.onSurface),
      bodySmall: body.bodySmall?.copyWith(color: AppColors.onSurfaceVariant),
      labelLarge: body.labelLarge?.copyWith(color: AppColors.onSurface),
      labelMedium: body.labelMedium?.copyWith(color: AppColors.onSurfaceVariant),
      labelSmall: body.labelSmall?.copyWith(color: AppColors.onSurfaceVariant),
    );
  }
}
