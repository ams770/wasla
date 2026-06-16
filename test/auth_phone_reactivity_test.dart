import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/features/auth/presentation/screens/auth_phone_page.dart';
import 'package:wasla/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:wasla/features/auth/presentation/widgets/auth_phone_field.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:wasla/core/constants/app_strings.dart';

void main() {
  testWidgets('AuthPhoneBody validation triggers rebuild and enables button', (
    WidgetTester tester,
  ) async {
    final authCubit = AuthCubit();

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
    final phoneFieldFinder = find.byType(AuthPhoneField);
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
