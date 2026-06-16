import 'package:flutter/material.dart';

abstract final class AppSizes {
  static const double zero = 0.0;
  static const double scaleNormal = 1.0;
  static const double opacityDimmed = 0.75;
  // ─── Spacing / Padding / Margin ───────────────────────────────────────────
  static const double baseUnit = 8.0;
  static const double screenHorizontalPadding = 20.0;
  static const double screenVerticalPadding = 20.0;
  static const double sectionVerticalSpacing = 24.0;
  static const double listTileSpacing = 10.0;
  static const double itemVerticalSpacing = 12.0;
  static const double internalPaddingSm = 12.0;
  static const double internalPaddingLg = 16.0;

  // Legacy/Relative scale matching the new layout definitions where possible
  static const double xxs = 2.0;
  static const double xs = 4.0;
  static const double sm = 8.0; // matches baseUnit
  static const double md =
      12.0; // matches itemVerticalSpacing / internalPaddingSm
  static const double lg = 16.0; // matches internalPaddingLg
  static const double xl = 20.0; // matches screenHorizontalPadding
  static const double xl2 = 24.0; // matches sectionVerticalSpacing
  static const double xl3 = 32.0;
  static const double xl4 = 40.0;
  static const double xl5 = 48.0;
  static const double xl6 = 64.0;

  // ─── Border Radius ────────────────────────────────────────────────────────
  static const double radiusButton = 14.0;
  static const double radiusCard = 24.0;
  static const double radiusBottomSheet = 24.0;
  static const double radiusInput = 14.0;
  static const double radiusChip = 20.0;
  static const double radiusIconContainer = 12.0;
  static const double radiusFull = 999.0;

  // Legacy mappings to prevent compilations errors in existing code
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0; // matches radiusButton / radiusInput
  static const double radiusLg = 16.0; // matches radiusCard
  static const double radiusXl = 24.0;

  // ─── Icon Sizes ───────────────────────────────────────────────────────────
  static const double iconDefault = 24.0;
  static const double iconAppBar = 22.0;
  static const double iconListTile = 20.0;
  static const double iconButton = 18.0;

  // Legacy mappings
  static const double iconXs = 14.0;
  static const double iconSm = 18.0; // matches iconButton
  static const double iconMd = 20.0; // matches iconListTile
  static const double iconLg = 24.0; // matches iconDefault
  static const double iconXl = 32.0;

  // ─── Button & Input dimensions ───────────────────────────────────────────
  static const double buttonHeight = 52.0;
  static const double inputHeight = 52.0;
  static const double buttonBorderWidth = 1.5;
  static const double inputBorderWidth = 1.5;

  // ─── Component heights ───────────────────────────────────────────────────
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 64.0;
  static const double chipHeight = 32.0;
  static const double dividerThickness = 1.0;

  // ─── Auth layout ──────────────────────────────────────────────────────────
  static const double authHeaderIconContainer = 96.0;
  static const double authHeaderIconGlyph = 48.0;
  static const double authLandingIconContainer = 120.0;
  static const double authLandingIconGlyph = 60.0;
  static const double authBodyPaddingH = 24.0;
  static const double authBodyPaddingHLanding = 28.0;
  static const double authAvatarSize = 88.0;
  static const double authAvatarIconSize = 44.0;
  static const double authAvatarBadgeSize = 28.0;
  static const double authAvatarBadgeIconSize = 16.0;
  static const double authAvatarBorderWidth = 2.5;
  static const double authStepDotActiveWidth = 24.0;
  static const double authStepDotInactiveWidth = 8.0;
  static const double authStepDotHeight = 8.0;
  static const double authStepDotRadius = 4.0;
  static const double authStepDotMarginH = 4.0;
  static const double authBackButtonPaddingLeft = 16.0;
  static const double authBackButtonPaddingTop = 8.0;
  static const double authStepIndicatorPaddingBottom = 16.0;
  static const double authHeaderPaddingH = 32.0;
  static const double authButtonHeight = 54.0;
  static const double authButtonRadius = 16.0;
  static const double authInputRadius = 14.0;
  static const double authInputBorderWidth = 1.5;
  static const double authInputFocusedBorderWidth = 2.0;
  static const double authSpinnerSize = 22.0;
  static const double authSnackBarRadius = 12.0;
  static const double authCountryPickerFlagSize = 28.0;
  static const double authOtpCellWidth = 46.0;
  static const double authOtpCellHeight = 54.0;
  static const double authOtpCellSpacing = 8.0;
  static const double authOtpCellRadius = 12.0;
  static const double authOtpBorderWidth = 1.5;
  static const double authOtpFocusedBorderWidth = 2.0;
  static const double authOtpFontSize = 20.0;
  static const double authLandingLogoGlowBlur = 40.0;
  static const double authLandingLogoGlowSpread = 8.0;
  static const double authHeaderGlowBlur = 32.0;
  static const double authHeaderGlowSpread = 4.0;

