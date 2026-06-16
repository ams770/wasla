import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_theme.dart';

/// A fully self-contained phone number input that combines a country-selector
/// tile and a validated number field.
///
/// Manages its own [Country] state internally. The parent receives the full
/// E.164-formatted phone number (e.g. `+12015555555`) via [onChanged], and can
/// read the current validity state via [onValidityChanged].
///
/// All user-facing text comes from [AppStrings]; all dimensions from [AppSizes];
/// all colors from [context.colors]. No Cubit or service is accessed.
///
/// Example usage:
/// ```dart
/// PhoneNumberField(
///   onChanged: (fullNumber) => setState(() => _phone = fullNumber),
///   onValidityChanged: (isValid) => setState(() => _phoneValid = isValid),
/// )
/// ```
class PhoneNumberField extends StatefulWidget {
  const PhoneNumberField({
    super.key,
    this.labelText,
    this.initialCountryCode = 'US',
    this.onChanged,
    this.onValidityChanged,
    this.onDetailsChanged,
    this.validator,
  });

  /// Optional label rendered above the row (uses [AppStrings] externally).
  final String? labelText;

  /// ISO 3166-1 alpha-2 country code to preselect (defaults to `'US'`).
  final String initialCountryCode;

  /// Called on every keystroke with the full E.164 number, e.g. `+12015555555`.
  final ValueChanged<String>? onChanged;

  /// Called when the phone validity status changes.
  final ValueChanged<bool>? onValidityChanged;

  /// Called on every keystroke (and initially) with the dialCode and local phoneNumber.
  final void Function(String dialCode, String phoneNumber)? onDetailsChanged;

  /// Optional [FormFieldValidator] — wired into a [FormField] so the parent
  /// [Form] can call `validate()` on it.
  final FormFieldValidator<String>? validator;

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  late Country _country;
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  bool _isFocused = false;
  bool _isValid = false;

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _country = _resolveDefaultCountry(widget.initialCountryCode);
    _focusNode.addListener(_onFocusChange);
    _controller.addListener(_onTextChange);

    // Notify initial details on next frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.onDetailsChanged?.call('+${_country.phoneCode}', _controller.text);
      }
    });
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _controller.removeListener(_onTextChange);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  void _onFocusChange() => setState(() => _isFocused = _focusNode.hasFocus);

  void _onTextChange() {
    final valid = _controller.text.length == _country.example.length;
    if (valid != _isValid) {
      _isValid = valid;
      if (valid) FocusScope.of(context).unfocus();
      widget.onValidityChanged?.call(valid);
    }

    final full = '+${_country.phoneCode}${_controller.text}';
    widget.onChanged?.call(full);
    widget.onDetailsChanged?.call('+${_country.phoneCode}', _controller.text);
    setState(() {});
  }

  void _onCountrySelected(Country c) {
    setState(() {
      _country = c;
      _controller.clear();
      _isValid = false;
      widget.onValidityChanged?.call(false);
    });
  }

  String get _fullNumber => '+${_country.phoneCode}${_controller.text}';

  String _buildHint(Country country) {
    final example = country.example;
    if (example.isEmpty) return '0000000000';
    final len = example.length;
    if (len <= 4) return '0' * len;
    if (len == 5) return '00 000';
    if (len == 6) return '0 000 00';
    if (len == 7) return '000 0000';
    if (len == 8) return '00 000 000';
    if (len == 9) return '000 000 000';
    if (len == 10) return '000 000 0000';
    if (len == 11) return '0 000 000 0000';
    if (len == 12) return '0000 0000 0000';
    final buf = StringBuffer();
    for (int i = 0; i < len; i++) {
      if (i > 0 && i % 3 == 0) buf.write(' ');
      buf.write('0');
    }
    return buf.toString();
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return FormField<String>(
      validator:
          widget.validator ??
          (value) {
            if (_controller.text.isEmpty) {
              return AppStrings.phoneFieldRequired;
            }
            if (!_isValid) {
              return AppStrings.phoneFieldInvalidLength;
            }
            return null;
          },
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Optional label ───────────────────────────────────────────
            if (widget.labelText != null) ...[
              Text(
                widget.labelText!,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colors.textSecondary,
                  fontWeight: AppTypography.semiBold,
                  letterSpacing: AppTypography.trackingOverline,
                ),
              ),
              const Gap(AppSizes.sm),
            ],

            // ── Country picker tile + phone field row ────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CountryTile(
                  country: _country,
                  onTap: () => _openCountryPicker(context),
                  hasError: field.hasError,
                  isFocused: _isFocused,
                ),
                const Gap(AppSizes.sm),
                Expanded(
                  child: _NumberField(
                    controller: _controller,
                    focusNode: _focusNode,
                    hintText: _buildHint(_country),
                    maxLength: _country.example.length,
                    isFocused: _isFocused,
                    hasError: field.hasError,
                    // Notify the FormField on change so validation rebuilds
                    onChanged: (_) => field.didChange(_fullNumber),
                  ),
                ),
              ],
            ),

            // ── Validation error ─────────────────────────────────────────
            if (field.hasError) ...[
              const Gap(AppSizes.xs),
              Text(
                field.errorText!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.error,
                  fontSize: AppTypography.caption,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  void _openCountryPicker(BuildContext context) {
    final colors = context.colors;
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      countryListTheme: CountryListThemeData(
        flagSize: AppSizes.authCountryPickerFlagSize,
        backgroundColor: colors.surface,
        textStyle: context.textStyles.bodyMedium?.copyWith(
          color: colors.textPrimary,
        ),
        bottomSheetHeight:
            MediaQuery.of(context).size.height *
            AppConstants.countryPickerHeightFactor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusBottomSheet),
        ),
        inputDecoration: InputDecoration(
          labelText: AppStrings.searchCountry,
          hintText: AppStrings.searchHint,
          prefixIcon: Icon(Icons.search_rounded, color: colors.icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          ),
        ),
      ),
      onSelect: _onCountrySelected,
    );
  }

  // ── Country resolution ────────────────────────────────────────────────────

  /// Resolves the startup [Country] by reading the device locale first.
  ///
  /// Resolution order:
  ///   1. Locale country code from [Platform.localeName] (e.g. `"ar_SA"` → `"SA"`)
  ///   2. [fallbackCode] constructor param
  ///   3. Hard-coded United States constant
  static Country _resolveDefaultCountry(String fallbackCode) {
    String? localeCode;
    try {
      // Platform.localeName examples: "ar_SA", "en_US", "en-GB"
      final parts = Platform.localeName.split(RegExp(r'[_\-]'));
      if (parts.length >= 2) {
        localeCode = parts[1].toUpperCase();
      }
    } catch (_) {
      // Not available on web; ignore and fall through.
    }

    final service = CountryService();
    if (localeCode != null) {
      final country = service.findByCode(localeCode);
      if (country != null) return country;
    }
    return service.findByCode(fallbackCode) ?? _usCountry;
  }

  /// Hard-coded US country used only when all other resolution paths fail.
  static Country get _usCountry => Country(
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
}

