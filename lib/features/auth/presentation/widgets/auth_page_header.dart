import 'package:flutter/material.dart';

import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';

/// The upper "header" section of an auth page.
///
/// Displays an [icon], [title], and optional [subtitle] centered in the
/// available space. Use in the [Expanded] region of [AuthLayout].
class AuthPageHeader extends StatelessWidget {
  const AuthPageHeader({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.iconColor,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final effectiveIconColor = iconColor ?? colors.primary;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.authHeaderPaddingH,
      ),
      child: Column(
        mainAxisAlignment: .center,

        children: [
          // Icon container with glow
          Container(
            width: AppSizes.authHeaderIconContainer,
            height: AppSizes.authHeaderIconContainer,
            margin: EdgeInsets.only(
              bottom: keyboardHeight > AppSizes.zero
                  ? AppSizes.zero
                  : AppSizes.xl2,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: effectiveIconColor.withValues(alpha: 0.12),
              boxShadow: [
                BoxShadow(
                  color: effectiveIconColor.withValues(alpha: 0.18),
                  blurRadius: AppSizes.authHeaderGlowBlur,
                  spreadRadius: AppSizes.authHeaderGlowSpread,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: AppSizes.authHeaderIconGlyph,
              color: effectiveIconColor,
            ),
          ),
          Text(
            title,
            style: context.textStyles.displayMedium,
            textAlign: TextAlign.center,
          ),
          if (subtitle != null) ...[
            Text(
              subtitle!,
              style: context.textStyles.titleSmall?.copyWith(
                color: colors.textSecondary,
                fontWeight: AppTypography.regular,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
