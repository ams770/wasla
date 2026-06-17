/// Result returned by [PhoneAuthService.verifyOtp].
///
/// [OtpVerified] carries the Firebase Auth UID on success.
/// [OtpFailed] carries a user-facing error message on failure.
sealed class OtpVerificationResult {
  const OtpVerificationResult();
}

final class OtpVerified extends OtpVerificationResult {
  const OtpVerified({required this.uid});
  final String uid;
}

final class OtpFailed extends OtpVerificationResult {
  const OtpFailed({required this.message});
  final String message;
}

// ─── PhoneAuthService ─────────────────────────────────────────────────────────

/// Domain-layer contract for phone-based OTP authentication.
///
/// Implementations (e.g. [FirebasePhoneAuthService]) live in the data layer.
/// The cubit depends only on this abstract interface.
abstract class PhoneAuthService {
  /// Dispatches an OTP SMS to [phoneNumber] in E.164 format (e.g. +966501234567).
  ///
  /// Completes when the SMS has been successfully dispatched, or throws on
  /// network / Firebase failure.
  Future<void> sendOtp(String phoneNumber);

  /// Verifies the [otp] entered by the user against the last [sendOtp] call.
  ///
  /// Returns [OtpVerified] with the Firebase UID on success, or [OtpFailed]
  /// with a user-facing message on any error.
  Future<OtpVerificationResult> verifyOtp(String otp);
}
