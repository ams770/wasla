import 'package:easy_localization/easy_localization.dart';

import 'app_constants.dart';

abstract final class AppStrings {
  static String get liveLinkActive => 'chat.live_link_active'.tr();
  static String get startChat => 'chat.start_chat'.tr();
  static String get copyLink => 'chat.copy_link'.tr();
  static String get activeLink => 'chat.active_link'.tr();
  static String get typeMessage => 'chat.type_message'.tr();

  // Dummy messages
  static String get dummyAlexRivera => 'chat.dummy.alex_rivera'.tr();
  static String get dummyMe => 'chat.dummy.me'.tr();
  static String get dummyMsg1 => 'chat.dummy.msg1'.tr();
  static String get dummyMsg2 => 'chat.dummy.msg2'.tr();
  static String get dummyMsg3 => 'chat.dummy.msg3'.tr();

  // Attachment picker keys
  static String get attachmentTitle => 'chat.attachment.title'.tr();
  static String get attachmentCamera => 'chat.attachment.camera'.tr();
  static String get attachmentGallery => 'chat.attachment.gallery'.tr();
  static String get attachmentLocation => 'chat.attachment.location'.tr();

  // Action feedback keys
  static String get actionCameraSelected => 'chat.action.camera_selected'.tr();
  static String get actionGallerySelected => 'chat.action.gallery_selected'.tr();
  static String get actionLocationSelected => 'chat.action.location_selected'.tr();

  // ─── Home Page ─────────────────────────────────────────────────────────────
  static String get homeSearchRooms => 'home.search_rooms'.tr();
  static String get homeAllowedPhoneErrorEmpty => 'home.allowed_phone_error_empty'.tr();
  static String get chatLinkCopied => 'chat.link_copied'.tr();
  static String get homeCreateRoomTitle => 'home.create_room_title'.tr();
  static String get homeAccessTypeLabel => 'home.access_type_label'.tr();
  static String get homeAccessPublic => 'home.access_public'.tr();
  static String get homeAccessPhone => 'home.access_phone'.tr();
  static String get homeAllowedPhoneLabel => 'home.allowed_phone_label'.tr();
  static String get homeAllowedPhonePlaceholder => 'home.allowed_phone_placeholder'.tr();
  static String get homeRequirePasswordLabel => 'home.require_password_label'.tr();
  static String get homeRequirePasswordSubtitle => 'home.require_password_subtitle'.tr();
  static String get homeCustomPasswordLabel => 'home.custom_password_label'.tr();
  static String get homeCustomPasswordPlaceholder => 'home.custom_password_placeholder'.tr();
  static String get homeCreateBtn => 'home.create_btn'.tr();
  static String get chatReadyTitle => 'chat.ready_title'.tr();
  static String get chatReadySubtitle => 'chat.ready_subtitle'.tr();
  static String get chatActiveLink => 'chat.active_link'.tr();
  static String get chatRoomPasswordLabel => 'chat.room_password_label'.tr();
  static String get chatRoomAllowedPhone => 'chat.room_allowed_phone'.tr();
  static String get chatCopyLink => 'chat.copy_link'.tr();
  static String get chatStartChat => 'chat.start_chat'.tr();
  static String get homeGreetingMorning => 'home.greeting_morning'.tr();
  static String get homeGreetingAfternoon => 'home.greeting_afternoon'.tr();
  static String get homeGreetingEvening => 'home.greeting_evening'.tr();
  static String get homeGreetingSubtitle => 'home.greeting_subtitle'.tr();
  static String get homeFilterAll => 'home.filter_all'.tr();
  static String get homeFilterPublic => 'home.filter_public'.tr();
  static String get homeFilterPassword => 'home.filter_password'.tr();
  static String get homeFilterPhone => 'home.filter_phone'.tr();
  static String get homeEmptyTitle => 'home.empty_title'.tr();
  static String get homeEmptySubtitle => 'home.empty_subtitle'.tr();
  static String get homeCreateBtnFirst => 'home.create_btn_first'.tr();
  static String get homeCreateFab => 'home.create_fab'.tr();
  static String get homeDeleteConfirmTitle => 'home.delete_confirm_title'.tr();
  static String get homeDeleteConfirmMessage => 'home.delete_confirm_message'.tr();
  static String get commonCancel => 'common.cancel'.tr();
  static String get commonDelete => 'common.delete'.tr();
  static String get homeBadgePublic => 'home.badge_public'.tr();
  static String get homeBadgePhone => 'home.badge_phone'.tr();
  static String get homeBadgePassword => 'home.badge_password'.tr();
  static String get homeDaysRemaining => 'home.days_remaining'.tr();
  static String get homeUnlocked => 'home.unlocked'.tr();
  static String get homeHomeTab => 'home.home_tab'.tr();
  static String get homeRequestsTab => 'home.requests_tab'.tr();
  static String get homeSettingsTab => 'home.settings_tab'.tr();

  // Requests page
  static String get requestsTitle => 'requests.title'.tr();
  static String get requestsSearch => 'requests.search'.tr();
  static String get requestsFilterAll => 'requests.filter_all'.tr();
  static String get requestsFilterPending => 'requests.filter_pending'.tr();
  static String get requestsFilterApproved => 'requests.filter_approved'.tr();
  static String get requestsFilterRejected => 'requests.filter_rejected'.tr();
  static String get requestsAccept => 'requests.accept'.tr();
  static String get requestsReject => 'requests.reject'.tr();
  static String get requestsSender => 'requests.sender'.tr();
  static String get requestsAllowedPhone => 'requests.allowed_phone'.tr();
  static String get requestsEmptyTitle => 'requests.empty_title'.tr();
  static String get requestsEmptySubtitle => 'requests.empty_subtitle'.tr();

