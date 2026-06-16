import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';

/// A pill-shaped, read-only search bar displayed at the top of the home page.
///
/// Tapping it propagates the event via [onTap] so the parent can open a real
/// search experience without coupling this widget to any state.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.homeSearchBarHeight,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSizes.figmaInputRadius),
          boxShadow: [
            BoxShadow(
              color: colors.border.withValues(alpha: AppSizes.opacitySearchBarShadow),
              blurRadius: AppSizes.sm,
              offset: const Offset(AppSizes.zero, AppSizes.xxs),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
        child: Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.homeSearch,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.textHint,
                    ),
              ),
            ),
            Container(
              width: AppSizes.homeSearchBarHeight - AppSizes.lg,
              height: AppSizes.homeSearchBarHeight - AppSizes.lg,
              decoration: BoxDecoration(
                color: colors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_rounded,
                color: colors.textOnPrimary,
                size: AppSizes.searchIconSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