  // Figma Custom Redesign sizes
  static const double floatNavPaddingH = 24.0;
  static const double floatNavPaddingB = 20.0;
  static const double floatNavHeight = 72.0;
  static const double floatNavRadius = 32.0;
  static const double floatNavElevation = 8.0;
  static const double floatNavShadowBlur = 20.0;
  static const double floatNavShadowOpacity = 0.08;
  static const double floatNavActiveDotSize = 5.0;
  static const double floatNavIconSize = 26.0;
  static const double activeAvatarRingSize = 64.0;
  static const double activeAvatarRingBorder = 2.0;
  static const double activeAvatarRingSpacing = 3.0;
  static const double activeIndicatorDotSize = 14.0;
  static const double activeIndicatorBorderWidth = 2.5;
  static const double unreadBadgeHeight = 22.0;
  static const double figmaInputRadius = 24.0;
  static const double figmaCardRadius = 20.0;
  static const double figmaAvatarSize = 52.0;
  static const double opacityFaded = 0.4;
  static const double sizeTuneIcon = 22.0;
  static const double searchIconSize = 20.0;
  static const double fontSizeHeader = 34.0;
  static const double fontSizeTime = 12.0;
  static const double fontSizeBadge = 11.0;

  // ─── Home Page Specific ───────────────────────────────────────────────────
  static const double homeActiveAvatarSize = 68.0;
  static const double homeActiveAvatarNameSize = 60.0;
  static const double homeChatTileAvatarSize = 54.0;
  static const double homeSearchBarHeight = 50.0;
  static const double homeSectionLabelRadius = 20.0;
  static const double homeUnreadBadgeSize = 22.0;
  static const double homeUnreadBadgeFontSize = 11.0;
  static const double homeChatTileRadius = 18.0;
  static const double homeChatTileElevation = 0.0;
  static const double homeActiveSectionHeight = 110.0;
  static const double homeSelectedBorderWidth = 2.0;

  // \u2500\u2500\u2500 Create Room Bottom Sheet \u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500
  static const double createRoomHandleWidth = 40.0;
  static const double createRoomHandleHeight = 4.0;
  static const double createRoomHandleRadius = 2.0;
  static const double createRoomAccessTileRadius = 14.0;
  static const double createRoomPasswordBoxRadius = 14.0;
  static const double createRoomAccessIconSize = 22.0;
  static const double createRoomStepDotSize = 8.0;
  static const double createRoomStepDotActiveWidth = 24.0;
  static const double createRoomStatusDotSize = 10.0;
  static const double createRoomLinkBoxRadius = 12.0;
  static const double createRoomCopyBtnRadius = 6.0;
  static const double createRoomSectionSpacing = 20.0;
  static const double createRoomSuccessIconSize = 72.0;
  static const double createRoomSuccessGlyphSize = 36.0;

