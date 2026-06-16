import 'package:flutter/material.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../features/home/domain/helpers/home_demo_data.dart';
import 'home_chat_tile.dart';

/// A vertical list of [HomeChatTile] items representing recent conversations.
///
/// Renders tiles in order and propagates tap events via [onChatTap].
class HomeRecentsList extends StatelessWidget {
  const HomeRecentsList({
    super.key,
    required this.entries,
    required this.onChatTap,
  });

  final List<RecentChatEntry> entries;
  final ValueChanged<RecentChatEntry> onChatTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.screenHorizontalPadding,
      ),
      itemCount: entries.length,
      separatorBuilder: (_, __) =>
          const SizedBox(height: AppSizes.listTileSpacing),
      itemBuilder: (context, index) {
        final entry = entries[index];
        return HomeChatTile(
          entry: entry,
          onTap: () => onChatTap(entry),
        );
      },
    );
  }
}
