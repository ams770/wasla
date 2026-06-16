import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/services/character_lookup_service.dart';
import '../domain/helpers/home_demo_data.dart';
import 'widgets/create_room_bottom_sheet.dart';
import 'widgets/home_chat_tile.dart';

/// Root scaffold for the Home (Messages) screen.
///
/// Uses a [FutureBuilder] to warm up the [CharacterLookupService] cache before
/// rendering avatar widgets. Once loaded the UI is a [CustomScrollView] that
/// matches the attached design mockup.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<void> _charactersFuture;

  @override
  void initState() {
    super.initState();
    _charactersFuture = CharacterLookupService.instance.loadCharacters().then(
      (_) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      floatingActionButton: _NewChatFab(
        onTap: () => _showCreateRoomSheet(context),
      ),
      body: FutureBuilder<void>(
        future: _charactersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          final recentChats = HomeDemoData.recentChats;

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ── Large title app bar ─────────────────────────────────────────
              SliverAppBar(
                backgroundColor: colors.scaffoldBackground,
                surfaceTintColor: Colors.transparent,
                pinned: false,
                floating: true,
                title: Text(AppStrings.homeMessagesTitle),
                snap: true,

                // expandedHeight: AppSizes.xl6 + AppSizes.xl2,
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(
                      right: AppSizes.screenHorizontalPadding,
                    ),
                    child: _TuneIconButton(
                      onTap: () {
                        /* future: filter sheet */
                      },
                    ),
                  ),
                ],
              ),

              // ── Recents list ───────────────────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.screenHorizontalPadding,
                  vertical: AppSizes.screenVerticalPadding,
                ),
                sliver: SliverList.separated(
                  itemCount: recentChats.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSizes.listTileSpacing),
                  itemBuilder: (context, index) {
                    final entry = recentChats[index];
                    return HomeChatTile(
                      entry: entry,
                      onTap: () {
                        /* future: open chat room */
                      },
                    );
                  },
                ),
              ),

              // ── Bottom padding (clear of nav bar) ──────────────────────────
              const SliverToBoxAdapter(child: SizedBox(height: AppSizes.xl6)),
            ],
          );
        },
      ),
    );
  }
}

// ── Private helpers ─────────────────────────────────────────────────────────────────────────────

void _showCreateRoomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const CreateRoomBottomSheet(),
  );
}

class _NewChatFab extends StatelessWidget {
  const _NewChatFab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.floatNavHeight * 0.65,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.internalPaddingLg,
        ),
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(AppSizes.radiusFull),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.35),
              blurRadius: AppSizes.floatNavShadowBlur,
              offset: const Offset(0, AppSizes.xs),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.add_rounded,
              color: colors.textOnPrimary,
              size: AppSizes.iconDefault,
            ),
            const SizedBox(width: AppSizes.xs),
            Text(
              AppStrings.homeNewChatFab,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colors.textOnPrimary,
                fontWeight: AppTypography.semiBold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TuneIconButton extends StatelessWidget {
  const _TuneIconButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppSizes.floatNavHeight * 0.55,
        height: AppSizes.floatNavHeight * 0.55,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusIconContainer),
          border: Border.all(color: colors.border),
        ),
        child: Icon(
          Icons.tune_rounded,
          color: colors.textPrimary,
          size: AppSizes.sizeTuneIcon,
        ),
      ),
    );
  }
}