  // ─── Adaptive Desktop Layout & Sidebar ─────────────────────────────────────
  static const double desktopSidebarWidth = 80.0;
  static const double desktopSidebarItemSize = 64.0;
  static const double desktopSidebarItemRadius = 16.0;
  static const double desktopSidebarItemIconSize = 24.0;
  static const double desktopSidebarItemFontSize = 9.0;
  static const double desktopSidebarPaddingV = 24.0;
  static const double desktopSidebarSpacing = 16.0;
  static const double desktopMasterWidth = 380.0;
  static const double desktopDetailLogoSize = 120.0;
  static const double desktopDetailLogoIconSize = 64.0;
  static const double desktopDetailPaddingH = 48.0;
  static const double desktopDetailSpacingLg = 24.0;
  static const double desktopDetailSpacingMd = 12.0;
  static const double desktopDetailSpacingSm = 6.0;
  static const double desktopDetailBottomPadding = 32.0;

  // ─── Visual Custom Formatting & Radii ──────────────────────────────────────
  static const double borderWidthNormal = 1.5;
  static const double shadowOpacityNormal = 0.35;
  static const double shadowOpacityLight = 0.25;
  static const double opacityLighter = 0.08;
  static const double opacityLight = 0.1;
  static const double opacityMoreFaded = 0.15;
  static const double opacitySearchBarShadow = 0.6;
  static const double opacityPasswordBorder = 0.3;
  static const double opacitySkeletonDark = 0.12;
  static const double buttonMinHeightSm = 38.0;
  static const double buttonMinWidthSm = 100.0;
  static const double buttonPaddingSm = 12.0;
  static const double fontSizeLabelMicro = 10.0;
  static const double fontSizeLabelNano = 9.0;
  static const double iconSizeMini = 16.0;
  static const double iconSizeMicro = 14.0;
  static const double badgePaddingH = 10.0;
  static const double badgePaddingV = 4.0;

  // ─── Skeleton placeholders ───────────────────────────────────────────────
  static const double skeletonWidthXs = 48.0;
  static const double skeletonWidthSm = 80.0;
  static const double skeletonWidthMd = 120.0;
  static const double skeletonWidthLg = 180.0;
  static const double skeletonWidthXl = 240.0;
  static const double skeletonHeightText = 12.0;
  static const double skeletonHeightTitle = 16.0;
}

/// All typography size and weight tokens.

abstract final class AppTypography {
  // ─── Font Sizes ───────────────────────────────────────────────────────────
  static const double displayXl = 36.0;
  static const double display = 28.0;
  static const double headline = 22.0;
  static const double title = 18.0;
  static const double buttonLabel = 16.0;
  static const double subtitle = 15.0;
  static const double body = 14.0;
  static const double caption = 12.0;
  static const double overline = 11.0;

  // Legacy mappings for compile-safety
  static const double displayLg = 28.0;
  static const double displayMd = 28.0;
  static const double displaySm = 28.0;
  static const double headingLg = 22.0;
  static const double headingMd = 22.0;
  static const double headingSm = 22.0;
  static const double titleLg = 18.0;
  static const double titleMd = 18.0;
  static const double titleSm = 15.0;
  static const double bodyLg = 14.0;
  static const double bodyMd = 14.0;
  static const double bodySm = 12.0;
  static const double labelLg = 12.0;
  static const double labelMd = 12.0;
  static const double labelSm = 11.0;

  // ─── Font Weights ─────────────────────────────────────────────────────────
  static const FontWeight regular = FontWeight.normal; // FontWeight.w400
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.bold; // FontWeight.w700

  // ─── Line Heights (as height multiplier) ──────────────────────────────────
  static const double lineHeight = 1.5;

  // Legacy height mappings
  static const double lineHeightTight = 1.5;
  static const double lineHeightNormal = 1.5;
  static const double lineHeightRelaxed = 1.5;

  // ─── Letter Spacing ───────────────────────────────────────────────────────
  static const double trackingOverline = 0.8;
  static const double trackingNormal = 0.0;
  static const double trackingWide = 1.0;
  static const double trackingWidest = 2.5;
}
