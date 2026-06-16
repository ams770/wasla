import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_sizes.dart';

abstract final class AppTheme {
  // ─── Shadows ──────────────────────────────────────────────────────────────

  static final List<BoxShadow> cardShadow = [
    const BoxShadow(
      color: Color(0x0A006FFD),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static final List<BoxShadow> buttonShadow = [
    const BoxShadow(
      color: Color(0x24006FFD),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  // ─── Public ───────────────────────────────────────────────────────────────

  static ThemeData dark() => _build(isDark: true);
  static ThemeData light() => _build(isDark: false);

  // ─── Builder ──────────────────────────────────────────────────────────────

  static ThemeData _build({required bool isDark}) {
    final c = isDark ? AppColors.dark : AppColors.light;

    final baseColorScheme = ColorScheme.fromSeed(
      seedColor: c.primary,
      brightness: isDark ? Brightness.dark : Brightness.light,
    );

    final colorScheme = baseColorScheme.copyWith(
      primary: c.primary,
      onPrimary: c.onPrimary,
      secondary: c.primaryDim,
      onSecondary: c.onPrimary,
      surface: c.surface,
      onSurface: c.textPrimary,
      error: c.error,
      onError: Colors.white,
    );

    final textTheme = _buildTextTheme(c, isDark);

    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: c.scaffoldBackground,
      extensions: [c],

      // ── Typography ──────────────────────────────────────────────────────
      textTheme: textTheme,
      fontFamily: GoogleFonts.inter().fontFamily,

      // ── AppBar ──────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: c.textPrimary,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        // centerTitle: false,
        toolbarHeight: AppSizes.appBarHeight,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.inter(
          fontSize: AppTypography.title,
          fontWeight: AppTypography.semiBold,
          color: c.textPrimary,
          height: AppTypography.lineHeight,
        ),
        iconTheme: IconThemeData(
          color: c.textPrimary,
          size: AppSizes.iconAppBar,
        ),
        actionsIconTheme: IconThemeData(
          color: c.textPrimary,
          size: AppSizes.iconAppBar,
        ),
        shape: Border(
          bottom: BorderSide(
            color: c.divider,
            width: AppSizes.dividerThickness,
          ),
        ),
      ),

      // ── Elevated Button (filled / primary CTA) ───────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFE0E0E0);
            if (states.contains(WidgetState.pressed)) return c.primaryDim;
            return c.primary;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFB0B0C3);
            return c.onPrimary;
          }),
          minimumSize: WidgetStateProperty.all(
            const Size(double.infinity, AppSizes.buttonHeight),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusButton),
            ),
          ),
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return 0;
            return 4;
          }),
          shadowColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return Colors.transparent;
            return const Color(0x33006FFD);
          }),
          textStyle: WidgetStateProperty.all(
            GoogleFonts.inter(
              fontSize: 15,
              fontWeight: AppTypography.semiBold,
              height: AppTypography.lineHeight,
            ),
          ),
        ),
      ),

      // ── Outlined Button (secondary CTA) ──────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(Colors.transparent),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFB0B0C3);
            return c.primary;
          }),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const BorderSide(
                color: Color(0xFFE0E0E0),
                width: AppSizes.buttonBorderWidth,
              );
            }
            return BorderSide(
              color: c.primary,
              width: AppSizes.buttonBorderWidth,
            );
          }),
          minimumSize: WidgetStateProperty.all(
            const Size(double.infinity, AppSizes.buttonHeight),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusButton),
            ),
          ),
          textStyle: WidgetStateProperty.all(
            GoogleFonts.inter(
              fontSize: 15,
              fontWeight: AppTypography.semiBold,
              height: AppTypography.lineHeight,
            ),
          ),
        ),
      ),

      // ── Text Button ──────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFB0B0C3);
            return c.primary;
          }),
          textStyle: WidgetStateProperty.all(
            GoogleFonts.inter(
              fontSize: AppTypography.body,
              fontWeight: AppTypography.medium,
              height: AppTypography.lineHeight,
            ),
          ),
        ),
      ),

      // ── Input / TextField ────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceInput,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
        hintStyle: GoogleFonts.inter(
          fontSize: AppTypography.body,
          fontWeight: AppTypography.regular,
          color: c.textHint,
        ),
        labelStyle: GoogleFonts.inter(
          fontSize: AppTypography.caption,
          fontWeight: AppTypography.medium,
          color: c.textSecondary,
        ),
        floatingLabelStyle: GoogleFonts.inter(
          fontSize: AppTypography.caption,
          fontWeight: AppTypography.medium,
          color: c.primary,
        ),
        prefixIconColor: c.textSecondary,
        suffixIconColor: c.textSecondary,
        // default border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: c.divider,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        // focused border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: c.primary,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        // error border
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: c.error,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: c.error,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: c.divider.withOpacity(0.4),
            width: AppSizes.inputBorderWidth,
          ),
        ),
        errorStyle: GoogleFonts.inter(
          fontSize: AppTypography.caption,
          fontWeight: AppTypography.regular,
          color: c.error,
        ),
      ),

      // ── Card ─────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: AppColors.cardColor,
        shadowColor: AppColors.shadow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          side: BorderSide(color: AppColors.borderLight),
        ),
      ),

      // ── Bottom Sheet ─────────────────────────────────────────────────────
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        modalBackgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSizes.radiusBottomSheet),
          ),
        ),
      ),

      // ── Bottom Navigation Bar ─────────────────────────────────────────────
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: c.bottomNavBackground,
        selectedItemColor: c.bottomNavSelected,
        unselectedItemColor: c.bottomNavUnselected,
        elevation: 8,
        selectedIconTheme: IconThemeData(
          color: c.bottomNavSelected,
          size: AppSizes.iconDefault,
        ),
        unselectedIconTheme: IconThemeData(
          color: c.bottomNavUnselected,
          size: AppSizes.iconDefault,
        ),
        selectedLabelStyle: GoogleFonts.inter(
          fontSize: AppTypography.overline,
          fontWeight: AppTypography.medium,
          color: c.bottomNavSelected,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: AppTypography.overline,
          fontWeight: AppTypography.medium,
          color: c.bottomNavUnselected,
        ),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),

      // ── Divider ───────────────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: c.divider,
        thickness: AppSizes.dividerThickness,
        space: 1,
      ),

      // ── Icon ──────────────────────────────────────────────────────────────
      iconTheme: IconThemeData(color: c.icon, size: AppSizes.iconDefault),

      // ── Chip ─────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFF5F5F7),
        disabledColor: const Color(0xFFF5F5F7),
        selectedColor: const Color(0xFFEEF0FF),
        secondarySelectedColor: const Color(0xFFEEF0FF),
        labelStyle: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: AppTypography.medium,
          color: c.textSecondary,
        ),
        secondaryLabelStyle: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: AppTypography.medium,
          color: c.primary,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusChip),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),

      // ── List Tile ────────────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        tileColor: AppColors.cardColor,
        iconColor: c.primary,
        textColor: c.textPrimary,
        // minTileHeight: 100,
        contentPadding: const EdgeInsets.all(AppSizes.listTileSpacing),
        titleTextStyle: GoogleFonts.inter(
          fontSize: AppTypography.body,
          fontWeight: AppTypography.medium,
          color: c.textPrimary,
        ),
        subtitleTextStyle: GoogleFonts.inter(
          fontSize: AppTypography.caption,
          fontWeight: AppTypography.regular,
          color: c.textSecondary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          side: BorderSide(color: AppColors.borderLight),
        ),
      ),

      // ── IconButton ───────────────────────────────────────────────────────
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFE0E0E0);
            return c.primarySubtle;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFB0B0C3);
            return c.primary;
          }),
          iconColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled))
              return const Color(0xFFB0B0C3);
            return c.primary;
          }),
          iconSize: WidgetStateProperty.all(AppSizes.iconListTile),
          minimumSize: WidgetStateProperty.all(const Size(40, 40)),
          fixedSize: WidgetStateProperty.all(const Size(40, 40)),
          padding: WidgetStateProperty.all(EdgeInsets.zero),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
    );
  }

  // ─── Text Theme ───────────────────────────────────────────────────────────

  static TextTheme _buildTextTheme(AppColorScheme c, bool isDark) {
    TextStyle base(
      double size,
      FontWeight weight,
      Color color, {
      double letterSpacing = AppTypography.trackingNormal,
    }) => GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: AppTypography.lineHeight,
    );

    return TextTheme(
      // Display / Hero
      displayLarge: base(
        AppTypography.displayXl,
        AppTypography.bold,
        c.textPrimary,
      ),
      displayMedium: base(
        AppTypography.display,
        AppTypography.bold,
        c.textPrimary,
      ),
      displaySmall: base(
        AppTypography.display,
        AppTypography.bold,
        c.textPrimary,
      ),

      // Headline
      headlineLarge: base(
        AppTypography.headline,
        AppTypography.semiBold,
        c.textPrimary,
      ),
      headlineMedium: base(
        AppTypography.headline,
        AppTypography.semiBold,
        c.textPrimary,
      ),
      headlineSmall: base(
        AppTypography.headline,
        AppTypography.semiBold,
        c.textPrimary,
      ),

      // Title
      titleLarge: base(
        AppTypography.title,
        AppTypography.semiBold,
        c.textPrimary,
      ),
      titleMedium: base(
        AppTypography.title,
        AppTypography.semiBold,
        c.textPrimary,
      ),
      titleSmall: base(
        AppTypography.subtitle,
        AppTypography.medium,
        c.textPrimary,
      ),

      // Body
      bodyLarge: base(AppTypography.body, AppTypography.regular, c.textPrimary),
      bodyMedium: base(
        AppTypography.body,
        AppTypography.regular,
        c.textPrimary,
      ),
      bodySmall: base(
        AppTypography.caption,
        AppTypography.regular,
        c.textSecondary,
      ),

      // Label / Caption
      labelLarge: base(
        AppTypography.caption,
        AppTypography.regular,
        c.textSecondary,
      ),
      labelMedium: base(
        AppTypography.caption,
        AppTypography.regular,
        c.textSecondary,
      ),
      labelSmall: base(
        AppTypography.overline,
        AppTypography.medium,
        c.textSecondary,
        letterSpacing: AppTypography.trackingOverline,
      ),
    );
  }
}

extension AppThemeExtension on BuildContext {
  AppColorScheme get colors => Theme.of(this).extension<AppColorScheme>()!;

  TextTheme get textStyles => Theme.of(this).textTheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
