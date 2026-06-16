import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../shared/services/cache_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  CacheService get _cache => GetIt.instance<CacheService>();

  void _loadTheme() {
    final saved = _cache.getThemeMode();
    if (saved != null) {
      if (saved == 'dark') {
        emit(ThemeMode.dark);
      } else {
        emit(ThemeMode.light);
      }
    }
  }

  void toggleTheme(bool isDark) {
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
    _cache.saveThemeMode(isDark ? 'dark' : 'light');
  }
}
