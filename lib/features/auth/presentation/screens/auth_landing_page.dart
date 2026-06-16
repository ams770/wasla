import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';

// ─── Page 1 Header ─────────────────────────────────────────────────────────

/// Header for the landing page — oversized branding icon + tagline.
class AuthLandingHeader extends StatefulWidget {
  const AuthLandingHeader({super.key});

  @override
  State<AuthLandingHeader> createState() => _AuthLandingHeaderState();
}

class _AuthLandingHeaderState extends State<AuthLandingHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: AppConstants.authLandingPulseDurationMs,
      ),
    )..repeat(reverse: true);
    _scale = Tween(
      begin: 1.0,
      end: AppConstants.authLandingPulseScaleEnd,
    ).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ScaleTransition(
          scale: _scale,
          child: Container(
            width: AppSizes.authLandingIconContainer,
            height: AppSizes.authLandingIconContainer,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.logoGradientStart,
                  AppColors.logoGradientEnd,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: AppSizes.authLandingLogoGlowBlur,
                  spreadRadius: AppSizes.authLandingLogoGlowSpread,
                ),
              ],
            ),
            child: Icon(
              Icons.whatshot_rounded,
              size: AppSizes.authLandingIconGlyph,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: AppSizes.xl2),
        Text(
          AppStrings.appName,
          style: context.textStyles.displayLarge?.copyWith(
            height: 1.1,
            letterSpacing: -0.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSizes.md),
        Text(
          AppStrings.appTagline,
          style: context.textStyles.bodyLarge?.copyWith(
            color: context.colors.textSecondary,
            fontSize: AppTypography.buttonLabel,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// ─── Page 1 Body ───────────────────────────────────────────────────────────

/// Body for the landing page — "Get Started" CTA.
class AuthLandingBody extends StatelessWidget {
  const AuthLandingBody({super.key, required this.onGetStarted});

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.authBodyPaddingHLanding,
        AppSizes.xl5,
        AppSizes.authBodyPaddingHLanding,
        AppSizes.xl3,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            text: AppStrings.getStarted,
            icon: Icons.arrow_forward_rounded,
            isIconTrailing: true,
            variant: AppButtonVariant.white,
            onPressed: onGetStarted,
          ),
        ],
      ),
    );
  }
}
