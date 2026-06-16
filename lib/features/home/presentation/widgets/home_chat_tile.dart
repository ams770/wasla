import 'package:flutter/material.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../features/home/domain/helpers/home_demo_data.dart';
import '../../../../features/home/domain/models/users.dart';
import '../../../../shared/models/character_model.dart';
import '../../../../shared/services/character_lookup_service.dart';
import '../../../../shared/widgets/character_avatar.dart';

/// A single row in the Recents chat list.
///
/// Shows the peer's avatar, name, time-ago stamp, last message preview, and an
/// unread count badge. Renders with a primary-colored border when
/// [entry.isHighlighted] is true. All taps are propagated via [onTap].
class HomeChatTile extends StatelessWidget {
  const HomeChatTile({super.key, required this.entry, required this.onTap});

  final RecentChatEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final character = _resolveCharacter(entry.peer);
    final timeLabel = _formatTime(entry.lastMessage.createdAt);
    final hasUnread = entry.unreadCount > 0;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSizes.homeChatTileRadius),
          border: Border.all(
            color: colors.border,
            width: AppSizes.dividerThickness,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.border.withValues(alpha: AppSizes.shadowOpacityNormal),
              blurRadius: AppSizes.sm,
              offset: const Offset(AppSizes.zero, AppSizes.xxs),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.internalPaddingLg,
          vertical: AppSizes.internalPaddingSm,
        ),
        child: Row(
          children: [
            // ── Avatar ───────────────────────────────────────────────────────
            if (character != null)
              CharacterAvatar(
                character: character,
                size: AppSizes.homeChatTileAvatarSize,
              )
            else
              _FallbackAvatar(
                name: entry.peer.name,
                size: AppSizes.homeChatTileAvatarSize,
              ),

            const SizedBox(width: AppSizes.internalPaddingLg),

            // ── Name + preview ───────────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.roomName,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                color: colors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        timeLabel,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: hasUnread
                              ? colors.primary
                              : colors.textSecondary,
                          fontWeight: hasUnread
                              ? FontWeight.w600
                              : FontWeight.normal,
                          fontSize: AppSizes.fontSizeTime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.xxs + AppSizes.xxs),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.lastMessage.text,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: hasUnread
                                    ? colors.textPrimary
                                    : colors.textSecondary,
                                fontWeight: hasUnread
                                    ? FontWeight.w500
                                    : FontWeight.normal,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (hasUnread) _UnreadBadge(count: entry.unreadCount),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  CharacterModel? _resolveCharacter(AppUser user) {
    final id = user.characterId;
    if (id == null) return null;
    return CharacterLookupService.instance.findCharacterById(id);
  }

  String _formatTime(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min';
    if (diff.inHours < 24) return '${diff.inHours} hr';
    return 'Today';
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: AppSizes.homeUnreadBadgeSize,
      height: AppSizes.homeUnreadBadgeSize,
      decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        count > 9 ? '9+' : '$count',
        style: TextStyle(
          color: colors.textOnPrimary,
          fontSize: AppSizes.homeUnreadBadgeFontSize,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _FallbackAvatar extends StatelessWidget {
  const _FallbackAvatar({required this.name, required this.size});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.primarySubtle,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        name.isNotEmpty ? name[AppSizes.zero.toInt()].toUpperCase() : '?',
        style: TextStyle(
          color: colors.primary,
          fontWeight: FontWeight.bold,
          fontSize: size * AppSizes.opacityFaded,
        ),
      ),
    );
  }
}
