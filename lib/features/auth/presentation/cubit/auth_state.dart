import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/models/user.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  /// App launch — checking session
  const factory AuthState.initial() = AuthInitial;

  /// Any async operation in progress
  const factory AuthState.loading() = AuthLoading;

  /// OTP has been dispatched to [phoneNumber] with [dialCode]
  const factory AuthState.otpSent({
    required String phoneNumber,
    required String dialCode,
  }) = AuthOtpSent;

  /// OTP verified — user needs to set up profile
  const factory AuthState.profileSetup({
    required String uid,
    required String phoneNumber,
    required String dialCode,
  }) = AuthProfileSetup;


  /// Fully authenticated with a persisted user
  const factory AuthState.authenticated({required AppUser user}) =
      AuthAuthenticated;

  /// Validation or network error
  const factory AuthState.error({
    required String message,
    required AuthState previous,
  }) = AuthError;
}
