import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/services/phone_auth_service.dart';

/// Firebase implementation of [PhoneAuthService].
///
/// Lifecycle:
/// - Registered as a [LazySingleton] in [setupLocator].
/// - [_verificationId] is stored in memory between [sendOtp] → [verifyOtp].
/// - On a new [sendOtp] call the stored ID is safely overwritten.
/// - No stream subscriptions are held, so no explicit disposal is required.
class FirebasePhoneAuthService implements PhoneAuthService {
  FirebasePhoneAuthService(this._auth);

  final FirebaseAuth _auth;

  /// Stored by [sendOtp], consumed by [verifyOtp].
  String? _verificationId;

  /// Stored for optimised resend (skips server round-trip on Android).
  int? _resendToken;

  // ─── sendOtp ─────────────────────────────────────────────────────────────

  @override
  Future<void> sendOtp(String phoneNumber) async {
    final completer = Completer<void>();

    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: AppConstants.otpResendCooldownSeconds),
      forceResendingToken: _resendToken,

      // Android: SMS auto-retrieved, sign in immediately.
      verificationCompleted: (PhoneAuthCredential credential) async {
        try {
          await _auth.signInWithCredential(credential);
        } catch (_) {
          // Ignore — the user can still enter the code manually.
        }
        if (!completer.isCompleted) completer.complete();
      },

      // Any Firebase-level failure (invalid number, quota exceeded, etc.)
      verificationFailed: (FirebaseAuthException e) {
        if (!completer.isCompleted) {
          
          completer.completeError(
            _mapSendError(e),
            StackTrace.current,
          );
        }
      },

      // SMS dispatched — store the verification ID for [verifyOtp].
      codeSent: (String verificationId, int? resendToken) {
        _verificationId = verificationId;
        _resendToken = resendToken;
        if (!completer.isCompleted) completer.complete();
      },

      codeAutoRetrievalTimeout: (_) {
        // No action needed; [_verificationId] is already stored.
      },
    );

    return completer.future;
  }

  // ─── verifyOtp ───────────────────────────────────────────────────────────

  @override
  Future<OtpVerificationResult> verifyOtp(String otp) async {
    final vid = _verificationId;
    if (vid == null) {
      return const OtpFailed(message: AppStrings.errPhoneAuthFailed);
    }

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: vid,
        smsCode: otp,
      );
      final result = await _auth.signInWithCredential(credential);
      final uid = result.user?.uid;

      if (uid == null) {
        return const OtpFailed(message: AppStrings.errPhoneAuthFailed);
      }

      return OtpVerified(uid: uid);
    } on FirebaseAuthException catch (e) {
      debugPrint(e.message);
      return OtpFailed(message: _mapVerifyError(e));
    } catch (_) {
      return const OtpFailed(message: AppStrings.errPhoneAuthFailed);
    }
  }

  // ─── Error mapping ────────────────────────────────────────────────────────

  String _mapSendError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-phone-number':
        return AppStrings.errInvalidPhone;
      case 'network-request-failed':
        return AppStrings.errNetworkError;
      default:
        return AppStrings.errPhoneAuthFailed;
    }
  }

  String _mapVerifyError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-verification-code':
        return AppStrings.errOtpInvalid;
      case 'session-expired':
        return AppStrings.errOtpExpired;
      case 'network-request-failed':
        return AppStrings.errNetworkError;
      default:
        return AppStrings.errPhoneAuthFailed;
    }
  }
}
