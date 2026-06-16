import 'package:easy_localization/easy_localization.dart';
import 'package:wasla/app.dart';
import 'package:wasla/core/utils/localization_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Initialize the test binding and mock localization
    await EasyLocalization.ensureInitialized();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: LocalizationProvider.supportedLocales,
        path: LocalizationProvider.localizationFilesPath,
        child: WaslaApp(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
  });
}
