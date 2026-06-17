import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/repositories/user_repository.dart';
import '../../features/auth/data/services/firebase_phone_auth_service.dart';
import '../../features/auth/domain/services/phone_auth_service.dart';
import '../../firebase_options.dart';
import '../../shared/services/cache_service.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  // ─── Firebase core ────────────────────────────────────────────────────────
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ─── Firebase services ────────────────────────────────────────────────────
  locator.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  locator.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  // ─── Auth feature ─────────────────────────────────────────────────────────
  locator.registerLazySingleton<PhoneAuthService>(
    () => FirebasePhoneAuthService(locator<FirebaseAuth>()),
  );
  locator.registerLazySingleton<UserRepository>(
    () => UserRepository(locator<FirebaseFirestore>()),
  );

  // ─── Shared cache (existing) ──────────────────────────────────────────────
  final cacheService = SharedPreferencesCacheService();
  await cacheService.init();
  locator.registerSingleton<CacheService>(cacheService);
}
