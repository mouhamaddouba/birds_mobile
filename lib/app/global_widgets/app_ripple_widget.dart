import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';

import '../core/values/app_dimensions.dart';

class AppRippleWidget extends StatelessWidget {
  final void Function()? onTap;
  final void Function()? onLongPress;
  final void Function()? onDoubleTap;
  final Widget child;
  final double? radius;
  final BorderRadius? borderRadius;
  final Color? onPressedColor;

  const AppRippleWidget({
    super.key,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
    required this.child,
    this.radius = AppDimensions.radius08,
    this.borderRadius,
    this.onPressedColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        radius: radius,
        borderRadius: borderRadius ??
            BorderRadius.all(
              Radius.circular(
                radius ?? AppDimensions.zero,
              ),
            ),
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        highlightColor: onPressedColor ?? context.theme.highlightColor,
        child: child,
      ),
    );
  }
}
