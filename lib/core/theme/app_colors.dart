import 'package:flutter/material.dart';

abstract final class AppColors {
  // ─── Raw Palette ──────────────────────────────────────────────────────────

  // Primary colors
  // static const Color primary = Color(0xFF006FFD);
  // static const Color primaryDark = Color(0xFF005BD4);
  static const Color primary = Color(0xFF4094FF);
  static const Color primaryDark = Color(0xFF006FFD);
  static const Color primaryLight = Color(0xFFEBF3FF);

  // Logo gradient colors
  static const Color logoGradientStart = Color(0xFF4094FF);
  static const Color logoGradientEnd = Color(0xFF0040CC);

  // Backgrounds
  static const Color bgScreenLight = Color(0xFFFFFFFF);
  static const Color bgScaffoldLight = Color(0xFFF5F9FF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFE6E6E8);
  static const Color borderLight = Color(0xFFE6E6E8);

  static const Color bgScreenDark = Color(0xFF121212);
  static const Color bgScaffoldDark = Color(0xFF1A1A2E);
  static const Color surfaceDark = Color(0xFF1F1F35);
  static const Color borderDark = Color(0xFF2E2E4A);

  // Text colors
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textHintLight = Color(0xFF94A3B8);

  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFA0A0B5);
  static const Color textHintDark = Color(0xFF6E6E8A);

  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);

  // Shadows
  static const Color shadow = Color(0x1F006FFD);
  static const Color shadowButton = Color(0x33006FFD);

  // ─── Semantic Light Theme ─────────────────────────────────────────────────
  static const AppColorScheme light = AppColorScheme(
    scaffoldBackground: bgScaffoldLight,
    surface: surfaceLight,
    surfaceInput: surfaceLight, // F5F5F7 for input field background
    primary: primary,
    primaryDim: primaryDark,
    primarySubtle: primaryLight,
    primaryBorder: borderLight,
    onPrimary: bgScreenLight,
    textPrimary: textPrimaryLight,
    textSecondary: textSecondaryLight,
    textHint: textHintLight,
    textOnPrimary: bgScreenLight,
    border: borderLight,
    success: success,
    warning: warning,
    error: error,
    info: primary,
    overlay: Color(0xCCFFFFFF),
    icon: textSecondaryLight,
    iconActive: primary,
    divider: borderLight,
    bottomNavBackground: surfaceLight,
    bottomNavSelected: primary,
    bottomNavUnselected: textHintLight,
  );

  // ─── Semantic Dark Theme ──────────────────────────────────────────────────
  static const AppColorScheme dark = AppColorScheme(
    scaffoldBackground: bgScaffoldDark,
    surface: surfaceDark,
    surfaceInput: surfaceLight,
    primary: primary,
    primaryDim: primaryDark,
    primarySubtle: Color(0x1F006FFD),
    primaryBorder: borderDark,
    onPrimary: textPrimaryDark,
    textPrimary: textPrimaryDark,
    textSecondary: textSecondaryDark,
    textHint: textHintDark,
    textOnPrimary: textPrimaryDark,
    border: borderDark,
    success: success,
    warning: warning,
    error: error,
    info: primary,
    overlay: Color(0xCC000000),
    icon: textSecondaryDark,
    iconActive: primary,
    divider: borderDark,
    bottomNavBackground: surfaceDark,
    bottomNavSelected: primary,
    bottomNavUnselected: textHintDark,
  );
}

/// Immutable semantic color scheme passed around the app.
/// Access via [Theme.of(context).extension<AppColorScheme>()].
@immutable
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  const AppColorScheme({
    required this.scaffoldBackground,
    required this.surface,
    required this.surfaceInput,
    required this.primary,
    required this.primaryDim,
    required this.primarySubtle,
    required this.primaryBorder,
    required this.onPrimary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.textOnPrimary,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.overlay,
    required this.icon,
    required this.iconActive,
    required this.divider,
    required this.bottomNavBackground,
    required this.bottomNavSelected,
    required this.bottomNavUnselected,
  });

  final Color scaffoldBackground;
  final Color surface;
  final Color surfaceInput;
  final Color primary;
  final Color primaryDim;
  final Color primarySubtle;
  final Color primaryBorder;
  final Color onPrimary;
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;
  final Color textOnPrimary;
  final Color border;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;
  final Color overlay;
  final Color icon;
  final Color iconActive;
  final Color divider;
  final Color bottomNavBackground;
  final Color bottomNavSelected;
  final Color bottomNavUnselected;

  @override
  AppColorScheme copyWith({
    Color? scaffoldBackground,
    Color? surface,
    Color? surfaceInput,
    Color? primary,
    Color? primaryDim,
    Color? primarySubtle,
    Color? primaryBorder,
    Color? onPrimary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? textOnPrimary,
    Color? border,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    Color? overlay,
    Color? icon,
    Color? iconActive,
    Color? divider,
    Color? bottomNavBackground,
    Color? bottomNavSelected,
    Color? bottomNavUnselected,
  }) {
    return AppColorScheme(
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      surface: surface ?? this.surface,
      surfaceInput: surfaceInput ?? this.surfaceInput,
      primary: primary ?? this.primary,
      primaryDim: primaryDim ?? this.primaryDim,
      primarySubtle: primarySubtle ?? this.primarySubtle,
      primaryBorder: primaryBorder ?? this.primaryBorder,
      onPrimary: onPrimary ?? this.onPrimary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      textOnPrimary: textOnPrimary ?? this.textOnPrimary,
      border: border ?? this.border,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
      overlay: overlay ?? this.overlay,
      icon: icon ?? this.icon,
      iconActive: iconActive ?? this.iconActive,
      divider: divider ?? this.divider,
      bottomNavBackground: bottomNavBackground ?? this.bottomNavBackground,
      bottomNavSelected: bottomNavSelected ?? this.bottomNavSelected,
      bottomNavUnselected: bottomNavUnselected ?? this.bottomNavUnselected,
    );
  }

  @override
  AppColorScheme lerp(AppColorScheme? other, double t) {
    if (other is! AppColorScheme) return this;
    return AppColorScheme(
      scaffoldBackground: Color.lerp(
        scaffoldBackground,
        other.scaffoldBackground,
        t,
      )!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceInput: Color.lerp(surfaceInput, other.surfaceInput, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDim: Color.lerp(primaryDim, other.primaryDim, t)!,
      primarySubtle: Color.lerp(primarySubtle, other.primarySubtle, t)!,
      primaryBorder: Color.lerp(primaryBorder, other.primaryBorder, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      textOnPrimary: Color.lerp(textOnPrimary, other.textOnPrimary, t)!,
      border: Color.lerp(border, other.border, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      icon: Color.lerp(icon, other.icon, t)!,
      iconActive: Color.lerp(iconActive, other.iconActive, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      bottomNavBackground: Color.lerp(
        bottomNavBackground,
        other.bottomNavBackground,
        t,
      )!,
      bottomNavSelected: Color.lerp(
        bottomNavSelected,
        other.bottomNavSelected,
        t,
      )!,
      bottomNavUnselected: Color.lerp(
        bottomNavUnselected,
        other.bottomNavUnselected,
        t,
      )!,
    );
  }
}
