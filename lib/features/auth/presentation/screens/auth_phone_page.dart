import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/phone_number_field.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_page_header.dart';

// ─── Page 2 Header ─────────────────────────────────────────────────────────

/// Header for the phone number entry page.
class AuthPhoneHeader extends StatelessWidget {
  const AuthPhoneHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthPageHeader(
      icon: Icons.smartphone_rounded,
      title: AppStrings.yourNumber,
      subtitle: AppStrings.phoneSubtitle,
    );
  }
}

// ─── Page 2 Body ───────────────────────────────────────────────────────────

/// Body for the phone number entry page.
///
/// Contains a country picker row + phone number field + continue button.
class AuthPhoneBody extends StatefulWidget {
  const AuthPhoneBody({super.key});

  @override
  State<AuthPhoneBody> createState() => _AuthPhoneBodyState();
}

class _AuthPhoneBodyState extends State<AuthPhoneBody> {
  String _phoneNumber = '';
  String _dialCode = '+1';
  bool _isValid = false;
  bool _isLoading = false;

  Future<void> _submit() async {
    await context.read<AuthCubit>().submitPhone(
      phone: _phoneNumber,
      dialCode: _dialCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.when(
          initial: () => setState(() => _isLoading = false),
          loading: () => setState(() => _isLoading = true),
          otpSent: (phone, dialCode) => setState(() => _isLoading = false),
          profileSetup: (uid, phone, dialCode) => setState(() => _isLoading = false),
          authenticated: (user) => setState(() => _isLoading = false),
          error: (message, prev) => setState(() => _isLoading = false),
        );
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSizes.authBodyPaddingH,
          AppSizes.xl4,
          AppSizes.authBodyPaddingH,
          AppSizes.xl2,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PhoneNumberField(
              onDetailsChanged: (dialCode, phone) {
                setState(() {
                  _dialCode = dialCode;
                  _phoneNumber = phone;
                });
              },
              onValidityChanged: (isValid) {
                setState(() {
                  _isValid = isValid;
                });
              },
            ),
            const SizedBox(height: AppSizes.xl),
            AppButton(
              text: AppStrings.continueAction,
              isLoading: _isLoading,
              variant: AppButtonVariant.white,
              onPressed: _isValid ? _submit : null,
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              AppStrings.termsAndPrivacy,
              style: context.textStyles.labelSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.65),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
