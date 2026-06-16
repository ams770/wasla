import 'package:get_it/get_it.dart';
import '../../shared/services/cache_service.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  final cacheService = SharedPreferencesCacheService();
  await cacheService.init();
  locator.registerSingleton<CacheService>(cacheService);
}
