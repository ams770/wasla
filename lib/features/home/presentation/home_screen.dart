import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_skeleton.dart';
import 'cubit/home_cubit.dart';
import 'cubit/home_state.dart';
import 'widgets/create_room_bottom_sheet.dart';
import 'widgets/home_chat_tile.dart';

/// Root scaffold for the Home (Messages) screen.
///
/// Driven by [HomeCubit] and [HomeState] to manage characters pre-caching
/// and recent chat entries reactively.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeView();
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final isLoading = state is HomeInitial || state is HomeLoading;
          final isError = state is HomeError;
          final errorMessage = state is HomeError ? state.message : '';
          final recentChats = state is HomeLoaded ? state.recentChats : [];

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
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(
                      right: AppSizes.screenHorizontalPadding,
                    ),
                    child: _TuneIconButton(
                      onTap: () => _showCreateRoomSheet(context),
                    ),
                  ),
                ],
              ),

              // ── Recents list or Loading Skeletons ────────────────────────────
              if (isLoading)
                const _HomeSkeletonsList()
              else if (isError)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(errorMessage, style: TextStyle(color: colors.error)),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.screenHorizontalPadding,
                    vertical: AppSizes.screenVerticalPadding,
                  ),
                  sliver: SliverList.separated(
                    itemCount: recentChats.length,
                    separatorBuilder: (_, _) =>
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
              SliverSafeArea(
                sliver: const SliverToBoxAdapter(
                  child: SizedBox(height: AppSizes.xl4),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HomeSkeletonsList extends StatelessWidget {
  const _HomeSkeletonsList();

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.screenHorizontalPadding,
        vertical: AppSizes.screenVerticalPadding,
      ),
      sliver: SliverList.separated(
        itemCount: 5,
        separatorBuilder: (_, _) =>
            const SizedBox(height: AppSizes.listTileSpacing),
        itemBuilder: (context, index) => const _ChatTileSkeleton(),
      ),
    );
  }
}

class _ChatTileSkeleton extends StatelessWidget {
  const _ChatTileSkeleton();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSizes.homeChatTileRadius),
        border: Border.all(
          color: colors.border,
          width: AppSizes.dividerThickness,
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.internalPaddingLg,
        vertical: AppSizes.internalPaddingSm,
      ),
      child: const Row(
        children: [
          AppSkeleton(
            width: AppSizes.homeChatTileAvatarSize,
            height: AppSizes.homeChatTileAvatarSize,
            shape: BoxShape.circle,
          ),
          SizedBox(width: AppSizes.internalPaddingLg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppSkeleton(
                      width: AppSizes.skeletonWidthMd,
                      height: AppSizes.skeletonHeightTitle,
                    ),
                    AppSkeleton(
                      width: AppSizes.skeletonWidthXs,
                      height: AppSizes.skeletonHeightText,
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.xs),
                AppSkeleton(
                  width: AppSizes.skeletonWidthLg,
                  height: AppSizes.skeletonHeightText,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Private helpers ─────────────────────────────────────────────────────────────────────────────

void _showCreateRoomSheet(BuildContext context) {
  final homeCubit = context.read<HomeCubit>();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocProvider.value(
      value: homeCubit,
      child: const CreateRoomBottomSheet(),
    ),
  );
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
        width: AppSizes.floatNavHeight * AppConstants.homeFABScale,
        height: AppSizes.floatNavHeight * AppConstants.homeFABScale,
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(AppSizes.radiusIconContainer),
          border: Border.all(color: colors.border),
        ),
        child: Icon(
          Icons.add,
          color: colors.onPrimary,
          size: AppSizes.sizeTuneIcon,
        ),
      ),
    );
  }
}
