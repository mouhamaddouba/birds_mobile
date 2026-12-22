import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';

/// Shared motion language for the app: one set of curves, durations and
/// springs so every screen moves the same, calm way.
abstract class AppMotion {
  /// Fast, for taps and small state changes.
  static const quick = Duration(milliseconds: 180);

  /// Default for most UI transitions.
  static const medium = Duration(milliseconds: 320);

  /// Page pushes and large surfaces.
  static const page = Duration(milliseconds: 520);

  /// Long, decorative loops.
  static const ambient = Duration(seconds: 8);

  /// Gentle deceleration, close to iOS' own "ease out" feel.
  static const Curve emphasized = Cubic(0.2, 0.0, 0.0, 1.0);

  /// Slight overshoot for things that "land".
  static const Curve settle = Cubic(0.34, 1.36, 0.64, 1.0);

  /// Soft in-out for loops and cross fades.
  static const Curve calm = Cubic(0.45, 0.0, 0.25, 1.0);

  /// Spring used by pressable surfaces when released.
  static const SpringDescription pressSpring = SpringDescription(
    mass: 1,
    stiffness: 520,
    damping: 22,
  );

  /// Delay between items of a staggered list entrance.
  static const staggerStep = Duration(milliseconds: 45);

  /// Never let a staggered list wait longer than this before an item appears.
  static const staggerMax = Duration(milliseconds: 360);

  static Duration staggerFor(int index) {
    final ms = staggerStep.inMilliseconds * index;
    return Duration(
      milliseconds: ms.clamp(0, staggerMax.inMilliseconds),
    );
  }
}
