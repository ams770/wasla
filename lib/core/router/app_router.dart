import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/auth_layout.dart';

import '../../features/home/presentation/app_layout.dart';
import '../../shared/services/local_storage_service.dart';

// ─── Route Names ─────────────────────────────────────────────────────────────

abstract final class AppRoutes {
  static const home = '/';
  static const auth = '/auth';
  static const joinRoom = '/chat/:roomId';
  static const chat = '/chat/:roomId/room';
}

// ─── Route Extra Models ───────────────────────────────────────────────────────

class JoinRoomExtra {
  const JoinRoomExtra({required this.roomId, this.password});

  final String roomId;
  final String? password;
}

class ChatExtra {
  const ChatExtra({required this.roomId, required this.password});

  final String roomId;
  final String password;
}

// ─── Router ───────────────────────────────────────────────────────────────────

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,

  // Redirect logic: enforce registration
  redirect: (BuildContext context, GoRouterState state) {
    final currentUser = LocalStorageService.instance.currentUser;
    final firebaseUser = FirebaseAuth.instance.currentUser;

    // Registered = local cache says so, or a live Firebase session exists
    final isRegistered =
        (currentUser != null && currentUser.isRegistered) ||
        firebaseUser != null;

    final goingToAuth = state.matchedLocation == AppRoutes.auth;

    if (!isRegistered && !goingToAuth) {
      return AppRoutes.auth;
    }

    if (isRegistered && goingToAuth) {
      // Already registered and trying to go to auth -> redirect home
      return AppRoutes.home;
    }

    return null;
  },

  routes: [
    // ── Home Layout ────────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      pageBuilder: (context, state) =>
          _fadePage(state: state, child: const AppLayout()),
    ),

    // ── Auth Registration ──────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.auth,
      name: 'auth',
      pageBuilder: (context, state) =>
          _fadePage(state: state, child: const AuthLayout()),
    ),
  ],

  // ── Error page ─────────────────────────────────────────────────────────────
  errorPageBuilder: (context, state) => _fadePage(
    state: state,
    child: _RouterErrorScreen(error: state.error),
  ),
);

// ─── Page Transition Helpers ──────────────────────────────────────────────────

CustomTransitionPage<void> _fadePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 220),
    transitionsBuilder: (context, animation, _, child) => FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
      child: child,
    ),
  );
}

CustomTransitionPage<void> _slidePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (context, animation, _, child) {
      final tween = Tween(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOutCubic));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

// ─── Error Screen ─────────────────────────────────────────────────────────────

class _RouterErrorScreen extends StatelessWidget {
  const _RouterErrorScreen({this.error});

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Page not found\n${error?.toString() ?? ''}',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
