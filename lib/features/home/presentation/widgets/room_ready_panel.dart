import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';

/// Step 2 of the create-room flow: the "Room Ready" confirmation panel.
///
/// Shows the invite link, optional passcode/phone info, an animated status
/// indicator, and a "Start Chat" button. All interactions are surfaced via
/// callbacks — no Cubit or service is accessed here.
class RoomReadyPanel extends StatelessWidget {
  const RoomReadyPanel({
    super.key,
    required this.roomTitle,
    required this.inviteLink,
    this.password,
    this.allowedPhone,
    required this.onCopyLink,
    required this.onStartChat,
  });

  final String roomTitle;
  final String inviteLink;
  final String? password;
  final String? allowedPhone;
  final VoidCallback onCopyLink;
  final VoidCallback onStartChat;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.screenHorizontalPadding,
        AppSizes.sm,
        AppSizes.screenHorizontalPadding,
        AppSizes.xl6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Success icon ────────────────────────────────────────────────
          Center(
            child: Container(
              width: AppSizes.createRoomSuccessIconSize,
              height: AppSizes.createRoomSuccessIconSize,
              decoration: BoxDecoration(
                color: colors.primarySubtle,
                shape: BoxShape.circle,
                border: Border.all(
                  color: colors.primary.withValues(alpha: AppSizes.shadowOpacityLight),
                  width: AppSizes.homeSelectedBorderWidth,
                ),
              ),
              child: Icon(
                Icons.check_circle_outline_rounded,
                size: AppSizes.createRoomSuccessGlyphSize,
                color: colors.primary,
              ),
            ),
          ),
          const Gap(AppSizes.internalPaddingSm),

          // ── Room title ──────────────────────────────────────────────────
          Center(
            child: Text(
              AppStrings.homeRoomReadyTitle,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: colors.textPrimary,
                fontWeight: AppTypography.bold,
              ),
            ),
          ),
          const Gap(AppSizes.xs),
          Center(
            child: Text(
              roomTitle,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: colors.primary,
                fontWeight: AppTypography.semiBold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Gap(AppSizes.createRoomSectionSpacing),

          // ── Invite link ─────────────────────────────────────────────────
          Text(
            AppStrings.homeInviteLinkLabel,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.textSecondary,
              fontWeight: AppTypography.semiBold,
              letterSpacing: AppTypography.trackingOverline,
            ),
          ),
          const Gap(AppSizes.sm),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.internalPaddingLg,
              vertical: AppSizes.internalPaddingSm,
            ),
            decoration: BoxDecoration(
              color: colors.scaffoldBackground,
              borderRadius: BorderRadius.circular(AppSizes.createRoomLinkBoxRadius),
              border: Border.all(color: colors.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.link_rounded,
                  size: AppSizes.iconSm,
                  color: colors.primary,
                ),
                const Gap(AppSizes.sm),
                Expanded(
                  child: Text(
                    inviteLink,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                const Gap(AppSizes.sm),
                GestureDetector(
                  onTap: onCopyLink,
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
                      AppStrings.chatCopyLink,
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

          // ── Password row (optional) ─────────────────────────────────────
          if (password != null) ...[
            const Gap(AppSizes.internalPaddingSm),
            _InfoRow(
              icon: Icons.lock_rounded,
              label: AppStrings.chatRoomPasswordLabel,
              value: password!,
            ),
          ],

          // ── Phone row (optional) ────────────────────────────────────────
          if (allowedPhone != null) ...[
            const Gap(AppSizes.xs),
            _InfoRow(
              icon: Icons.phone_rounded,
              label: AppStrings.chatRoomAllowedPhone,
              value: allowedPhone!,
            ),
          ],

          const Gap(AppSizes.createRoomSectionSpacing),

          // ── Status indicator ────────────────────────────────────────────
          Center(child: _StatusPill()),
          const Gap(AppSizes.createRoomSectionSpacing),

          // ── Start Chat button ───────────────────────────────────────────
          AppButton(
            text: AppStrings.chatStartChat,
            onPressed: onStartChat,
            icon: Icons.arrow_forward_rounded,
            isIconTrailing: true,
          ),
        ],
      ),
    );
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

/// A single label + value row used to display passcode or phone restriction.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Icon(icon, size: AppSizes.iconSm, color: colors.icon),
        const Gap(AppSizes.sm),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.textSecondary,
          ),
        ),
        const Gap(AppSizes.xs),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.textPrimary,
              fontWeight: AppTypography.semiBold,
              letterSpacing: AppTypography.trackingWide,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// Animated "Waiting for guest" pill with a pulsing dot indicator.
class _StatusPill extends StatefulWidget {
  const _StatusPill();

  @override
  State<_StatusPill> createState() => _StatusPillState();
}

class _StatusPillState extends State<_StatusPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);

    _scale = Tween<double>(
      begin: AppConstants.heartbeatScaleBegin,
      end: AppConstants.heartbeatScaleEnd,
    ).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.internalPaddingLg,
        vertical: AppSizes.sm,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: AppSizes.opacityLight),
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        border: Border.all(color: colors.warning.withValues(alpha: AppSizes.shadowOpacityNormal)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScaleTransition(
            scale: _scale,
            child: Container(
              width: AppSizes.createRoomStatusDotSize,
              height: AppSizes.createRoomStatusDotSize,
              decoration: BoxDecoration(
                color: colors.warning,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const Gap(AppSizes.sm),
          Text(
            AppStrings.homeWaitingGuest,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.warning,
              fontWeight: AppTypography.semiBold,
            ),
          ),
        ],
      ),
    );
  }
}
