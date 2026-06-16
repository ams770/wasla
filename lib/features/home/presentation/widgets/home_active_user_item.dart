import 'package:flutter/material.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/models/character_model.dart';
import '../../../../shared/widgets/character_avatar.dart';

/// A single avatar + name column item in the "Currently Active" horizontal row.
///
/// Renders the character avatar with a green online ring and the user's display
/// name below it. All interactions are propagated via [onTap].
class HomeActiveUserItem extends StatelessWidget {
  const HomeActiveUserItem({
    super.key,
    required this.name,
    required this.character,
    required this.onTap,
  });

  final String name;
  final CharacterModel character;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CharacterAvatar(
            character: character,
            size: AppSizes.homeActiveAvatarSize,
            showOnlineRing: true,
          ),
          const SizedBox(height: AppSizes.xs),
          SizedBox(
            width: AppSizes.homeActiveAvatarSize,
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w500,
                    fontSize: AppSizes.fontSizeTime + AppSizes.xxs,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
