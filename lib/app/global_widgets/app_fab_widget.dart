import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/motion/app_bottom_inset.dart';
import '../core/motion/app_iridescence.dart';
import '../core/motion/app_motion.dart';
import '../core/motion/app_pressable.dart';

/// The app's "add" button: an iridescent orb with a soft glow. The plus
/// turns a quarter on press, and the button rises above the floating tab
/// bar automatically (see [AppBottomInset]).
///
/// Drop-in replacement for [FloatingActionButton] (same parameters), so
/// screens only change the class name.
class AppFabWidget extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget? child;
  final Color? backgroundColor;
  final Clip clipBehavior;

  const AppFabWidget({
    super.key,
    required this.onPressed,
    this.child,
    this.backgroundColor,
    this.clipBehavior = Clip.none,
  });

  @override
  State<AppFabWidget> createState() => _AppFabWidgetState();
}

class _AppFabWidgetState extends State<AppFabWidget> {
  var _turns = 0.0;

  @override
  Widget build(BuildContext context) {
    final bottom = AppBottomInset.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Semantics(
        button: true,
        child: AppPressable(
          pressedScale: 0.9,
          child: GestureDetector(
            onTapDown: (_) => setState(() => _turns += 0.25),
            onTapCancel: () => setState(() => _turns -= 0.25),
            onTap: widget.onPressed == null
                ? null
                : () {
                    HapticFeedback.lightImpact();
                    widget.onPressed!();
                  },
            child: SizedBox(
              width: 60,
              height: 60,
              child: AppAmbientLoop(
                builder: (context, t, child) => DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppIridescence.linear(t),
                    boxShadow: [
                      BoxShadow(
                        color: AppIridescence.teal.withValues(alpha: 0.42),
                        blurRadius: 22,
                        offset: const Offset(0, 10),
                        spreadRadius: -6,
                      ),
                    ],
                  ),
                  child: child,
                ),
                child: Center(
                  child: AnimatedRotation(
                    turns: _turns,
                    duration: AppMotion.medium,
                    curve: AppMotion.settle,
                    child: const Icon(
                      Icons.add_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