  // Settings page
  static String get settingsTitle => 'settings.title'.tr();
  static String get settingsThemeMode => 'settings.theme_mode'.tr();
  static String get settingsLanguage => 'settings.language'.tr();
  static String get settingsLogout => 'settings.logout'.tr();
  static String get settingsDarkMode => 'settings.dark_mode'.tr();
  static String get settingsLightMode => 'settings.light_mode'.tr();
  static String get settingsSystemMode => 'settings.system_mode'.tr();
  static String get settingsLanguageEn => 'settings.language_en'.tr();
  static String get settingsLanguageAr => 'settings.language_ar'.tr();
  static String get settingsProfileSection => 'settings.profile_section'.tr();
  static String get settingsAppVersion => 'settings.app_version'.tr();

  // Desktop page
  static String get desktopTitle => 'desktop.title'.tr();
  static String get desktopSubtitle => 'desktop.subtitle'.tr();
  static String get desktopEncryptionNotice => 'desktop.encryption_notice'.tr();

  // \u2500\u2500\u2500 Create Room Bottom Sheet \u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500
  static String get homeRoomTitleLabel => 'home.room_title_label'.tr();
  static String get homeRoomTitlePlaceholder => 'home.room_title_placeholder'.tr();
  static String get homeRoomTitleError => 'home.room_title_error'.tr();
  static String get homeGeneratedPasswordLabel => 'home.generated_password_label'.tr();
  static String get homeCopyPassword => 'home.copy_password'.tr();
  static String get homePasswordCopied => 'home.password_copied'.tr();
  static String get homeRoomReadyTitle => 'home.room_ready_title'.tr();
  static String get homeRoomReadySubtitle => 'home.room_ready_subtitle'.tr();
  static String get homeWaitingGuest => 'home.waiting_guest'.tr();
  static String get homeGuestAccepted => 'home.guest_accepted'.tr();
  static String get homeNewChatFab => 'home.new_chat_fab'.tr();
  static String get homeInviteLinkLabel => 'home.invite_link_label'.tr();
  static String get homeUseCustomPassword => 'home.use_custom_password'.tr();

  // ─── Shared Phone Number Field ──────────────────────────────────────────
  static String get phoneFieldSelectCountry => 'shared.phone_field.select_country'.tr();
  static String get phoneFieldInvalidLength => 'shared.phone_field.invalid_length'.tr();
  static String get phoneFieldRequired => 'shared.phone_field.required'.tr();

  // Figma Redesign Strings
  static const String appName = 'Wasla';
  static const String appTagline = 'Blazing fast messaging,\nsecured with your phone.';
  static const String getStarted = 'Get Started';
  static const String alreadyHaveAccount = 'Already have an account? Sign in';

  // Phone page
  static const String yourNumber = 'Your Number';
  static const String phoneSubtitle =
      'We\'ll send a verification code\nto confirm your identity.';
  static const String continueAction = 'Continue';
  static const String termsAndPrivacy =
      'By continuing you accept our Terms & Privacy Policy';
  static const String phonePlaceholder = 'Phone number';
  static const String searchCountry = 'Search';
  static const String searchHint = 'Type to search';

  // OTP page
  static const String enterTheCode = 'Enter the Code';
  static const String otpSubtitleGeneric =
      'We sent you a 6-digit verification code.';
  static const String invalidCode = 'Invalid code. Please try again.';
  static const String verify = 'Verify';
  static const String resendCode = 'Resend code';

  // Profile page
  static const String yourProfile = 'Your Profile';
  static const String profileSubtitle =
      'Add a photo and your name\nso friends can recognise you.';
  static const String displayNameHint = 'Display name';
  static const String createAccount = 'Create Account';

  // Cubit validation errors
  static const String errInvalidPhone = 'Please enter a valid phone number.';
  static const String errInvalidOtp = 'Please enter the full 6-digit code.';
  static const String errEmptyDisplayName = 'Display name cannot be empty.';

  // Firebase phone auth errors
  static const String errPhoneAuthFailed = 'Phone authentication failed. Please try again.';
  static const String errOtpInvalid = 'Invalid verification code. Please try again.';
  static const String errOtpExpired = 'Verification code has expired. Please request a new one.';
  static const String errNetworkError = 'A network error occurred. Please check your connection.';


  // Navigation Tabs
  static const String homeTabName = 'Chats';
  static const String settingsTabName = 'Settings';

  // Figma Redesign Strings
  static const String homeMessagesTitle = 'Messages';
  static const String callsComingSoon = 'Calls Page Coming Soon';
  static const String cameraComingSoon = 'Camera Page Coming Soon';
  static const String callsTitle = 'Calls';
  static const String cameraTitle = 'Camera';

  // Figma Redesign — localized getters
  static String get homeCurrentlyActive => 'home.currently_active'.tr();
  static String get homeRecents => 'home.recents'.tr();
  static String get homeSearch => 'home.search_rooms'.tr();

  // Dynamic strings
  static String resendCountdown(int seconds) => 'Resend code in ${seconds}s';
  static String otpSubtitleWithPhone(String maskedPhone) => 'We sent a ${AppConstants.otpLength}-digit code to\n$maskedPhone';
}
