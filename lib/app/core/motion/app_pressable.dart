import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'app_motion.dart';

/// Wraps any widget with a soft "squish" when pressed and a springy release.
///
/// It does not consume taps: the child keeps its own gesture handling, this
/// widget only listens to pointer events to drive the scale.
class AppPressable extends StatefulWidget {
  final Widget child;
  final bool enabled;
  final double pressedScale;
  final bool haptic;

  const AppPressable({
    super.key,
    required this.child,
    this.enabled = true,
    this.pressedScale = 0.965,
    this.haptic = false,
  });

  @override
  State<AppPressable> createState() => _AppPressableState();
}

class _AppPressableState extends State<AppPressable> with SingleTickerProviderStateMixin {
  // Created on first use: most pressables are never touched.
  AnimationController? _controllerOrNull;

  AnimationController get _controller => _controllerOrNull ??= AnimationController.unbounded(
        vsync: this,
        value: 1,
      );

  Offset? _downPosition;

  void _press() {
    _controller.animateTo(
      widget.pressedScale,
      duration: AppMotion.quick,
      curve: AppMotion.emphasized,
    );
    if (widget.haptic) {
      HapticFeedback.selectionClick();
    }
  }

  void _release() {
    _controller.animateWith(
      SpringSimulation(
        AppMotion.pressSpring,
        _controller.value,
        1,
        0,
      ),
    );
  }

  @override
  void dispose() {
    _controllerOrNull?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (event) {
        _downPosition = event.position;
        _press();
      },
      onPointerMove: (event) {
        // A scroll gesture started on this item: let go of the squish.
        final start = _downPosition;
        if (start != null && (event.position - start).distance > 12) {
          _downPosition = null;
          _release();
        }
      },
      onPointerUp: (_) {
        _downPosition = null;
        _release();
      },
      onPointerCancel: (_) {
        _downPosition = null;
        _release();
      },
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) => Transform.scale(
          scale: _controller.value,
          child: child,
        ),
      ),
    );
  }
}
