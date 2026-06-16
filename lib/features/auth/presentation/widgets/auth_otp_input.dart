import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';

/// A 6-digit OTP PIN input widget styled for the gradient body panel.
///
/// Calls [onCompleted] when all 6 digits are filled.
/// Calls [onChanged] on every keystroke.
class AuthOtpInput extends StatelessWidget {
  const AuthOtpInput({
    super.key,
    required this.onCompleted,
    this.onChanged,
    this.hasError = false,
  });

  final ValueChanged<String> onCompleted;
  final ValueChanged<String>? onChanged;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return MaterialPinField(
      length: AppConstants.otpLength,
      // autoFocus: true,
      keyboardType: TextInputType.number,
      onCompleted: onCompleted,
      onChanged: onChanged,
      theme: MaterialPinTheme(
        shape: MaterialPinShape.outlined,
        cellSize: Size(AppSizes.authOtpCellWidth, AppSizes.authOtpCellHeight),
        spacing: AppSizes.authOtpCellSpacing,
        borderRadius: BorderRadius.circular(AppSizes.authOtpCellRadius),
        borderWidth: AppSizes.authOtpBorderWidth,
        focusedBorderWidth: AppSizes.authOtpFocusedBorderWidth,
        // Unfilled state
        fillColor: Colors.white.withValues(alpha: 0.12),
        borderColor: Colors.white.withValues(alpha: 0.35),
        // Filled state
        filledFillColor: Colors.white.withValues(alpha: 0.25),
        filledBorderColor: Colors.white,
        // Focused state
        focusedFillColor: Colors.white.withValues(alpha: 0.22),
        focusedBorderColor: Colors.white,
        // Error state
        errorColor: context.colors.error,
        errorBorderColor: context.colors.error,
        // Text style
        textStyle: context.textStyles.headlineLarge?.copyWith(
          color: Colors.white,
          fontSize: AppSizes.authOtpFontSize,
        ),
      ),
    );
  }
}
