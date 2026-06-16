import 'package:flutter/material.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../features/home/domain/models/users.dart';
import '../../../../shared/models/character_model.dart';
import '../../../../shared/services/character_lookup_service.dart';
import 'home_active_user_item.dart';

/// Horizontally scrollable strip of active user avatars.
///
/// Resolves each [AppUser]'s [CharacterModel] from [CharacterLookupService]
/// synchronously (cache must be warm) and delegates rendering to
/// [HomeActiveUserItem]. Selection/tap events are propagated via [onUserTap].
class HomeActiveUsersRow extends StatelessWidget {
  const HomeActiveUsersRow({
    super.key,
    required this.users,
    required this.onUserTap,
  });

  final List<AppUser> users;
  final ValueChanged<AppUser> onUserTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.homeActiveSectionHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.screenHorizontalPadding,
        ),
        itemCount: users.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: AppSizes.xl2 - AppSizes.xs),
        itemBuilder: (context, index) {
          final user = users[index];
          final character = _resolveCharacter(user);
          if (character == null) return const SizedBox.shrink();

          return HomeActiveUserItem(
            name: user.name,
            character: character,
            onTap: () => onUserTap(user),
          );
        },
      ),
    );
  }

  CharacterModel? _resolveCharacter(AppUser user) {
    final id = user.characterId;
    if (id == null) return null;
    return CharacterLookupService.instance.findCharacterById(id);
  }
}
