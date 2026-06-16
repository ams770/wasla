import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_skeleton.dart';
import '../../../shared/widgets/search_input_field.dart';
import 'cubit/chat_requests_cubit.dart';
import 'cubit/chat_requests_state.dart';
import 'cubit/home_cubit.dart';

class ChatRequestsScreen extends StatelessWidget {
  const ChatRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatRequestsCubit(),
      child: const ChatRequestsView(),
    );
  }
}

class ChatRequestsView extends StatefulWidget {
  const ChatRequestsView({super.key});

  @override
  State<ChatRequestsView> createState() => _ChatRequestsViewState();
}

class _ChatRequestsViewState extends State<ChatRequestsView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      body: BlocBuilder<ChatRequestsCubit, ChatRequestsState>(
        builder: (context, state) {
          List<ChatRequestModel> filtered = [];
          ChatRequestStatus? statusFilter;
          bool isLoading = false;
          String errorMessage = '';

          if (state is ChatRequestsLoading || state is ChatRequestsInitial) {
            isLoading = true;
          } else if (state is ChatRequestsError) {
            errorMessage = state.message;
          } else if (state is ChatRequestsLoaded) {
            statusFilter = state.statusFilter;
            filtered = state.requests.where((req) {
              final matchesQuery = req.roomName
                      .toLowerCase()
                      .contains(state.searchQuery.toLowerCase()) ||
                  req.senderName
                      .toLowerCase()
                      .contains(state.searchQuery.toLowerCase());
              final matchesFilter = state.statusFilter == null ||
                  req.status == state.statusFilter;
              return matchesQuery && matchesFilter;
            }).toList();
          }

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ── Sliver App Bar ───────────────────────────────────────────
              SliverAppBar(
                backgroundColor: colors.scaffoldBackground,
                surfaceTintColor: Colors.transparent,
                pinned: false,
                floating: true,
                snap: true,
                title: Text(AppStrings.requestsTitle),
              ),

              // ── Search field ───────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSizes.screenHorizontalPadding,
                    AppSizes.sm,
                    AppSizes.screenHorizontalPadding,
                    AppSizes.sm,
                  ),
                  child: SearchInputField(
                    controller: _searchController,
                    hintText: AppStrings.requestsSearch,
                    onChanged: (val) {
                      context.read<ChatRequestsCubit>().updateSearchQuery(val);
                    },
                  ),
                ),
              ),

              // ── Filter Chips ───────────────────────────────────────────────
              if (state is ChatRequestsLoaded)
                SliverToBoxAdapter(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.screenHorizontalPadding,
                      vertical: AppSizes.sm,
                    ),
                    child: Row(
                      children: [
                        _FilterChip(
                          label: AppStrings.requestsFilterAll,
                          selected: statusFilter == null,
                          onTap: () => context
                              .read<ChatRequestsCubit>()
                              .updateFilter(null),
                        ),
                        const Gap(AppSizes.sm),
                        _FilterChip(
                          label: AppStrings.requestsFilterPending,
                          selected:
                              statusFilter == ChatRequestStatus.pending,
                          onTap: () => context
                              .read<ChatRequestsCubit>()
                              .updateFilter(ChatRequestStatus.pending),
                        ),
                        const Gap(AppSizes.sm),
                        _FilterChip(
                          label: AppStrings.requestsFilterApproved,
                          selected:
                              statusFilter == ChatRequestStatus.approved,
                          onTap: () => context
                              .read<ChatRequestsCubit>()
                              .updateFilter(ChatRequestStatus.approved),
                        ),
                        const Gap(AppSizes.sm),
                        _FilterChip(
                          label: AppStrings.requestsFilterRejected,
                          selected:
                              statusFilter == ChatRequestStatus.rejected,
                          onTap: () => context
                              .read<ChatRequestsCubit>()
                              .updateFilter(ChatRequestStatus.rejected),
                        ),
                      ],
                    ),
                  ),
                ),

              // ── Request list / Loading Skeletons ───────────────────────────
              if (isLoading)
                const _RequestsSkeletonsList()
              else if (errorMessage.isNotEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(
                      errorMessage,
                      style: TextStyle(color: colors.error),
                    ),
                  ),
                )
              else if (filtered.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox_rounded,
                          size: AppSizes.createRoomSuccessIconSize,
                          color: colors.textSecondary.withValues(
                            alpha: AppSizes.shadowOpacityNormal,
                          ),
                        ),
                        const Gap(AppSizes.sm),
                        Text(
                          AppStrings.requestsEmptyTitle,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                color: colors.textSecondary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const Gap(AppSizes.xs),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.xl3,
                          ),
                          child: Text(
                            AppStrings.requestsEmptySubtitle,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: colors.textHint,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.screenHorizontalPadding,
                    vertical: AppSizes.screenVerticalPadding,
                  ),
                  sliver: SliverList.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) =>
                        const Gap(AppSizes.listTileSpacing),
                    itemBuilder: (context, index) {
                      final req = filtered[index];
                      return _RequestCard(request: req);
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

class _RequestsSkeletonsList extends StatelessWidget {
  const _RequestsSkeletonsList();

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.screenHorizontalPadding,
        vertical: AppSizes.screenVerticalPadding,
      ),
      sliver: SliverList.separated(
        itemCount: 3,
        separatorBuilder: (_, _) => const Gap(AppSizes.listTileSpacing),
        itemBuilder: (context, index) => const _RequestCardSkeleton(),
      ),
    );
  }
}

