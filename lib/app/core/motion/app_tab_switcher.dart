import 'package:flutter/widgets.dart';

import 'app_motion.dart';

/// Switches between dashboard tabs with a "fade through": the old page
/// sinks and fades, the new one rises out of it. Softer than a hard cut,
/// faster than a slide.
class AppTabSwitcher extends StatelessWidget {
  final String pageKey;
  final Widget child;

  const AppTabSwitcher({
    super.key,
    required this.pageKey,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppMotion.medium,
      reverseDuration: AppMotion.quick,
      switchInCurve: AppMotion.emphasized,
      switchOutCurve: AppMotion.calm,
      layoutBuilder: (currentChild, previousChildren) => Stack(
        fit: StackFit.expand,
        children: [
          ...previousChildren,
          if (currentChild != null) currentChild,
        ],
      ),
      transitionBuilder: (child, animation) {
        final isIncoming = child.key == ValueKey(pageKey);
        return AnimatedBuilder(
          animation: animation,
          child: child,
          builder: (context, child) {
            final t = animation.value;
            final scale = isIncoming ? 0.965 + 0.035 * t : 0.985 + 0.015 * t;
            final dy = isIncoming ? 14 * (1 - t) : 0.0;
            return Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, dy),
                child: Transform.scale(
                  scale: scale,
                  child: child,
                ),
              ),
            );
          },
        );
      },
      child: KeyedSubtree(
        key: ValueKey(pageKey),
        child: child,
      ),
    );
  }
}
