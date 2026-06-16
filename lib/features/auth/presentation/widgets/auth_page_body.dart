import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/extensions/clipper_exxtension.dart';

/// The lower curved "body" panel of an auth page.
///
/// Wraps [child] in the top-curved primary surface that animates its height
/// as pages change in [AuthLayout].
class AuthPageBody extends StatelessWidget {
  const AuthPageBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child;
  }
}

/// An [AnimatedContainer] clipped with [AppTopCurveClipper] that transitions
/// smoothly between page body heights.
///
/// This is what [AuthLayout] uses directly — [AuthPageBody] acts as a thin
/// semantic wrapper for each page's scrollable content region.
class AuthBodyPanel extends StatelessWidget {
  const AuthBodyPanel({
    super.key,
    required this.height,
    required this.child,
    this.keyboardHeight = 0.0,
  });

  final double height;
  final double keyboardHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: height, end: height),
      duration: const Duration(
        milliseconds: AppConstants.authBodyPanelDurationMs,
      ),
      curve: Curves.easeInOutCubic,
      builder: (context, animatedHeight, child) {
        return ClipPath(
          clipper: AppTopCurveClipper(),
          child: Container(
            height: animatedHeight + keyboardHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colors.primary, colors.primaryDim],
              ),
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: AppConstants.authBodyMaxWidth,
                ),
                child: child,
              ),
            ),
          ),
        );
      },
      child: child,
    );
  }
}
