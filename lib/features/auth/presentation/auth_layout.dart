import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import 'cubit/auth_cubit.dart';
import 'cubit/auth_state.dart';
import 'screens/auth_landing_page.dart';
import 'screens/auth_otp_page.dart';
import 'screens/auth_phone_page.dart';
import 'screens/auth_profile_page.dart';
import 'widgets/auth_page_body.dart';

// ─── Page index constants ─────────────────────────────────────────────────────

abstract final class _Page {
  static const landing = 0;
  static const phone = 1;
  static const otp = 2;
  static const profile = 3;
  static const count = 4;
}

// ─── Body heights per page ───────────────────────────────────────────────────

const _bodyHeights = <int, double>{
  _Page.landing: AppConstants.authBodyHeightLanding,
  _Page.phone: AppConstants.authBodyHeightPhone,
  _Page.otp: AppConstants.authBodyHeightOtp,
  _Page.profile: AppConstants.authBodyHeightProfile,
};

// ─── AuthLayout ───────────────────────────────────────────────────────────────

/// Root scaffold for the entire auth onboarding flow.
///
/// It owns a [PageController] that drives both:
/// - The header [PageView] (animated between header widgets)
/// - The bottom curved body panel ([AuthBodyPanel]) that animates its height
///
/// Navigation between pages is **state-driven**: [BlocConsumer] reacts to
/// [AuthCubit] state changes and calls [PageController.animateToPage].
class AuthLayout extends StatefulWidget {
  const AuthLayout({super.key});

  @override
  State<AuthLayout> createState() => _AuthLayoutState();
}

class _AuthLayoutState extends State<AuthLayout> {
  late final PageController _headerController;
  int _currentPage = _Page.landing;

  // Cached phone + dial so headers can show the masked number
  String _phoneNumber = '';
  String _dialCode = '';
  String _uid = '';

  @override
  void initState() {
    super.initState();
    _headerController = PageController(initialPage: _Page.landing);
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  // ─── Page jump helper ─────────────────────────────────────────────────────

  void _goToPage(int page) {
    if (_currentPage == page) return;
    setState(() => _currentPage = page);
    _headerController.animateToPage(
      page,
      duration: const Duration(
        milliseconds: AppConstants.authPageSwitchDurationMs,
      ),
      curve: Curves.easeInOutCubic,
    );
  }

  // ─── Header widgets (one per page) ───────────────────────────────────────

  List<Widget> get _headers => [
    const AuthLandingHeader(),
    const AuthPhoneHeader(),
    AuthOtpHeader(
      maskedPhone: _phoneNumber.isNotEmpty
          ? '$_dialCode ••••${_phoneNumber.substring(_phoneNumber.length > 4 ? _phoneNumber.length - 4 : 0)}'
          : null,
    ),
    const AuthProfileHeader(),
  ];

  // ─── Body widgets (one per page) ─────────────────────────────────────────

  String _titleFor(int page) {
    switch (page) {
      case _Page.landing:
        return '';
      case _Page.phone:
        return AppStrings.yourNumber;
      case _Page.otp:
        return AppStrings.enterTheCode;
      case _Page.profile:
        return AppStrings.yourProfile;
      default:
        return '';
    }
  }

  Widget _bodyFor(int page) {
    switch (page) {
      case _Page.landing:
        return AuthLandingBody(onGetStarted: () => _goToPage(_Page.phone));
      case _Page.phone:
        return const AuthPhoneBody();
      case _Page.otp:
        return AuthOtpBody(phoneNumber: _phoneNumber, dialCode: _dialCode);
      case _Page.profile:
        return AuthProfileBody(
          uid: _uid,
          phoneNumber: _phoneNumber,
          dialCode: _dialCode,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (prev, curr) => curr != prev,
      listener: (context, state) {
        state.when(
          initial: () => _goToPage(_Page.landing),
          loading: () {
            /* handled by individual body widgets */
          },
          otpSent: (phone, dialCode) {
            _phoneNumber = phone;
            _dialCode = dialCode;
            _goToPage(_Page.otp);
          },
          profileSetup: (uid, phone, dialCode) {
            _uid = uid;
            _phoneNumber = phone;
            _dialCode = dialCode;
            FocusScope.of(context).unfocus();
            _goToPage(_Page.profile);
          },
          authenticated: (_) => context.go(AppRoutes.home),
          error: (message, previous) {
            AppSnackBar.show(
              context,
              message: message,
              type: AppSnackBarType.error,
            );
          },
        );
      },
      builder: (context, state) {
        final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
        final bodyHeight =
            _bodyHeights[_currentPage] ?? AppConstants.authBodyHeightFallback;

        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              title: AnimatedOpacity(
                opacity: keyboardHeight > 0 ? 1.0 : 0.0,
                duration: const Duration(
                  milliseconds: AppConstants.authSwitcherDurationMs,
                ),
                child: Text(
                  _titleFor(_currentPage),
                  style: context.textStyles.displayMedium,
                ),
              ),
              // ── Back button (hidden on landing page) ──────────────────
              leading: _currentPage == _Page.landing
                  ? null
                  : IconButton(
                      onPressed: _currentPage > _Page.landing
                          ? () => _goToPage(_currentPage - 1)
                          : null,
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.transparent,
                      ),
                    ),
            ),
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // ── Header area (Expanded, PageView) ──────────────────────
                  Expanded(
                    child: AnimatedOpacity(
                      opacity: keyboardHeight > 0 ? 0.0 : 1.0,
                      duration: const Duration(
                        milliseconds: AppConstants.authHideHeaderDurationMs,
                      ),
                      child: PageView(
                        controller: _headerController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: _headers,
                      ),
                    ),
                  ),
                  // ── Animated body panel ────────────────────────────────────
                  AuthBodyPanel(
                    height: bodyHeight,
                    keyboardHeight: keyboardHeight,
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.only(top: AppSizes.sm),
                      child: AnimatedSwitcher(
                        duration: const Duration(
                          milliseconds: AppConstants.authSwitcherDurationMs,
                        ),
                        switchInCurve: Curves.easeOut,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.08),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        ),
                        child: Column(
                          children: [
                            KeyedSubtree(
                              key: ValueKey(_currentPage),
                              child: _bodyFor(_currentPage),
                            ),
                            if (_currentPage > 0)
                              _StepIndicator(
                                totalSteps: _Page.count,
                                currentStep: _currentPage,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ─── Step Indicator ───────────────────────────────────────────────────────────

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.totalSteps, required this.currentStep});

  final int totalSteps;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.surface;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (i) {
        final isActive = i == currentStep;
        final isPast = i < currentStep;
        return AnimatedContainer(
          duration: const Duration(
            milliseconds: AppConstants.authStepDotDurationMs,
          ),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(
            horizontal: AppSizes.authStepDotMarginH,
          ),
          width: isActive
              ? AppSizes.authStepDotActiveWidth
              : AppSizes.authStepDotInactiveWidth,
          height: AppSizes.authStepDotHeight,
          decoration: BoxDecoration(
            color: (isActive || isPast)
                ? primary
                : primary.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(AppSizes.authStepDotRadius),
          ),
        );
      }),
    );
  }
}
