import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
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
      appBar: AppBar(
        backgroundColor: colors.scaffoldBackground,
        surfaceTintColor: Colors.transparent,
        title: Text(AppStrings.requestsTitle),
      ),
      body: Column(
        children: [
          // ── Search field ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.screenHorizontalPadding,
              AppSizes.sm,
              AppSizes.screenHorizontalPadding,
              AppSizes.sm,
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (val) {
                context.read<ChatRequestsCubit>().updateSearchQuery(val);
              },
              decoration: InputDecoration(
                hintText: AppStrings.requestsSearch,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, value, _) {
                    if (value.text.isEmpty) return const SizedBox.shrink();
                    return IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        context.read<ChatRequestsCubit>().updateSearchQuery('');
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          // ── Filter Chips ───────────────────────────────────────────────────
          BlocBuilder<ChatRequestsCubit, ChatRequestsState>(
            buildWhen: (prev, curr) {
              if (prev is ChatRequestsLoaded && curr is ChatRequestsLoaded) {
                return prev.statusFilter != curr.statusFilter;
              }
              return prev.runtimeType != curr.runtimeType;
            },
            builder: (context, state) {
              if (state is! ChatRequestsLoaded) return const SizedBox.shrink();

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.screenHorizontalPadding,
                  vertical: AppSizes.sm,
                ),
                child: Row(
                  children: [
                    _FilterChip(
                      label: AppStrings.requestsFilterAll,
                      selected: state.statusFilter == null,
                      onTap: () => context
                          .read<ChatRequestsCubit>()
                          .updateFilter(null),
                    ),
                    const Gap(AppSizes.sm),
                    _FilterChip(
                      label: AppStrings.requestsFilterPending,
                      selected:
                          state.statusFilter == ChatRequestStatus.pending,
                      onTap: () => context
                          .read<ChatRequestsCubit>()
                          .updateFilter(ChatRequestStatus.pending),
                    ),
                    const Gap(AppSizes.sm),
                    _FilterChip(
                      label: AppStrings.requestsFilterApproved,
                      selected:
                          state.statusFilter == ChatRequestStatus.approved,
                      onTap: () => context
                          .read<ChatRequestsCubit>()
                          .updateFilter(ChatRequestStatus.approved),
                    ),
                    const Gap(AppSizes.sm),
                    _FilterChip(
                      label: AppStrings.requestsFilterRejected,
                      selected:
                          state.statusFilter == ChatRequestStatus.rejected,
                      onTap: () => context
                          .read<ChatRequestsCubit>()
                          .updateFilter(ChatRequestStatus.rejected),
                    ),
                  ],
                ),
              );
            },
          ),

          // ── Request list ───────────────────────────────────────────────────
          Expanded(
            child: BlocBuilder<ChatRequestsCubit, ChatRequestsState>(
              builder: (context, state) {
                if (state is ChatRequestsLoading ||
                    state is ChatRequestsInitial) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ChatRequestsError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: TextStyle(color: colors.error),
                    ),
                  );
                }

                final loaded = state as ChatRequestsLoaded;
                final filtered = loaded.requests.where((req) {
                  // Text search filter (room name or sender name)
                  final matchesQuery = req.roomName
                          .toLowerCase()
                          .contains(loaded.searchQuery.toLowerCase()) ||
                      req.senderName
                          .toLowerCase()
                          .contains(loaded.searchQuery.toLowerCase());

                  // Status filter
                  final matchesFilter = loaded.statusFilter == null ||
                      req.status == loaded.statusFilter;

                  return matchesQuery && matchesFilter;
                }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox_rounded,
                          size: AppSizes.createRoomSuccessIconSize,
                          color: colors.textSecondary.withValues(alpha: 0.35),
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
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.screenHorizontalPadding,
                    vertical: AppSizes.screenVerticalPadding,
                  ),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) =>
                      const Gap(AppSizes.listTileSpacing),
                  itemBuilder: (context, index) {
                    final req = filtered[index];
                    return _RequestCard(request: req);
                  },
                );
              },
            ),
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
        duration: const Duration(milliseconds: 240),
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
            width: 1.5,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.25),
                    blurRadius: AppSizes.sm,
                    offset: const Offset(0, AppSizes.xxs),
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
            color: colors.border.withValues(alpha: 0.35),
            blurRadius: AppSizes.sm,
            offset: const Offset(0, AppSizes.xxs),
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
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                      minimumSize: const Size(100, 38),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: Text(AppStrings.requestsReject),
                    onPressed: () => requestsCubit.rejectRequest(request.id),
                  ),
                  const Gap(AppSizes.sm),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.success,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(100, 38),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    icon: const Icon(Icons.check_rounded, size: 16),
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
        bgColor = colors.warning.withValues(alpha: 0.15);
        textColor = colors.warning;
        label = AppStrings.requestsFilterPending;
        break;
      case ChatRequestStatus.approved:
        bgColor = colors.success.withValues(alpha: 0.15);
        textColor = colors.success;
        label = AppStrings.requestsFilterApproved;
        break;
      case ChatRequestStatus.rejected:
        bgColor = colors.error.withValues(alpha: 0.15);
        textColor = colors.error;
        label = AppStrings.requestsFilterRejected;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
