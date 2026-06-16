import 'package:flutter/material.dart';
import '../../core/theme/app_sizes.dart';
import '../models/character_model.dart';

/// A pure, stateless avatar widget that renders a single [CharacterModel]
/// as a circular coloured background with the character's asset image.
///
/// Optionally shows a green "online" ring indicator when [showOnlineRing] is
/// true, or a primary-colored selection ring when [isSelected] is true.
class CharacterAvatar extends StatelessWidget {
  const CharacterAvatar({
    super.key,
    required this.character,
    this.size = AppSizes.figmaAvatarSize,
    this.showOnlineRing = false,
    this.isSelected = false,
    this.ringColor,
  });

  final CharacterModel character;
  final double size;
  final bool showOnlineRing;
  final bool isSelected;

  /// Overrides the ring color. Falls back to green when [showOnlineRing] is
  /// true, or the theme primary when [isSelected] is true.
  final Color? ringColor;

  @override
  Widget build(BuildContext context) {
    final ringBorderWidth = isSelected
        ? AppSizes.activeAvatarRingBorder * 1.5
        : AppSizes.activeAvatarRingBorder;

    final resolvedRingColor = ringColor ??
        (isSelected
            ? Theme.of(context).colorScheme.primary
            : const Color(0xFF4CAF50));

    final showRing = showOnlineRing || isSelected;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ── Avatar bubble ──────────────────────────────────────────────────
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            width: size,
            height: size,
            padding: EdgeInsets.all(AppSizes.xxs),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: showRing
                  ? Border.all(color: resolvedRingColor, width: ringBorderWidth)
                  : null,
              color: character.color,
            ),
            child: ClipOval(
              child: Image.asset(
                character.assetPath,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // ── Online dot ─────────────────────────────────────────────────────
          if (showOnlineRing && !isSelected)
            Positioned(
              bottom: AppSizes.xxs,
              right: AppSizes.xxs,
              child: Container(
                width: AppSizes.activeIndicatorDotSize * 0.65,
                height: AppSizes.activeIndicatorDotSize * 0.65,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF4CAF50),
                  border: Border.all(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    width: AppSizes.activeIndicatorBorderWidth * 0.6,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
