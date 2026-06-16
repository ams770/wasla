import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/models/chats.dart';

/// Animated two-tile selector for [ChatAccessType].
///
/// Purely presentational — all selection changes propagate via [onChanged].
/// No Cubit or service is accessed internally.
class CreateRoomAccessSelector extends StatelessWidget {
  const CreateRoomAccessSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ChatAccessType selected;
  final ValueChanged<ChatAccessType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _AccessTile(
          icon: Icons.link_rounded,
          label: AppStrings.homeAccessPublic,
          isSelected: selected == ChatAccessType.public,
          onTap: () => onChanged(ChatAccessType.public),
        ),
        const Gap(AppSizes.sm),
        _AccessTile(
          icon: Icons.phone_rounded,
          label: AppStrings.homeAccessPhone,
          isSelected: selected == ChatAccessType.phone,
          onTap: () => onChanged(ChatAccessType.phone),
        ),
      ],
    );
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

class _AccessTile extends StatelessWidget {
  const _AccessTile({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.internalPaddingLg,
          vertical: AppSizes.internalPaddingSm + AppSizes.xxs,
        ),
        decoration: BoxDecoration(
          color: isSelected ? colors.primarySubtle : colors.scaffoldBackground,
          borderRadius: BorderRadius.circular(AppSizes.createRoomAccessTileRadius),
          border: Border.all(
            color: isSelected ? colors.primary : colors.border,
            width: isSelected
                ? AppSizes.homeSelectedBorderWidth
                : AppSizes.dividerThickness,
          ),
        ),
        child: Row(
          children: [
            // Icon circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: AppSizes.createRoomAccessIconSize,
              height: AppSizes.createRoomAccessIconSize,
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : colors.border,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: AppSizes.iconXs,
                color: isSelected ? colors.textOnPrimary : colors.icon,
              ),
            ),
            const Gap(AppSizes.internalPaddingSm),
            // Label
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected ? colors.primary : colors.textPrimary,
                  fontWeight: isSelected
                      ? AppTypography.semiBold
                      : AppTypography.regular,
                ),
              ),
            ),
            // Radio indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: AppSizes.createRoomStepDotSize + AppSizes.xxs,
              height: AppSizes.createRoomStepDotSize + AppSizes.xxs,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? colors.primary : colors.surface,
                border: Border.all(
                  color: isSelected ? colors.primary : colors.border,
                  width: AppSizes.dividerThickness + AppSizes.xxs,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
