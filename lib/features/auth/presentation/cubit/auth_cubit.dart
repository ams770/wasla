import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../shared/services/local_storage_service.dart';
import '../../domain/models/user.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState.initial()) {
    checkSession();
  }

  // ─── Session ──────────────────────────────────────────────────────────────

  void checkSession() {
    final cached = LocalStorageService.instance.currentUser;
    if (cached != null && cached.isRegistered) {
      emit(AuthState.authenticated(user: cached));
    } else {
      emit(const AuthState.initial());
    }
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
    // Simulate SMS dispatch
    await Future.delayed(const Duration(milliseconds: 900));
    emit(AuthState.otpSent(phoneNumber: phone.trim(), dialCode: dialCode));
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
    await Future.delayed(const Duration(milliseconds: 1000));

    // Check for an existing registered user
    final cached = LocalStorageService.instance.currentUser;
    final fullPhone = '$dialCode${phoneNumber.trim()}';
    if (cached != null &&
        cached.phoneNumber == fullPhone &&
        cached.isRegistered) {
      emit(AuthState.authenticated(user: cached));
    } else {
      emit(
        AuthState.profileSetup(
          phoneNumber: phoneNumber.trim(),
          dialCode: dialCode,
        ),
      );
    }
  }

  // ─── Profile Step ─────────────────────────────────────────────────────────

  Future<void> submitProfile({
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
    await Future.delayed(const Duration(milliseconds: 800));

    final newUser = AppUser(
      id: const Uuid().v4(),
      phoneNumber: '$dialCode${phoneNumber.trim()}',
      displayName: displayName.trim(),
      photoUrl: photoPath,
      isRegistered: true,
    );

    LocalStorageService.instance.saveUser(newUser);
    emit(AuthState.authenticated(user: newUser));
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

  void logout() {
    LocalStorageService.instance.clearUser();
    emit(const AuthState.initial());
  }
}