// ── Private helpers ──────────────────────────────────────────────────────────

/// Tappable country flag + dial-code tile, themed for the standard app palette.
class _CountryTile extends StatelessWidget {
  const _CountryTile({
    required this.country,
    required this.onTap,
    required this.hasError,
    required this.isFocused,
  });

  final Country country;
  final VoidCallback onTap;
  final bool hasError;
  final bool isFocused;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final borderColor = hasError
        ? colors.error
        : isFocused
        ? colors.primary
        : colors.border;
    final borderWidth = isFocused
        ? AppSizes.authInputFocusedBorderWidth
        : AppSizes.inputBorderWidth;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: AppSizes.inputHeight,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              country.flagEmoji,
              style: context.textStyles.headlineSmall?.copyWith(height: 1.0),
            ),
            const Gap(AppSizes.xs),
            Text(
              '+${country.phoneCode}',
              style: context.textStyles.bodyMedium?.copyWith(
                color: colors.textPrimary,
                fontWeight: AppTypography.semiBold,
              ),
            ),
            const Gap(AppSizes.xxs),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: AppSizes.iconDefault,
              color: colors.icon,
            ),
          ],
        ),
      ),
    );
  }
}

/// The actual phone number text field, themed for the standard app palette.
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.maxLength,
    required this.isFocused,
    required this.hasError,
    this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final int maxLength;
  final bool isFocused;
  final bool hasError;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.done,
      maxLength: maxLength,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onChanged,
      style: context.textStyles.bodyMedium?.copyWith(
        color: colors.textPrimary,
        fontWeight: AppTypography.medium,
      ),
      cursorColor: colors.primary,
      decoration: InputDecoration(
        hintText: hintText,
        counterText: '',
        hintStyle: context.textStyles.bodyMedium?.copyWith(
          color: colors.textHint,
        ),
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.internalPaddingLg,
          vertical: AppSizes.internalPaddingSm,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: hasError ? colors.error : colors.border,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: hasError ? colors.error : colors.primary,
            width: AppSizes.authInputFocusedBorderWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: colors.error,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
          borderSide: BorderSide(
            color: colors.error,
            width: AppSizes.authInputFocusedBorderWidth,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusInput),
        ),
      ),
    );
  }
}
