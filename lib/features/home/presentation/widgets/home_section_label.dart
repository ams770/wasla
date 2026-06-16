import 'package:flutter/material.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';

/// A pill-shaped section-header chip (e.g. "Currently Active 🟢", "Recents 🔔").
///
/// Renders with a primary-tinted background to match the mockup design.
class HomeSectionLabel extends StatelessWidget {
  const HomeSectionLabel({
    super.key,
    required this.label,
    this.trailing,
  });

  final String label;

  /// Optional widget rendered after the label text (e.g. an icon or badge).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.xs + AppSizes.xxs,
      ),
      decoration: BoxDecoration(
        color: colors.primarySubtle,
        borderRadius: BorderRadius.circular(AppSizes.homeSectionLabelRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: AppSizes.xs),
            trailing!,
          ],
        ],
      ),
    );
  }
}
