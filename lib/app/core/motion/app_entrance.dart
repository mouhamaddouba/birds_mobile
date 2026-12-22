import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'app_motion.dart';

/// "Feather drift" entrance: the child floats up a few pixels, un-tilts and
/// fades in, like a feather settling. Give each item of a list its [index]
/// to stagger them.
///
/// Every widget animates only once, the first time it is built, so scrolling
/// back and forth does not replay it.
class AppEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;
  final double offsetY;
  final bool tilt;

  const AppEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.offsetY = 22,
    this.tilt = true,
  });

  @override
  State<AppEntrance> createState() => _AppEntranceState();
}

class _AppEntranceState extends State<AppEntrance> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.page,
  );

  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.emphasized,
  );

  @override
  void initState() {
    super.initState();
    final delay = widget.delay + AppMotion.staggerFor(widget.index);
    if (delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Alternate the tilt direction so a list feels hand-placed, not mechanical.
    final direction = widget.index.isEven ? 1.0 : -1.0;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AnimatedBuilder(
      animation: _curve,
      child: widget.child,
      builder: (context, child) {
        final t = _curve.value;
        final rest = 1 - t;
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform(
            alignment: isRtl ? Alignment.centerRight : Alignment.centerLeft,
            transform: Matrix4.identity()
              ..translateByDouble(0.0, widget.offsetY * rest, 0.0, 1.0)
              ..rotateZ(widget.tilt ? direction * rest * math.pi / 90 : 0)
              ..scaleByDouble(0.97 + 0.03 * t, 0.97 + 0.03 * t, 1.0, 1.0),
            child: child,
          ),
        );
      },
    );
  }
}
