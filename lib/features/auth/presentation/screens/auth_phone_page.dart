import 'package:country_picker/country_picker.dart';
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
import '../widgets/auth_country_picker_tile.dart';
import '../widgets/auth_page_header.dart';
import '../widgets/auth_phone_field.dart';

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
  final _phoneController = TextEditingController();
  Country _country = Country(
    phoneCode: '1',
    countryCode: 'US',
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: 'United States',
    example: '2015555555',
    displayName: 'United States',
    displayNameNoCountryCode: 'United States',
    e164Key: '1-US-0',
  );
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_onPhoneChanged);
  }

  @override
  void dispose() {
    _phoneController.removeListener(_onPhoneChanged);
    _phoneController.dispose();
    super.dispose();
  }

  void _onPhoneChanged() {
    setState(() {});
  }

  bool get _isPhoneValid =>
      _phoneController.text.length == _country.example.length;

  String _getPhoneHint(Country country) {
    final example = country.example;
    if (example.isEmpty) return '0000000000';
    final len = example.length;

    if (len <= 4) {
      return '0' * len;
    } else if (len == 5) {
      return '00 000';
    } else if (len == 6) {
      return '0 000 00';
    } else if (len == 7) {
      return '000 0000';
    } else if (len == 8) {
      return '00 000 000';
    } else if (len == 9) {
      return '000 000 000';
    } else if (len == 10) {
      return '000 000 0000';
    } else if (len == 11) {
      return '0 000 000 0000';
    } else if (len == 12) {
      return '0000 0000 0000';
    } else {
      final buffer = StringBuffer();
      for (int i = 0; i < len; i++) {
        if (i > 0 && i % 3 == 0) {
          buffer.write(' ');
        }
        buffer.write('0');
      }
      return buffer.toString();
    }
  }

  Future<void> _submit() async {
    await context.read<AuthCubit>().submitPhone(
      phone: _phoneController.text,
      dialCode: '+${_country.phoneCode}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.when(
          initial: () => setState(() => _isLoading = false),
          loading: () => setState(() => _isLoading = true),
          otpSent: (_, __) => setState(() => _isLoading = false),
          profileSetup: (_, __) => setState(() => _isLoading = false),
          authenticated: (_) => setState(() => _isLoading = false),
          error: (_, __) => setState(() => _isLoading = false),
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
            // Country + phone row
            Row(
              children: [
                AuthCountryPickerTile(
                  selectedCountry: _country,
                  onCountrySelected: (c) {
                    setState(() {
                      _country = c;
                      _phoneController.clear();
                    });
                  },
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: AuthPhoneField(
                    controller: _phoneController,
                    hintText: _getPhoneHint(_country),
                    maxLength: _country.example.length,
                    onChanged: (val) {
                      setState(() {});
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.xl),
            AppButton(
              text: AppStrings.continueAction,
              isLoading: _isLoading,
              variant: AppButtonVariant.white,
              onPressed: _isPhoneValid ? _submit : null,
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
