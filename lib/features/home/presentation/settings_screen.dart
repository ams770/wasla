import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../shared/services/character_lookup_service.dart';
import '../../../shared/services/local_storage_service.dart';
import '../../../shared/widgets/character_avatar.dart';
import '../../auth/presentation/cubit/auth_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final currentUser = LocalStorageService.instance.currentUser;

    // Try to resolve character matching the user's photoUrl
    final character = currentUser != null
        ? CharacterLookupService.instance.findCharacter(currentUser.photoUrl)
        : null;

    final hasCustomImage = currentUser != null &&
        currentUser.photoUrl.isNotEmpty &&
        File(currentUser.photoUrl).existsSync();

    final boxDecoration = BoxDecoration(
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
    );

    final listTileShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.homeChatTileRadius),
    );

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text(AppStrings.settingsTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.screenHorizontalPadding),
        child: Column(
          children: [
            // ── Profile card ─────────────────────────────────────────────────
            if (currentUser != null) ...[
              Container(
                decoration: boxDecoration,
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.internalPaddingLg),
                  child: Row(
                    children: [
                      if (hasCustomImage)
                        CircleAvatar(
                          radius: AppSizes.homeActiveAvatarSize / 2,
                          backgroundImage: FileImage(File(currentUser.photoUrl)),
                        )
                      else if (character != null)
                        CharacterAvatar(
                          character: character,
                          size: AppSizes.homeActiveAvatarSize,
                        )
                      else
                        CircleAvatar(
                          radius: AppSizes.homeActiveAvatarSize / AppSizes.xxs,
                          backgroundColor: colors.primarySubtle,
                          child: Text(
                            currentUser.displayName.isNotEmpty
                                ? currentUser.displayName[AppSizes.zero.toInt()]
                                      .toUpperCase()
                                : '?',
                            style: TextStyle(
                              color: colors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  AppSizes.homeActiveAvatarSize *
                                  AppSizes.activeAvatarRingBorder /
                                  AppSizes.floatNavActiveDotSize,
                            ),
                          ),
                        ),
                      const Gap(AppSizes.internalPaddingLg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentUser.displayName,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: AppTypography.bold,
                                    color: colors.textPrimary,
                                  ),
                            ),
                            const Gap(AppSizes.xxs),
                            Text(
                              currentUser.phoneNumber,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: colors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(AppSizes.sectionVerticalSpacing),
            ],

            Container(
              decoration: boxDecoration,
              child: Material(
                color: Colors.transparent,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(
                  AppSizes.homeChatTileRadius,
                ),
                child: Column(
                  children: [
                    // Theme Mode Selector
                    BlocBuilder<ThemeCubit, ThemeMode>(
                      builder: (context, mode) {
                        final isDark = mode == ThemeMode.dark;
                        return ListTile(
                          tileColor: Colors.transparent,
                          shape: listTileShape,
                          leading: Icon(
                            isDark
                                ? Icons.dark_mode_rounded
                                : Icons.light_mode_rounded,
                            color: colors.primary,
                          ),
                          title: Text(AppStrings.settingsThemeMode),
                          trailing: Switch.adaptive(
                            value: isDark,
                            activeTrackColor: colors.primary,
                            onChanged: (val) {
                              context.read<ThemeCubit>().toggleTheme(val);
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const Gap(AppSizes.sectionVerticalSpacing),

            // ── Logout ───────────────────────────────────────────────────────
            Container(
              decoration: boxDecoration,
              child: Material(
                color: Colors.transparent,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(
                  AppSizes.homeChatTileRadius,
                ),
                child: ListTile(
                  tileColor: Colors.transparent,
                  shape: listTileShape,
                  leading: Icon(Icons.logout_rounded, color: colors.error),
                  title: Text(
                    AppStrings.settingsLogout,
                    style: TextStyle(
                      color: colors.error,
                      fontWeight: AppTypography.medium,
                    ),
                  ),
                  onTap: () async {
                    await context.read<AuthCubit>().logout();
                    if (context.mounted) {
                      context.go(AppRoutes.auth);
                    }
                  },
                ),
              ),
            ),
            const Gap(AppSizes.xl6),

            // App Version
            Text(
              AppStrings.settingsAppVersion,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: colors.textHint),
            ),
          ],
        ),
      ),
    );
  }
}

