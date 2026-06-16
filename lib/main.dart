import 'package:easy_localization/easy_localization.dart';
import 'package:wasla/app.dart';
import 'package:flutter/cupertino.dart';

import 'core/di/service_locator.dart';
import 'core/utils/localization_provider.dart';
import 'features/auth/domain/services/character_lookup_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupLocator();

  await Future.wait([
    EasyLocalization.ensureInitialized(),
    CharacterLookupService.instance.loadCharacters(),
  ]);

  runApp(
    EasyLocalization(
      supportedLocales: LocalizationProvider.supportedLocales,
      path: LocalizationProvider.localizationFilesPath,
      child: WaslaApp(),
    ),
  );
}
