import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_otp_input.dart';
import '../widgets/auth_page_header.dart';

// ─── Page 3 Header ─────────────────────────────────────────────────────────

/// Header for the OTP verification page.
///
/// Shows the masked phone number from the cubit state when available.
class AuthOtpHeader extends StatelessWidget {
  const AuthOtpHeader({super.key, this.maskedPhone});

  final String? maskedPhone;

  @override
  Widget build(BuildContext context) {
    return AuthPageHeader(
      icon: Icons.verified_rounded,
      title: AppStrings.enterTheCode,
      subtitle: maskedPhone != null
          ? AppStrings.otpSubtitleWithPhone(maskedPhone!)
          : AppStrings.otpSubtitleGeneric,
    );
  }
}

// ─── Page 3 Body ───────────────────────────────────────────────────────────

/// Body for the OTP page — 6-digit PIN input + verify button.
class AuthOtpBody extends StatefulWidget {
  const AuthOtpBody({
    super.key,
    required this.phoneNumber,
    required this.dialCode,
  });

  final String phoneNumber;
  final String dialCode;

  @override
  State<AuthOtpBody> createState() => _AuthOtpBodyState();
}

class _AuthOtpBodyState extends State<AuthOtpBody> {
  String _enteredOtp = '';
  bool _isLoading = false;
  bool _hasError = false;
  int _resendCountdown = AppConstants.otpResendCooldownSeconds;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted || _resendCountdown == 0) return;
      setState(() => _resendCountdown--);
      _startCountdown();
    });
  }

  Future<void> _verify() async {
    setState(() => _hasError = false);
    await context.read<AuthCubit>().verifyOtp(
          otp: _enteredOtp,
          phoneNumber: widget.phoneNumber,
          dialCode: widget.dialCode,
        );
  }

  Future<void> _resend() async {
    if (_resendCountdown > 0) return;
    setState(() {
      _resendCountdown = AppConstants.otpResendCooldownSeconds;
      _enteredOtp = '';
    });
    _startCountdown();
    await context.read<AuthCubit>().submitPhone(
          phone: widget.phoneNumber,
          dialCode: widget.dialCode,
        );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () => setState(() {
            _isLoading = true;
            _hasError = false;
          }),
          otpSent: (_, __) => setState(() => _isLoading = false),
          profileSetup: (_, __, ___) => setState(() => _isLoading = false),
          authenticated: (_) => setState(() => _isLoading = false),
          error: (_, __) => setState(() {
            _isLoading = false;
            _hasError = true;
          }),
        );
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSizes.authBodyPaddingH,
          AppSizes.xl2,
          AppSizes.authBodyPaddingH,
          AppSizes.xl2,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // PIN input
            AuthOtpInput(
              hasError: _hasError,
              onCompleted: (otp) {
                setState(() => _enteredOtp = otp);
                _verify();
              },
              onChanged: (otp) => setState(() => _enteredOtp = otp),
            ),
            if (_hasError) ...[
              const SizedBox(height: AppSizes.xs),
              Text(
                AppStrings.invalidCode,
                style: context.textStyles.bodySmall?.copyWith(
                  color: context.colors.error,
                  fontWeight: AppTypography.medium,
                ),
              ),
            ],
            const SizedBox(height: AppSizes.xl),
            AppButton(
              text: AppStrings.verify,
              isLoading: _isLoading,
              variant: AppButtonVariant.white,
              onPressed: _verify,
            ),
            const SizedBox(height: AppSizes.lg),
            GestureDetector(
              onTap: _resend,
              child: AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: AppConstants.authStepDotDurationMs,
                ),
                child: _resendCountdown > 0
                    ? Text(
                        key: const ValueKey('countdown'),
                        AppStrings.resendCountdown(_resendCountdown),
                        style: context.textStyles.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.65),
                        ),
                      )
                    : Text(
                        key: const ValueKey('resend'),
                        AppStrings.resendCode,
                        style: context.textStyles.bodySmall?.copyWith(
                          fontWeight: AppTypography.semiBold,
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
