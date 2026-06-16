import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_text_field.dart';

/// Displays the auto-generated passcode with a copy button and an optional
/// custom passcode override field.
///
/// Purely presentational — all interactions surface via callbacks.
class CreateRoomPasswordBox extends StatelessWidget {
  const CreateRoomPasswordBox({
    super.key,
    required this.generatedPassword,
    required this.customPasswordController,
    required this.showCustomField,
    required this.onCopyPassword,
    required this.onToggleCustomField,
  });

  final String generatedPassword;
  final TextEditingController customPasswordController;
  final bool showCustomField;
  final VoidCallback onCopyPassword;
  final VoidCallback onToggleCustomField;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Generated password chip ──────────────────────────────────────────
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.internalPaddingLg,
            vertical: AppSizes.internalPaddingSm,
          ),
          decoration: BoxDecoration(
            color: colors.primarySubtle,
            borderRadius: BorderRadius.circular(AppSizes.createRoomPasswordBoxRadius),
            border: Border.all(color: colors.primary.withValues(alpha: AppSizes.opacityPasswordBorder)),
          ),
          child: Row(
            children: [
              Icon(
                Icons.lock_outline_rounded,
                size: AppSizes.iconSm,
                color: colors.primary,
              ),
              const Gap(AppSizes.sm),
              // Label + password value
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.homeGeneratedPasswordLabel,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: colors.textSecondary,
                        fontSize: AppTypography.overline,
                      ),
                    ),
                    const Gap(AppSizes.xxs),
                    Text(
                      generatedPassword,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: AppTypography.bold,
                        letterSpacing: AppTypography.trackingWide,
                      ),
                    ),
                  ],
                ),
              ),
              // Copy button
              GestureDetector(
                onTap: onCopyPassword,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.sm + AppSizes.xxs,
                    vertical: AppSizes.xs + AppSizes.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(AppSizes.createRoomCopyBtnRadius),
                  ),
                  child: Text(
                    AppStrings.homeCopyPassword,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colors.textOnPrimary,
                      fontWeight: AppTypography.semiBold,
                      fontSize: AppTypography.caption,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(AppSizes.sm),

        // ── Toggle custom field ──────────────────────────────────────────────
        GestureDetector(
          onTap: onToggleCustomField,
          child: Row(
            children: [
              Icon(
                showCustomField
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: AppSizes.iconSm,
                color: colors.primary,
              ),
              const Gap(AppSizes.xxs),
              Text(
                AppStrings.homeUseCustomPassword,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.primary,
                  fontWeight: AppTypography.medium,
                ),
              ),
            ],
          ),
        ),

        // ── Custom passcode field (animated) ─────────────────────────────────
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeInOut,
          child: showCustomField
              ? Padding(
                  padding: const EdgeInsets.only(top: AppSizes.sm),
                  child: AppTextField(
                    controller: customPasswordController,
                    hintText: AppStrings.homeCustomPasswordPlaceholder,
                    prefixIcon: Icon(
                      Icons.edit_outlined,
                      size: AppSizes.iconSm,
                      color: colors.icon,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
