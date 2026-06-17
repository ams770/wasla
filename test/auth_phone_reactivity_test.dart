import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/features/auth/presentation/screens/auth_phone_page.dart';
import 'package:wasla/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:wasla/shared/widgets/phone_number_field.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:wasla/core/constants/app_strings.dart';
import 'package:wasla/features/auth/domain/services/phone_auth_service.dart';
import 'package:wasla/features/auth/data/repositories/user_repository.dart';
import 'package:wasla/features/auth/domain/models/user.dart';

import 'package:wasla/core/di/service_locator.dart';
import 'package:wasla/shared/services/cache_service.dart';
import 'package:mocktail/mocktail.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class FakeCacheService implements CacheService {
  @override
  Future<void> init() async {}

  @override
  Future<void> saveThemeMode(String themeMode) async {}

  @override
  String? getThemeMode() => null;

  @override
  Future<void> saveUser(String userJson) async {}

  @override
  String? getUser() => null;

  @override
  Future<void> clearUser() async {}

  @override
  Future<void> saveChats(String chatsJson) async {}

  @override
  String? getChats() => null;

  @override
  Future<void> saveDeviceId(String deviceId) async {}

  @override
  String? getDeviceId() => 'test-device-id';
}

class FakePhoneAuthService implements PhoneAuthService {
  @override
  Future<void> sendOtp(String phoneNumber) async {}

  @override
  Future<OtpVerificationResult> verifyOtp(String otp) async {
    throw UnimplementedError();
  }
}

class FakeUserRepository extends UserRepository {
  FakeUserRepository() : super();

  @override
  Future<bool> isUserRegistered(String uid) async => false;

  @override
  Future<AppUser> fetchUser(String uid) async {
    throw UnimplementedError();
  }

  @override
  Future<void> createUser(AppUser user) async {}
}

void main() {
  setUpAll(() {
    final mockAuth = MockFirebaseAuth();
    when(() => mockAuth.currentUser).thenReturn(null);

    locator.registerLazySingleton<CacheService>(() => FakeCacheService());
    locator.registerLazySingleton<FirebaseAuth>(() => mockAuth);
  });
  testWidgets('AuthPhoneBody validation triggers rebuild and enables button', (
    WidgetTester tester,
  ) async {
    final authCubit = AuthCubit(
      phoneAuthService: FakePhoneAuthService(),
      userRepository: FakeUserRepository(),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        home: Scaffold(
          body: BlocProvider<AuthCubit>.value(
            value: authCubit,
            child: const SingleChildScrollView(child: AuthPhoneBody()),
          ),
        ),
      ),
    );

    // Initial state: continue button is disabled (onTap is null)
    final initialButton = tester.widget<GestureDetector>(
      find.ancestor(
        of: find.text(AppStrings.continueAction),
        matching: find.byType(GestureDetector),
      ),
    );
    expect(
      initialButton.onTap,
      isNull,
      reason: 'Button should be disabled initially',
    );

    // Type standard valid US number (10 digits: 2015555555)
    final phoneFieldFinder = find.byType(PhoneNumberField);
    expect(phoneFieldFinder, findsOneWidget);

    await tester.enterText(phoneFieldFinder, '2015555555');
    await tester.pump(); // trigger frame rebuild

    // Re-verify if button is enabled
    final updatedButton = tester.widget<GestureDetector>(
      find.ancestor(
        of: find.text(AppStrings.continueAction),
        matching: find.byType(GestureDetector),
      ),
    );
    expect(
      updatedButton.onTap,
      isNotNull,
      reason: 'Button should be enabled for valid 10-digit US number',
    );

    // Delete a digit -> 9 digits (invalid)
    await tester.enterText(phoneFieldFinder, '201555555');
    await tester.pump();

    final invalidButton = tester.widget<GestureDetector>(
      find.ancestor(
        of: find.text(AppStrings.continueAction),
        matching: find.byType(GestureDetector),
      ),
    );
    expect(
      invalidButton.onTap,
      isNull,
      reason: 'Button should be disabled when text is truncated',
    );
  });
}
