abstract final class AppConstants {
  static const int scrollAnimationDurationMs = 300;

  // ─── Auth animation durations ─────────────────────────────────────────────
  static const int authPageSwitchDurationMs = 460;
  static const int authBodyPanelDurationMs = 420;
  static const int authSwitcherDurationMs = 320;
  static const int authStepDotDurationMs = 300;
  static const int authBackButtonFadeDurationMs = 250;
  static const int authButtonAnimDurationMs = 200;
  static const int authHideHeaderDurationMs = 10;
  static const int authLandingPulseDurationMs = 2200;

  // ─── Auth body heights (logical pixels) ───────────────────────────────────
  static const double authBodyHeightLanding = 210;
  static const double authBodyHeightPhone = 310;
  static const double authBodyHeightOtp = 300;
  static const double authBodyHeightProfile = 360;
  static const double authBodyHeightFallback = 260;
  static const double authBodyMaxWidth = 560;

  // ─── Auth behaviour ───────────────────────────────────────────────────────
  static const int otpLength = 6;
  static const int otpResendCooldownSeconds = 30;
  static const double authLandingPulseScaleEnd = 1.08;
  static const int profileImageMaxDimension = 512;
  static const int profileImageQuality = 85;
  static const double countryPickerHeightFactor = 0.65;

  // ─── Chat room creation ───────────────────────────────────────────────────
  static const int chatPasswordLength = 8;
  static const int chatRoomIdLength = 12;
  static const String chatDeepLinkBase = 'https://wasla.app/chat/';
  static const double desktopBreakpoint = 800.0;
  static const double heartbeatScaleBegin = 0.75;
  static const double heartbeatScaleEnd = 1.25;
  static const double createRoomHeightFactor = 0.9;
  static const double homeFABScale = 0.55;
  static const int searchDebounceDurationMs = 500;
}
