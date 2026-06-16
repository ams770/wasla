import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import 'chat_requests_screen.dart';
import 'cubit/home_cubit.dart';
import 'home_screen.dart';
import 'settings_screen.dart';

class AppLayout extends StatefulWidget {
  const AppLayout({super.key});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ChatRequestsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= AppConstants.desktopBreakpoint;

    return BlocProvider(
      create: (_) => HomeCubit(),
      child: Scaffold(
        backgroundColor: colors.scaffoldBackground,
        body: isDesktop
            ? _DesktopSplitLayout(
                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                child: IndexedStack(
                  index: _currentIndex,
                  children: _pages,
                ),
              )
            : Stack(
                children: [
                  IndexedStack(
                    index: _currentIndex,
                    children: _pages,
                  ),
                  Positioned(
                    left: AppSizes.floatNavPaddingH,
                    right: AppSizes.floatNavPaddingH,
                    bottom: AppSizes.floatNavPaddingB,
                    child: _FloatingNavBar(
                      currentIndex: _currentIndex,
                      onTap: (index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _DesktopSplitLayout extends StatelessWidget {
  const _DesktopSplitLayout({
    required this.currentIndex,
    required this.onTap,
    required this.child,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        // ── Left Sidebar ─────────────────────────────────────────────────────
        _DesktopSidebar(
          currentIndex: currentIndex,
          onTap: onTap,
        ),

        // ── Vertical Divider ─────────────────────────────────────────────────
        Container(
          width: AppSizes.dividerThickness,
          color: colors.border,
        ),

        // ── Master List Pane ─────────────────────────────────────────────────
        SizedBox(
          width: AppSizes.desktopMasterWidth,
          child: child,
        ),

        // ── Vertical Divider ─────────────────────────────────────────────────
        Container(
          width: AppSizes.dividerThickness,
          color: colors.border,
        ),

        // ── Right Detail Pane ────────────────────────────────────────────────
        const Expanded(
          child: _DesktopDetailPlaceholder(),
        ),
      ],
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: AppSizes.desktopSidebarWidth,
      color: colors.surface,
      padding: const EdgeInsets.symmetric(
        vertical: AppSizes.desktopSidebarPaddingV,
      ),
      child: Column(
        children: [
          // Sidebar items at the top
          _SidebarItem(
            iconPath: AppAssets.iconChat,
            label: AppStrings.homeHomeTab,
            selected: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          const Gap(AppSizes.desktopSidebarSpacing),
          _SidebarItem(
            iconPath: AppAssets.iconRequests,
            label: AppStrings.homeRequestsTab,
            selected: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          const Spacer(),
          // Settings item at the bottom (matches WhatsApp sidebar design)
          _SidebarItem(
            iconPath: AppAssets.iconSettings,
            label: AppStrings.homeSettingsTab,
            selected: currentIndex == 2,
            onTap: () => onTap(2),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.iconPath,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String iconPath;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: AppSizes.desktopSidebarItemSize,
        height: AppSizes.desktopSidebarItemSize,
        decoration: BoxDecoration(
          color: selected
              ? colors.primary.withValues(alpha: AppSizes.opacityLight)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.desktopSidebarItemRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: selected ? AppConstants.authLandingPulseScaleEnd : AppSizes.scaleNormal,
              duration: const Duration(
                milliseconds: AppConstants.authStepDotDurationMs,
              ),
              curve: Curves.easeOutBack,
              child: Image.asset(
                iconPath,
                width: AppSizes.desktopSidebarItemIconSize,
                height: AppSizes.desktopSidebarItemIconSize,
                color: selected ? colors.primary : colors.textSecondary,
              ),
            ),
            const Gap(AppSizes.xs),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: selected ? colors.primary : colors.textSecondary,
                    fontWeight:
                        selected ? AppTypography.bold : AppTypography.medium,
                    fontSize: AppSizes.desktopSidebarItemFontSize,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopDetailPlaceholder extends StatelessWidget {
  const _DesktopDetailPlaceholder();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      color: colors.scaffoldBackground,
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.desktopDetailPaddingH,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo/Icon Container
                  Container(
                    width: AppSizes.desktopDetailLogoSize,
                    height: AppSizes.desktopDetailLogoSize,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(
                        alpha: AppSizes.opacityLighter,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.forum_rounded,
                      size: AppSizes.desktopDetailLogoIconSize,
                      color: colors.primary,
                    ),
                  ),
                  const Gap(AppSizes.desktopDetailSpacingLg),

                  // App Title
                  Text(
                    AppStrings.desktopTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: AppTypography.bold,
                        ),
                  ),
                  const Gap(AppSizes.desktopDetailSpacingMd),

                  // Tagline
                  Text(
                    AppStrings.desktopSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          // Encryption Notice at the bottom
          Positioned(
            left: AppSizes.zero,
            right: AppSizes.zero,
            bottom: AppSizes.desktopDetailBottomPadding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.lock_outline_rounded,
                  size: AppSizes.iconSizeMicro,
                  color: colors.textHint,
                ),
                const Gap(AppSizes.desktopDetailSpacingSm),
                Text(
                  AppStrings.desktopEncryptionNotice,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.textHint,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingNavBar extends StatelessWidget {
  const _FloatingNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      height: AppSizes.floatNavHeight,
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: AppSizes.opacityDimmed),
        borderRadius: BorderRadius.circular(AppSizes.floatNavRadius),
        border: Border.all(
          color: colors.border.withValues(alpha: AppSizes.opacityDimmed),
          width: AppSizes.borderWidthNormal,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.border.withValues(
              alpha: AppSizes.shadowOpacityLight,
            ),
            blurRadius: AppSizes.floatNavShadowBlur,
            offset: const Offset(AppSizes.zero, AppSizes.sm),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _NavBarItem(
            iconPath: AppAssets.iconChat,
            label: AppStrings.homeHomeTab,
            selected: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavBarItem(
            iconPath: AppAssets.iconRequests,
            label: AppStrings.homeRequestsTab,
            selected: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavBarItem(
            iconPath: AppAssets.iconSettings,
            label: AppStrings.homeSettingsTab,
            selected: currentIndex == 2,
            onTap: () => onTap(2),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.iconPath,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String iconPath;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: AppSizes.desktopSidebarWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: selected ? AppConstants.authLandingPulseScaleEnd : AppSizes.scaleNormal,
              duration: const Duration(
                milliseconds: AppConstants.authStepDotDurationMs,
              ),
              curve: Curves.easeOutBack,
              child: Image.asset(
                iconPath,
                width: AppSizes.floatNavIconSize,
                height: AppSizes.floatNavIconSize,
                color: selected ? colors.primary : colors.textSecondary,
              ),
            ),
            const Gap(AppSizes.xs),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: selected ? colors.primary : colors.textSecondary,
                    fontWeight:
                        selected ? AppTypography.bold : AppTypography.medium,
                    fontSize: AppSizes.fontSizeLabelMicro,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const Gap(AppSizes.xxs),
            AnimatedContainer(
              duration: const Duration(
                milliseconds: AppConstants.authStepDotDurationMs,
              ),
              curve: Curves.easeInOut,
              width: selected ? AppSizes.floatNavActiveDotSize : AppSizes.zero,
              height: AppSizes.floatNavActiveDotSize,
              decoration: BoxDecoration(
                color: colors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