class _RequestCardSkeleton extends StatelessWidget {
  const _RequestCardSkeleton();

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
      padding: const EdgeInsets.all(AppSizes.internalPaddingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSkeleton(
                      width: AppSizes.skeletonWidthLg,
                      height: AppSizes.skeletonHeightTitle,
                    ),
                    SizedBox(height: AppSizes.sm),
                    Row(
                      children: [
                        AppSkeleton(
                          width: AppSizes.skeletonWidthXs,
                          height: AppSizes.skeletonHeightText,
                        ),
                        SizedBox(width: AppSizes.sm),
                        AppSkeleton(
                          width: AppSizes.skeletonWidthMd,
                          height: AppSizes.skeletonHeightText,
                        ),
                      ],
                    ),
                    SizedBox(height: AppSizes.xs),
                    Row(
                      children: [
                        AppSkeleton(
                          width: AppSizes.skeletonWidthXs,
                          height: AppSizes.skeletonHeightText,
                        ),
                        SizedBox(width: AppSizes.sm),
                        AppSkeleton(
                          width: AppSizes.skeletonWidthLg,
                          height: AppSizes.skeletonHeightText,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppSkeleton(
                width: AppSizes.skeletonWidthSm,
                height: AppSizes.skeletonHeightTitle,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppSkeleton(
                width: AppSizes.buttonMinWidthSm,
                height: AppSizes.buttonMinHeightSm,
                borderRadius: AppSizes.radiusButton,
              ),
              const SizedBox(width: AppSizes.sm),
              AppSkeleton(
                width: AppSizes.buttonMinWidthSm,
                height: AppSizes.buttonMinHeightSm,
                borderRadius: AppSizes.radiusButton,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: AppConstants.authBackButtonFadeDurationMs,
        ),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.internalPaddingLg,
          vertical: AppSizes.sm,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusChip),
          border: Border.all(
            color: selected ? colors.primary : colors.border,
            width: AppSizes.borderWidthNormal,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: colors.primary.withValues(
                      alpha: AppSizes.shadowOpacityLight,
                    ),
                    blurRadius: AppSizes.sm,
                    offset: const Offset(AppSizes.zero, AppSizes.xxs),
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected ? colors.textOnPrimary : colors.textSecondary,
                fontWeight:
                    selected ? AppTypography.bold : AppTypography.medium,
              ),
        ),
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.request});

  final ChatRequestModel request;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final homeCubit = context.read<HomeCubit>();
    final requestsCubit = context.read<ChatRequestsCubit>();

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSizes.homeChatTileRadius),
        border: Border.all(
          color: colors.border,
          width: AppSizes.dividerThickness,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.border.withValues(
              alpha: AppSizes.shadowOpacityNormal,
            ),
            blurRadius: AppSizes.sm,
            offset: const Offset(AppSizes.zero, AppSizes.xxs),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.internalPaddingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.roomName,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: AppTypography.bold,
                                  color: colors.textPrimary,
                                ),
                      ),
                      const Gap(AppSizes.xxs),
                      Row(
                        children: [
                          Icon(
                            Icons.person_rounded,
                            size: AppSizes.iconXs,
                            color: colors.textSecondary,
                          ),
                          const Gap(AppSizes.xs),
                          Text(
                            '${AppStrings.requestsSender}: ${request.senderName}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: colors.textSecondary),
                          ),
                        ],
                      ),
                      const Gap(AppSizes.xxs),
                      Row(
                        children: [
                          Icon(
                            Icons.phone_rounded,
                            size: AppSizes.iconXs,
                            color: colors.textSecondary,
                          ),
                          const Gap(AppSizes.xs),
                          Text(
                            '${AppStrings.requestsAllowedPhone}: ${request.senderPhone}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: colors.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                _StatusBadge(status: request.status),
              ],
            ),
            if (request.status == ChatRequestStatus.pending) ...[
              const Gap(AppSizes.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.error,
                      side: BorderSide(color: colors.error),
                      minimumSize: const Size(
                        AppSizes.buttonMinWidthSm,
                        AppSizes.buttonMinHeightSm,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.buttonPaddingSm,
                      ),
                    ),
                    icon: const Icon(
                      Icons.close_rounded,
                      size: AppSizes.iconSizeMini,
                    ),
                    label: Text(AppStrings.requestsReject),
                    onPressed: () => requestsCubit.rejectRequest(request.id),
                  ),
                  const Gap(AppSizes.sm),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.success,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(
                        AppSizes.buttonMinWidthSm,
                        AppSizes.buttonMinHeightSm,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.buttonPaddingSm,
                      ),
                    ),
                    icon: const Icon(
                      Icons.check_rounded,
                      size: AppSizes.iconSizeMini,
                    ),
                    label: Text(AppStrings.requestsAccept),
                    onPressed: () =>
                        requestsCubit.acceptRequest(request.id, homeCubit),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final ChatRequestStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case ChatRequestStatus.pending:
        bgColor = colors.warning.withValues(
          alpha: AppSizes.opacityMoreFaded,
        );
        textColor = colors.warning;
        label = AppStrings.requestsFilterPending;
        break;
      case ChatRequestStatus.approved:
        bgColor = colors.success.withValues(
          alpha: AppSizes.opacityMoreFaded,
        );
        textColor = colors.success;
        label = AppStrings.requestsFilterApproved;
        break;
      case ChatRequestStatus.rejected:
        bgColor = colors.error.withValues(
          alpha: AppSizes.opacityMoreFaded,
        );
        textColor = colors.error;
        label = AppStrings.requestsFilterRejected;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.badgePaddingH,
        vertical: AppSizes.badgePaddingV,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSizes.radiusChip),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: AppSizes.fontSizeBadge,
          fontWeight: AppTypography.bold,
        ),
      ),
    );
  }
}
