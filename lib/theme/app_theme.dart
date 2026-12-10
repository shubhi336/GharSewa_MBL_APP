import 'package:material_ui/material_ui.dart';

/// Color tokens extracted from the GharSewa Figma design system.
abstract final class AppColors {
  static const Color background = Color(0xFFFCF9F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSoft = Color(0xFFF6F3F2);
  static const Color surfaceInactive = Color(0xFFF0EDED);
  static const Color surfaceChip = Color(0xFFEAE7E7);

  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryDark = Color(0xFF0D631B);
  static const Color primarySoft = Color(0xFFD9E6DA);
  static const Color primaryTint = Color(0x1A0D631B);

  static const Color textPrimary = Color(0xFF1B1C1C);
  static const Color textSecondary = Color(0xFF556158);
  static const Color textMuted = Color(0xFF40493D);
  static const Color textHint = Color(0xFF707A6C);

  static const Color dotInactive = Color(0xFFBFCABA);
  static const Color borderSubtle = Color(0xFFE5E2E1);
  static const Color shadow = Color(0x0D000000);
}

/// Named route paths for GharSewa navigation flow.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String dashboard = '/dashboard';
}

/// Centralized rounded, user-friendly Material 3 theme for GharSewa.
abstract final class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.primaryDark,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.textPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
