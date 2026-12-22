import 'package:flutter/widgets.dart';

import 'app_motion.dart';

/// Slow, endless zoom-and-drift over a background, so a still photo feels
/// alive without drawing attention.
class AppKenBurns extends StatefulWidget {
  final Widget child;
  final Duration period;

  const AppKenBurns({
    super.key,
    required this.child,
    this.period = const Duration(seconds: 24),
  });

  @override
  State<AppKenBurns> createState() => _AppKenBurnsState();
}

class _AppKenBurnsState extends State<AppKenBurns> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.period,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) {
          final t = AppMotion.calm.transform(_controller.value);
          return Transform.scale(
            scale: 1.04 + 0.1 * t,
            alignment: Alignment(-0.4 + 0.8 * t, -0.2 + 0.3 * t),
            child: child,
          );
        },
      ),
    );
  }
}
