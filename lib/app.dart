import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/service_locator.dart';
import 'core/router/app_router.dart';
import 'core/theme/theme_cubit.dart';
import 'features/auth/data/repositories/user_repository.dart';
import 'features/auth/domain/services/phone_auth_service.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

class WaslaApp extends StatefulWidget {
  const WaslaApp._internal();

  static final WaslaApp _instance = WaslaApp._internal();

  factory WaslaApp() => _instance;

  @override
  State<WaslaApp> createState() => _WaslaAppState();
}

class _WaslaAppState extends State<WaslaApp> {
  @override
  void initState() {
    super.initState();
    if (Platform.isIOS) {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: [SystemUiOverlay.top],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(
            phoneAuthService: locator<PhoneAuthService>(),
            userRepository: locator<UserRepository>(),
          ),
        ),

        BlocProvider(
          create: (_) => ThemeCubit(MediaQuery.platformBrightnessOf(context)),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
          );
        },
      ),
    );
  }
}
