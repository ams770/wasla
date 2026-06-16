import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_theme.dart';

enum AppButtonVariant { primary, secondary, white }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.isIconTrailing = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? icon;
  final bool isIconTrailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final isEnabled = onPressed != null;

    final Color contentColor = _getTextColor(colors, isEnabled);

    final textStyle = theme.textTheme.titleMedium?.copyWith(
      fontSize: AppTypography.buttonLabel,
      fontWeight: AppTypography.bold,
      color: contentColor,
    );

    final Widget content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: AppSizes.authSpinnerSize,
            height: AppSizes.authSpinnerSize,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(contentColor),
            ),
          ),
          const Gap(AppSizes.sm),
        ] else if (icon != null && !isIconTrailing) ...[
          Icon(icon, size: AppSizes.iconButton, color: contentColor),
          const Gap(AppSizes.sm),
        ],
        Text(text, style: textStyle),
        if (!isLoading && icon != null && isIconTrailing) ...[
          const Gap(AppSizes.sm),
          Icon(icon, size: AppSizes.iconButton, color: contentColor),
        ],
      ],
    );

    if (variant == AppButtonVariant.white) {
      return ElevatedButton(
        onPressed: (isLoading || !isEnabled) ? null : onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (isLoading) {
              return Colors.white.withValues(alpha: 0.7);
            }
            if (states.contains(WidgetState.disabled)) {
              return Colors.white.withValues(alpha: 0.35);
            }
            if (states.contains(WidgetState.pressed)) {
              return Colors.white.withValues(alpha: 0.9);
            }
            return Colors.white;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            return contentColor;
          }),
          overlayColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) {
              return Colors.black.withValues(alpha: 0.05);
            }
            return null;
          }),
          minimumSize: WidgetStateProperty.all(
            const Size(double.infinity, AppSizes.authButtonHeight),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: AppSizes.md),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.authButtonRadius),
            ),
          ),
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled) || isLoading) return 0;
            return 6;
          }),
          shadowColor: WidgetStateProperty.all(
            Colors.black.withValues(alpha: 0.14),
          ),
        ),
        child: content,
      );
    }

    if (variant == AppButtonVariant.primary) {
      return ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: theme.elevatedButtonTheme.style,
        child: content,
      );
    } else {
      return OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: theme.outlinedButtonTheme.style,
        child: content,
      );
    }
  }

  Color _getTextColor(AppColorScheme colors, bool isEnabled) {
    if (variant == AppButtonVariant.white) {
      return isEnabled
          ? AppColors.primaryDark
          : AppColors.primaryDark.withValues(alpha: 0.5);
    }
    if (!isEnabled) return const Color(0xFFB0B0C3);
    return variant == AppButtonVariant.primary
        ? colors.onPrimary
        : colors.primary;
  }
}
