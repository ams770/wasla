import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../shared/services/local_storage_service.dart';
import '../../data/repositories/user_repository.dart';
import '../../domain/models/user.dart';
import '../../domain/services/phone_auth_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required PhoneAuthService phoneAuthService,
    required UserRepository userRepository,
  })  : _phoneAuthService = phoneAuthService,
        _userRepository = userRepository,
        super(const AuthState.initial()) {
    checkSession();
  }

  final PhoneAuthService _phoneAuthService;
  final UserRepository _userRepository;

  // ─── Session ──────────────────────────────────────────────────────────────

  /// Checks local cache first; if the user is registered, emits authenticated.
  ///
  /// Falls back to [FirebaseAuth.currentUser] so a force-cleared cache does not
  /// leave a stale Firebase session as the source of truth.
  void checkSession() {
    final cached = LocalStorageService.instance.currentUser;
    if (cached != null && cached.isRegistered) {
      emit(AuthState.authenticated(user: cached));
      return;
    }
    // No local cache — check Firebase session
    final firebaseUser = locator<FirebaseAuth>().currentUser;
    if (firebaseUser != null) {
      // Firebase session exists but local cache was cleared — force re-login
      locator<FirebaseAuth>().signOut();
    }
    emit(const AuthState.initial());
  }

  // ─── Phone Step ───────────────────────────────────────────────────────────

  Future<void> submitPhone({
    required String phone,
    required String dialCode,
  }) async {
    if (phone.trim().isEmpty || phone.trim().length < 5) {
      emit(
        AuthState.error(
          message: AppStrings.errInvalidPhone,
          previous: state,
        ),
      );
      return;
    }

    emit(const AuthState.loading());

    try {
      // Build E.164 format: e.g. "+966" + "501234567"
      final e164 = '$dialCode${phone.trim()}';
      await _phoneAuthService.sendOtp(e164);
      emit(AuthState.otpSent(phoneNumber: phone.trim(), dialCode: dialCode));
    } catch (e) {
      emit(
        AuthState.error(
          message: e is String ? e : AppStrings.errPhoneAuthFailed,
          previous: const AuthState.initial(),
        ),
      );
    }
  }

  // ─── OTP Step ─────────────────────────────────────────────────────────────

  Future<void> verifyOtp({
    required String otp,
    required String phoneNumber,
    required String dialCode,
  }) async {
    if (otp.length != 6) {
      emit(
        AuthState.error(
          message: AppStrings.errInvalidOtp,
          previous: state,
        ),
      );
      return;
    }

    emit(const AuthState.loading());

    final result = await _phoneAuthService.verifyOtp(otp);

    switch (result) {
      case OtpFailed(:final message):
        emit(
          AuthState.error(
            message: message,
            previous: AuthState.otpSent(
              phoneNumber: phoneNumber,
              dialCode: dialCode,
            ),
          ),
        );

      case OtpVerified(:final uid):
        await _handleVerifiedUid(
          uid: uid,
          phoneNumber: phoneNumber,
          dialCode: dialCode,
        );
    }
  }

  /// Called after a successful OTP verification.
  ///
  /// Queries Firestore to determine if the user has completed registration
  /// before. If they have, fetches the full profile and navigates home.
  /// If not, sends them to the profile-setup step, carrying the [uid] forward.
  Future<void> _handleVerifiedUid({
    required String uid,
    required String phoneNumber,
    required String dialCode,
  }) async {
    try {
      final isRegistered = await _userRepository.isUserRegistered(uid);

      if (isRegistered) {
        final user = await _userRepository.fetchUser(uid);
        LocalStorageService.instance.saveUser(user);
        emit(AuthState.authenticated(user: user));
      } else {
        emit(
          AuthState.profileSetup(
            uid: uid,
            phoneNumber: phoneNumber,
            dialCode: dialCode,
          ),
        );
      }
    } catch (_) {
      emit(
        AuthState.error(
          message: AppStrings.errPhoneAuthFailed,
          previous: AuthState.otpSent(
            phoneNumber: phoneNumber,
            dialCode: dialCode,
          ),
        ),
      );
    }
  }

  // ─── Profile Step ─────────────────────────────────────────────────────────

  Future<void> submitProfile({
    required String uid,
    required String displayName,
    required String photoPath,
    required String phoneNumber,
    required String dialCode,
  }) async {
    if (displayName.trim().isEmpty) {
      emit(
        AuthState.error(
          message: AppStrings.errEmptyDisplayName,
          previous: state,
        ),
      );
      return;
    }

    emit(const AuthState.loading());

    final newUser = AppUser(
      id: uid,
      phoneNumber: '$dialCode${phoneNumber.trim()}',
      displayName: displayName.trim(),
      photoUrl: photoPath,
      isRegistered: true,
    );

    try {
      await _userRepository.createUser(newUser);
      LocalStorageService.instance.saveUser(newUser);
      emit(AuthState.authenticated(user: newUser));
    } catch (_) {
      emit(
        AuthState.error(
          message: AppStrings.errPhoneAuthFailed,
          previous: AuthState.profileSetup(
            uid: uid,
            phoneNumber: phoneNumber,
            dialCode: dialCode,
          ),
        ),
      );
    }
  }

  // ─── Navigation helpers ───────────────────────────────────────────────────

  /// Called by the landing page "Get Started" button.
  void proceedToPhone() {
    if (state is! AuthInitial) return;
    emit(const AuthState.initial()); // stays initial, layout moves to page 1
  }

  /// Clears an error and reverts to the previous state.
  void clearError() {
    final s = state;
    if (s is AuthError) emit(s.previous);
  }

  // ─── Logout ───────────────────────────────────────────────────────────────

  Future<void> logout() async {
    await locator<FirebaseAuth>().signOut();
    LocalStorageService.instance.clearUser();
    emit(const AuthState.initial());
  }
}
