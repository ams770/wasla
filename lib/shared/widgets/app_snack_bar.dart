import 'package:flutter/material.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_theme.dart';

enum AppSnackBarType { success, error, warning, info }

abstract final class AppSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    required AppSnackBarType type,
    Duration duration = const Duration(milliseconds: 3000),
  }) {
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    final colors = context.colors;

    Color bgColor;
    switch (type) {
      case AppSnackBarType.success:
        bgColor = colors.success;
      case AppSnackBarType.error:
        bgColor = colors.error;
      case AppSnackBarType.warning:
        bgColor = colors.warning;
      case AppSnackBarType.info:
        bgColor = colors.info;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: context.textStyles.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: AppTypography.medium,
            ),
          ),
          backgroundColor: bgColor,
          behavior: SnackBarBehavior.floating,
          duration: duration,
          margin: EdgeInsets.only(
            bottom: keyboardHeight > 0
                ? keyboardHeight + AppSizes.lg
                : AppSizes.lg,
            left: AppSizes.lg,
            right: AppSizes.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.authSnackBarRadius),
          ),
        ),
      );
  }
}
