import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/phone_number_field.dart';
import '../../domain/models/chats.dart';
import 'create_room_access_selector.dart';
import 'create_room_password_box.dart';

/// Step 1 of the create-room flow: the full form.
///
/// All state lives in the parent ([CreateRoomBottomSheet]) and flows in via
/// constructor params. All interactions are propagated upward via callbacks —
/// no Cubit or service is accessed here.
class CreateRoomForm extends StatelessWidget {
  const CreateRoomForm({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.accessType,
    required this.onAccessTypeChanged,
    required this.onPhoneChanged,
    required this.onPhoneValidityChanged,
    required this.requirePassword,
    required this.onRequirePasswordChanged,
    required this.generatedPassword,
    required this.customPasswordController,
    required this.showCustomPassword,
    required this.onCopyPassword,
    required this.onToggleCustomPassword,
    required this.onCreatePressed,
    required this.isCreating,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;

  // Access type
  final ChatAccessType accessType;
  final ValueChanged<ChatAccessType> onAccessTypeChanged;

  // Phone (full E.164 string emitted by PhoneNumberField)
  final ValueChanged<String> onPhoneChanged;
  final ValueChanged<bool> onPhoneValidityChanged;

  // Password
  final bool requirePassword;
  final ValueChanged<bool> onRequirePasswordChanged;
  final String generatedPassword;
  final TextEditingController customPasswordController;
  final bool showCustomPassword;
  final VoidCallback onCopyPassword;
  final VoidCallback onToggleCustomPassword;

  // Submit
  final VoidCallback onCreatePressed;
  final bool isCreating;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.screenHorizontalPadding,
          AppSizes.xs,
          AppSizes.screenHorizontalPadding,
          AppSizes.xl6,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Room Name ──────────────────────────────────────────────────
            _SectionLabel(text: AppStrings.homeRoomTitleLabel),
            const Gap(AppSizes.sm),
            AppTextField(
              controller: titleController,
              hintText: AppStrings.homeRoomTitlePlaceholder,
              prefixIcon: Icon(
                Icons.chat_bubble_outline_rounded,
                size: AppSizes.iconSm,
                color: colors.icon,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppStrings.homeRoomTitleError;
                }
                return null;
              },
              textInputAction: TextInputAction.next,
            ),
            const Gap(AppSizes.createRoomSectionSpacing),

            // ── Access Control ─────────────────────────────────────────────
            _SectionLabel(text: AppStrings.homeAccessTypeLabel),
            const Gap(AppSizes.sm),
            CreateRoomAccessSelector(
              selected: accessType,
              onChanged: onAccessTypeChanged,
            ),

            // ── Phone number field (conditional) ───────────────────────────
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeInOut,
              child: accessType == ChatAccessType.phone
                  ? Padding(
                      padding: const EdgeInsets.only(
                        top: AppSizes.internalPaddingSm,
                      ),
                      child: PhoneNumberField(
                        labelText: AppStrings.homeAllowedPhoneLabel,
                        onChanged: onPhoneChanged,
                        onValidityChanged: onPhoneValidityChanged,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            const Gap(AppSizes.createRoomSectionSpacing),

            // ── Password toggle ────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.internalPaddingLg,
                vertical: AppSizes.internalPaddingSm,
              ),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(
                  AppSizes.createRoomAccessTileRadius,
                ),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  Icon(
                    requirePassword
                        ? Icons.shield_rounded
                        : Icons.shield_outlined,
                    size: AppSizes.iconDefault,
                    color: requirePassword ? colors.primary : colors.icon,
                  ),
                  const Gap(AppSizes.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.homeRequirePasswordLabel,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colors.textPrimary,
                            fontWeight: AppTypography.medium,
                          ),
                        ),
                        Text(
                          AppStrings.homeRequirePasswordSubtitle,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: requirePassword,
                    onChanged: onRequirePasswordChanged,
                    activeThumbColor: colors.primary,
                  ),
                ],
              ),
            ),

            // ── Password box (conditional) ─────────────────────────────────
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeInOut,
              child: requirePassword
                  ? Padding(
                      padding: const EdgeInsets.only(
                        top: AppSizes.internalPaddingSm,
                      ),
                      child: CreateRoomPasswordBox(
                        generatedPassword: generatedPassword,
                        customPasswordController: customPasswordController,
                        showCustomField: showCustomPassword,
                        onCopyPassword: onCopyPassword,
                        onToggleCustomField: onToggleCustomPassword,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            const Gap(AppSizes.createRoomSectionSpacing),

            // ── Create button ──────────────────────────────────────────────
            AppButton(
              text: AppStrings.homeCreateBtn,
              onPressed: isCreating ? null : onCreatePressed,
              isLoading: isCreating,
              icon: Icons.arrow_forward_rounded,
              isIconTrailing: true,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: colors.textSecondary,
        fontWeight: AppTypography.semiBold,
        letterSpacing: AppTypography.trackingOverline,
      ),
    );
  }
}
