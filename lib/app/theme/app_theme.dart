import 'package:material_ui/material_ui.dart';

import 'notice_theme_extension.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    const ext = NoticeThemeExtension.light;
    final colorScheme = ColorScheme.light(
      primary: ext.primary,
      onPrimary: Colors.white,
      surface: ext.surface,
      onSurface: ext.textPrimary,
      error: ext.error,
      onError: Colors.white,
      outlineVariant: ext.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ext.scaffoldBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: ext.scaffoldBackground,
        foregroundColor: ext.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      dividerColor: ext.borderSubtle,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ext.textPrimary,
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: const Color(0xFF67E8F9),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ext.sm + ext.xs),
        ),
      ),
      extensions: const [ext],
    );
  }

  static ThemeData get dark {
    const ext = NoticeThemeExtension.dark;
    final colorScheme = ColorScheme.dark(
      primary: ext.primary,
      onPrimary: Colors.white,
      surface: ext.surface,
      onSurface: ext.textPrimary,
      error: ext.error,
      onError: Colors.white,
      outlineVariant: ext.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ext.scaffoldBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: ext.scaffoldBackground,
        foregroundColor: ext.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      dividerColor: ext.borderSubtle,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ext.surface,
        contentTextStyle: TextStyle(color: ext.textPrimary),
        actionTextColor: const Color(0xFF38BDF8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ext.sm + ext.xs),
        ),
      ),
      extensions: const [ext],
    );
  }
}
