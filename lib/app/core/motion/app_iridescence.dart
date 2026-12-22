import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_motion.dart';

/// The signature of the new design: the slow colour shift you see on a
/// pigeon's neck feathers. Used sparingly on hero surfaces (selected tab,
/// primary buttons, splash).
abstract class AppIridescence {
  static const teal = Color(0xFF0F6E6A);
  static const jade = Color(0xFF2FA58C);
  static const violet = Color(0xFF6B4FA0);
  static const copper = Color(0xFFC77D4A);

  static const colors = [teal, jade, violet, copper, teal];

  /// A sweep gradient whose angle is driven by [t] in 0..1.
  static Gradient gradient(double t, {double opacity = 1}) {
    return SweepGradient(
      center: Alignment.center,
      transform: GradientRotation(t * 2 * math.pi),
      colors: [
        for (final c in colors) c.withValues(alpha: opacity),
      ],
    );
  }

  static LinearGradient linear(double t, {double opacity = 1}) {
    final shift = math.sin(t * 2 * math.pi) * 0.6;
    return LinearGradient(
      begin: Alignment(-1 + shift, -1),
      end: Alignment(1 + shift, 1),
      colors: [
        teal.withValues(alpha: opacity),
        Color.lerp(jade, violet, (math.sin(t * 2 * math.pi) + 1) / 2)!.withValues(alpha: opacity),
        Color.lerp(teal, copper, (math.cos(t * 2 * math.pi) + 1) / 4)!.withValues(alpha: opacity),
      ],
    );
  }
}

/// Rebuilds [builder] with a value that loops 0..1 forever.
class AppAmbientLoop extends StatefulWidget {
  final Duration period;
  final Widget Function(BuildContext context, double t, Widget? child) builder;
  final Widget? child;

  const AppAmbientLoop({
    super.key,
    this.period = AppMotion.ambient,
    required this.builder,
    this.child,
  });

  @override
  State<AppAmbientLoop> createState() => _AppAmbientLoopState();
}

class _AppAmbientLoopState extends State<AppAmbientLoop> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.period,
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) => widget.builder(context, _controller.value, child),
    );
  }
}

/// A surface filled with the slowly shifting iridescent gradient.
class AppIridescentSurface extends StatelessWidget {
  final Widget? child;
  final BorderRadius borderRadius;
  final double opacity;

  const AppIridescentSurface({
    super.key,
    this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(18)),
    this.opacity = 1,
  });

  @override
  Widget build(BuildContext context) {
    return AppAmbientLoop(
      child: child,
      builder: (context, t, child) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          gradient: AppIridescence.linear(t, opacity: opacity),
        ),
        child: child,
      ),
    );
  }
}
