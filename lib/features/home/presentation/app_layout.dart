import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_assets.dart';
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

    return BlocProvider(
      create: (_) => HomeCubit(),
      child: Scaffold(
        backgroundColor: colors.scaffoldBackground,
        body: Stack(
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
        color: colors.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(AppSizes.floatNavRadius),
        border: Border.all(
          color: colors.border.withValues(alpha: 0.8),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.border.withValues(alpha: 0.25),
            blurRadius: AppSizes.floatNavShadowBlur,
            offset: const Offset(0, 8),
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
        width: 80,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: selected ? 1.12 : 1.0,
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutBack,
              child: Image.asset(
                iconPath,
                width: AppSizes.floatNavIconSize,
                height: AppSizes.floatNavIconSize,
                color: selected ? colors.primary : colors.textSecondary,
              ),
            ),
            const Gap(4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: selected ? colors.primary : colors.textSecondary,
                    fontWeight:
                        selected ? AppTypography.bold : AppTypography.medium,
                    fontSize: 10,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const Gap(2),
            AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeInOut,
              width: selected ? AppSizes.floatNavActiveDotSize : 0,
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
