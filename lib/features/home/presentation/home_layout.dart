import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/services/character_lookup_service.dart';
import '../domain/helpers/home_demo_data.dart';
import 'widgets/home_chat_tile.dart';
import 'widgets/home_recents_list.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/home_section_label.dart';

/// Root scaffold for the Home (Messages) screen.
///
/// Uses a [FutureBuilder] to warm up the [CharacterLookupService] cache before
/// rendering avatar widgets. Once loaded the UI is a [CustomScrollView] that
/// matches the attached design mockup.
class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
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

// ── Private helpers ──────────────────────────────────────────────────────────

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
