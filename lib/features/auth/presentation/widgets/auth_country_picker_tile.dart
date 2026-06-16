import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';

/// A tappable row that shows the selected country's flag, name, and dial code.
///
/// Tapping opens the [country_picker] bottom sheet. Calls [onCountrySelected]
/// with the new [Country] when the user makes a selection.
class AuthCountryPickerTile extends StatelessWidget {
  const AuthCountryPickerTile({
    super.key,
    required this.selectedCountry,
    required this.onCountrySelected,
  });

  final Country selectedCountry;
  final ValueChanged<Country> onCountrySelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: () {
        showCountryPicker(
          context: context,
          showPhoneCode: true,
          countryListTheme: CountryListThemeData(
            flagSize: AppSizes.authCountryPickerFlagSize,
            backgroundColor: colors.surface,
            textStyle: context.textStyles.titleSmall,
            bottomSheetHeight:
                MediaQuery.of(context).size.height *
                AppConstants.countryPickerHeightFactor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppSizes.radiusBottomSheet),
            ),
            inputDecoration: InputDecoration(
              labelText: AppStrings.searchCountry,
              hintText: AppStrings.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
              ),
            ),
          ),
          onSelect: onCountrySelected,
        );
      },
      child: Container(
        height: AppSizes.inputHeight,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.internalPaddingLg,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.35),
            width: AppSizes.authInputBorderWidth,
          ),
        ),
        child: Row(
          children: [
            Text(
              selectedCountry.flagEmoji,
              style: context.textStyles.headlineLarge?.copyWith(
                height: 1.0,
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Text(
              '+${selectedCountry.phoneCode}',
              style: context.textStyles.titleSmall?.copyWith(
                color: Colors.white,
                fontWeight: AppTypography.semiBold,
              ),
            ),
            const SizedBox(width: AppSizes.xs),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.white,
              size: AppSizes.iconDefault,
            ),
          ],
        ),
      ),
    );
  }
}
