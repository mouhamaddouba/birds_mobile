import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_motion.dart';

/// Page transition used everywhere in the app ("depth stack").
///
/// - The new page glides in from the reading edge on top of a soft shadow,
///   with rounded corners that straighten as it settles.
/// - The page underneath sinks back: it scales down a little and dims, like
///   a card pushed into a stack.
/// - Keeps the iOS edge swipe-back gesture on every platform, so going back
///   is always one thumb movement.
class AppDepthPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppDepthPageTransitionsBuilder();

  static const _cupertino = CupertinoPageTransitionsBuilder();

  @override
  Duration get transitionDuration => AppMotion.page;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // The first route has nothing beneath it.
    if (route.isFirst) {
      return _DepthRecede(
        animation: secondaryAnimation,
        child: child,
      );
    }

    // Cupertino gives us the slide and the swipe-back gesture; we add depth.
    return _DepthRecede(
      animation: secondaryAnimation,
      child: _DepthArrive(
        animation: animation,
        child: _cupertino.buildTransitions<T>(
          route,
          context,
          animation,
          // The page below is handled by _DepthRecede, not by parallax.
          kAlwaysDismissedAnimation,
          child,
        ),
      ),
    );
  }
}

class _DepthArrive extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;

  const _DepthArrive({
    required this.animation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = AppMotion.emphasized.transform(animation.value.clamp(0.0, 1.0));
        final radius = 28.0 * (1 - t);
        if (t >= 1) {
          return child!;
        }
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18 * (1 - t * 0.6)),
                blurRadius: 30,
                spreadRadius: -4,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: child,
          ),
        );
      },
    );
  }
}

class _DepthRecede extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;

  const _DepthRecede({
    required this.animation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = AppMotion.emphasized.transform(animation.value.clamp(0.0, 1.0));
        if (t <= 0) {
          return child!;
        }
        return Transform.scale(
          scale: 1 - 0.06 * t,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26 * t),
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                child!,
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: 0.28 * t),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
