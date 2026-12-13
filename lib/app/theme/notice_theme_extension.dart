import 'package:material_ui/material_ui.dart';

/// Centralized design tokens for Notice 101 (colors, spacing, radii).
/// Access in widgets via `context.noticeTheme`.
@immutable
class NoticeThemeExtension extends ThemeExtension<NoticeThemeExtension> {
  const NoticeThemeExtension({
    required this.primary,
    required this.scaffoldBackground,
    required this.surface,
    required this.unreadTint,
    required this.readSurface,
    required this.textPrimary,
    required this.textMuted,
    required this.borderSubtle,
    required this.error,
    required this.success,
    required this.badgeBackground,
    required this.badgeText,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.cardRadius,
    required this.chipRadius,
  });

  final Color primary;
  final Color scaffoldBackground;
  final Color surface;
  final Color unreadTint;
  final Color readSurface;
  final Color textPrimary;
  final Color textMuted;
  final Color borderSubtle;
  final Color error;
  final Color success;
  final Color badgeBackground;
  final Color badgeText;
  final Color skeletonBase;
  final Color skeletonHighlight;

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double cardRadius;
  final double chipRadius;

  static const NoticeThemeExtension light = NoticeThemeExtension(
    primary: Color(0xFF0891B2),
    scaffoldBackground: Color(0xFFF6FAFC),
    surface: Color(0xFFFFFFFF),
    unreadTint: Color(0xFFE6F6FA),
    readSurface: Color(0xFFF8FBFC),
    textPrimary: Color(0xFF0F2530),
    textMuted: Color(0xFF5D7480),
    borderSubtle: Color(0xFFDCE8EE),
    error: Color(0xFFE5484D),
    success: Color(0xFF16A34A),
    badgeBackground: Color(0xFF0891B2),
    badgeText: Color(0xFFFFFFFF),
    skeletonBase: Color(0xFFE5EFF4),
    skeletonHighlight: Color(0xFFF2F8FB),
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    cardRadius: 16,
    chipRadius: 20,
  );

  static const NoticeThemeExtension dark = NoticeThemeExtension(
    primary: Color(0xFF0891B2),
    scaffoldBackground: Color(0xFF0B161C),
    surface: Color(0xFF13242D),
    unreadTint: Color(0xFF143542),
    readSurface: Color(0xFF101E26),
    textPrimary: Color(0xFFEAF4F7),
    textMuted: Color(0xFF8EA7B4),
    borderSubtle: Color(0xFF213844),
    error: Color(0xFFE5484D),
    success: Color(0xFF22C55E),
    badgeBackground: Color(0xFF0891B2),
    badgeText: Color(0xFFFFFFFF),
    skeletonBase: Color(0xFF182C36),
    skeletonHighlight: Color(0xFF223C49),
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    cardRadius: 16,
    chipRadius: 20,
  );

  @override
  NoticeThemeExtension copyWith({
    Color? primary,
    Color? scaffoldBackground,
    Color? surface,
    Color? unreadTint,
    Color? readSurface,
    Color? textPrimary,
    Color? textMuted,
    Color? borderSubtle,
    Color? error,
    Color? success,
    Color? badgeBackground,
    Color? badgeText,
    Color? skeletonBase,
    Color? skeletonHighlight,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? cardRadius,
    double? chipRadius,
  }) {
    return NoticeThemeExtension(
      primary: primary ?? this.primary,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      surface: surface ?? this.surface,
      unreadTint: unreadTint ?? this.unreadTint,
      readSurface: readSurface ?? this.readSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      error: error ?? this.error,
      success: success ?? this.success,
      badgeBackground: badgeBackground ?? this.badgeBackground,
      badgeText: badgeText ?? this.badgeText,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      cardRadius: cardRadius ?? this.cardRadius,
      chipRadius: chipRadius ?? this.chipRadius,
    );
  }

  @override
  NoticeThemeExtension lerp(
    covariant ThemeExtension<NoticeThemeExtension>? other,
    double t,
  ) {
    if (other is! NoticeThemeExtension) {
      return this;
    }
    return NoticeThemeExtension(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      scaffoldBackground:
          Color.lerp(scaffoldBackground, other.scaffoldBackground, t) ??
          scaffoldBackground,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      unreadTint: Color.lerp(unreadTint, other.unreadTint, t) ?? unreadTint,
      readSurface: Color.lerp(readSurface, other.readSurface, t) ?? readSurface,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textMuted: Color.lerp(textMuted, other.textMuted, t) ?? textMuted,
      borderSubtle:
          Color.lerp(borderSubtle, other.borderSubtle, t) ?? borderSubtle,
      error: Color.lerp(error, other.error, t) ?? error,
      success: Color.lerp(success, other.success, t) ?? success,
      badgeBackground:
          Color.lerp(badgeBackground, other.badgeBackground, t) ??
          badgeBackground,
      badgeText: Color.lerp(badgeText, other.badgeText, t) ?? badgeText,
      skeletonBase:
          Color.lerp(skeletonBase, other.skeletonBase, t) ?? skeletonBase,
      skeletonHighlight:
          Color.lerp(skeletonHighlight, other.skeletonHighlight, t) ??
          skeletonHighlight,
      xs: xs,
      sm: sm,
      md: md,
      lg: lg,
      cardRadius: cardRadius,
      chipRadius: chipRadius,
    );
  }
}

extension NoticeThemeContext on BuildContext {
  NoticeThemeExtension get noticeTheme =>
      Theme.of(this).extension<NoticeThemeExtension>() ??
      NoticeThemeExtension.light;
}
