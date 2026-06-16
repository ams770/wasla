import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';

/// A phone number [TextField] styled for the primary-color body panel.
///
/// White text / hint / border — designed to sit on the gradient background.
class AuthPhoneField extends StatelessWidget {
  const AuthPhoneField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.maxLength,
    this.focusNode,
    this.onSubmitted,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final int maxLength;
  final FocusNode? focusNode;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.done,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      maxLength: maxLength,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: context.textStyles.titleSmall?.copyWith(
        color: Colors.white,
      ),
      cursorColor: Colors.white,
      decoration: InputDecoration(
        hintText: hintText,
        counterText: '',
        hintStyle: context.textStyles.titleSmall?.copyWith(
          color: Colors.white.withValues(alpha: 0.55),
        ),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.15),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.lg,
          vertical: AppSizes.internalPaddingLg,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
          borderSide: BorderSide(
            color: Colors.white.withValues(alpha: 0.35),
            width: AppSizes.authInputBorderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
          borderSide: const BorderSide(
            color: Colors.white,
            width: AppSizes.authInputFocusedBorderWidth,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
        ),
      ),
    );
  }
}
