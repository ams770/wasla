import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_strings.dart';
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

    final boxDecoration = BoxDecoration(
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
    );

    final listTileShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.homeChatTileRadius),
    );

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: colors.scaffoldBackground,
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
                      if (character != null)
                        CharacterAvatar(
                          character: character,
                          size: AppSizes.homeActiveAvatarSize,
                        )
                      else
                        CircleAvatar(
                          radius: AppSizes.homeActiveAvatarSize / 2,
                          backgroundColor: colors.primarySubtle,
                          child: Text(
                            currentUser.displayName.isNotEmpty
                                ? currentUser.displayName[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              color: colors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: AppSizes.homeActiveAvatarSize * 0.4,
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
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: AppTypography.bold,
                                    color: colors.textPrimary,
                                  ),
                            ),
                            const Gap(AppSizes.xxs),
                            Text(
                              currentUser.phoneNumber,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: colors.textSecondary,
                                  ),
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

            // ── Settings options ──────────────────────────────────────────────
            Container(
              decoration: boxDecoration,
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
                          isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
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
                  const Divider(),

                  // Language selector
                  ListTile(
                    tileColor: Colors.transparent,
                    shape: listTileShape,
                    leading: Icon(
                      Icons.translate_rounded,
                      color: colors.primary,
                    ),
                    title: Text(AppStrings.settingsLanguage),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          EasyLocalization.of(context)?.locale.languageCode == 'ar'
                              ? AppStrings.settingsLanguageAr
                              : AppStrings.settingsLanguageEn,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: colors.textSecondary),
                        ),
                        const Gap(AppSizes.xs),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 14,
                          color: colors.textHint,
                        ),
                      ],
                    ),
                    onTap: () => _showLanguagePicker(context),
                  ),
                ],
              ),
            ),
            const Gap(AppSizes.sectionVerticalSpacing),

            // ── Logout ───────────────────────────────────────────────────────
            Container(
              decoration: boxDecoration,
              child: ListTile(
                tileColor: Colors.transparent,
                shape: listTileShape,
                leading: const Icon(
                  Icons.logout_rounded,
                  color: Colors.redAccent,
                ),
                title: Text(
                  AppStrings.settingsLogout,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontWeight: AppTypography.medium,
                  ),
                ),
                onTap: () {
                  context.read<AuthCubit>().logout();
                },
              ),
            ),
            const Gap(AppSizes.xl6),

            // App Version
            Text(
              AppStrings.settingsAppVersion,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colors.textHint,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.colors.surface,
      builder: (sheetContext) {
        final colors = context.colors;
        final currentLocale = EasyLocalization.of(context)?.locale;
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(AppStrings.settingsLanguageEn),
                trailing: currentLocale?.languageCode == 'en'
                    ? Icon(Icons.check_rounded, color: colors.primary)
                    : null,
                onTap: () {
                  context.setLocale(const Locale('en', 'US'));
                  Navigator.pop(sheetContext);
                },
              ),
              const Divider(),
              ListTile(
                title: Text(AppStrings.settingsLanguageAr),
                trailing: currentLocale?.languageCode == 'ar'
                    ? Icon(Icons.check_rounded, color: colors.primary)
                    : null,
                onTap: () {
                  context.setLocale(const Locale('ar', 'SA'));
                  Navigator.pop(sheetContext);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
