import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';

import '../core/motion/app_iridescence.dart';
import '../core/motion/app_motion.dart';
import 'app_icon_widget.dart';

/// Floating "flight path" tab bar.
///
/// - A frosted pill that floats above the content.
/// - The selected tab sits on a liquid, iridescent drop. When you switch
///   tabs the drop stretches toward the new tab (its leading edge leaves
///   first, the trailing edge follows) and then settles back to round.
/// - A small spark hops along an arc from the old tab to the new one.
class AppTabBarWidget extends StatefulWidget {
  final Color? backgroundColor;
  final List<AppTabBarItem> items;
  final int selectedIndex;
  final String selectedKey;
  final void Function(
    String key,
    int index,
  ) onTap;
  final bool isBottomIndicator;

  const AppTabBarWidget({
    super.key,
    this.backgroundColor,
    required this.items,
    required this.selectedIndex,
    required this.selectedKey,
    required this.onTap,
    this.isBottomIndicator = false,
  }) : assert(
          items.length <= 5,
          'Items count must be <= 5',
        );

  static const height = 66.0;

  /// Height the bar takes at the bottom of the screen, margins included.
  static const occupiedHeight = height + 10;

  @override
  State<AppTabBarWidget> createState() => _AppTabBarWidgetState();
}

class _AppTabBarWidgetState extends State<AppTabBarWidget> with TickerProviderStateMixin {
  late final AnimationController _move = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 560),
    value: 1,
  );

  late double _from = widget.selectedIndex.toDouble();
  late double _to = widget.selectedIndex.toDouble();

  @override
  void didUpdateWidget(covariant AppTabBarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      // Start from wherever the drop is right now, so quick taps chain smoothly.
      _from = _visualIndex();
      _to = widget.selectedIndex.toDouble();
      _move.forward(from: 0);
    }
  }

  double _visualIndex() {
    final t = AppMotion.emphasized.transform(_move.value);
    return _from + (_to - _from) * t;
  }

  @override
  void dispose() {
    _move.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final count = widget.items.length;
    const radius = BorderRadius.all(Radius.circular(AppTabBarWidget.height / 2));

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
      child: SizedBox(
        height: AppTabBarWidget.height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.14),
                blurRadius: 28,
                offset: const Offset(0, 12),
                spreadRadius: -6,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: (widget.backgroundColor ?? scheme.surface).withValues(alpha: isDark ? 0.8 : 0.88),
                  borderRadius: radius,
                  border: Border.all(
                    color: scheme.onSurface.withValues(alpha: 0.06),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final itemWidth = constraints.maxWidth / count;

                    double centerOf(double index) {
                      final ltr = itemWidth * index + itemWidth / 2;
                      return isRtl ? constraints.maxWidth - ltr : ltr;
                    }

                    return AnimatedBuilder(
                      animation: _move,
                      builder: (context, _) {
                        final raw = _move.value;
                        // Leading edge leaves early, trailing edge lags: the drop stretches.
                        final lead = const Cubic(0.3, 0.0, 0.0, 1.0).transform(raw);
                        final trail = const Cubic(0.6, 0.0, 0.2, 1.0).transform(raw);
                        final fromC = centerOf(_from);
                        final toC = centerOf(_to);
                        final leadC = fromC + (toC - fromC) * lead;
                        final trailC = fromC + (toC - fromC) * trail;
                        const dropW = 56.0;
                        const dropH = 46.0;
                        final left = math.min(leadC, trailC) - dropW / 2;
                        final right = math.max(leadC, trailC) + dropW / 2;
                        // Squash a little while stretched, like a liquid.
                        final stretch = (((right - left) - dropW) / itemWidth).clamp(0.0, 1.0);
                        final h = dropH - 8 * stretch;

                        // Spark follows a parabola from the old tab to the new one.
                        final sparkT = AppMotion.calm.transform(raw);
                        final sparkX = fromC + (toC - fromC) * sparkT;
                        final sparkY = -20 * math.sin(math.pi * sparkT);
                        final sparkOpacity = (raw >= 1 || _from == _to) ? 0.0 : math.sin(math.pi * raw).clamp(0.0, 1.0);
                        final visual = _visualIndex();

                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Liquid drop
                            Positioned(
                              left: left,
                              width: right - left,
                              top: (AppTabBarWidget.height - h) / 2,
                              height: h,
                              child: AppAmbientLoop(
                                builder: (context, t, _) => DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(h / 2),
                                    gradient: AppIridescence.linear(t),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppIridescence.teal.withValues(alpha: 0.35),
                                        blurRadius: 14,
                                        offset: const Offset(0, 6),
                                        spreadRadius: -4,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            // Spark
                            if (sparkOpacity > 0)
                              Positioned(
                                left: sparkX - 3,
                                top: 8 + sparkY,
                                child: Opacity(
                                  opacity: sparkOpacity,
                                  child: Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppIridescence.copper,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppIridescence.copper.withValues(alpha: 0.6),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                            // Icons
                            Row(
                              children: [
                                for (var index = 0; index < count; ++index)
                                  Expanded(
                                    child: _TabIcon(
                                      item: widget.items[index],
                                      selection: (1 - (visual - index).abs()).clamp(0.0, 1.0),
                                      onTap: () {
                                        if (index != widget.selectedIndex) {
                                          HapticFeedback.selectionClick();
                                        }
                                        widget.onTap(
                                          widget.items[index].key,
                                          index,
                                        );
                                      },
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabIcon extends StatelessWidget {
  final AppTabBarItem item;

  /// How selected this icon looks right now, 0..1.
  final double selection;
  final VoidCallback onTap;

  const _TabIcon({
    required this.item,
    required this.selection,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final color = Color.lerp(
      scheme.onSurface.withValues(alpha: 0.45),
      Colors.white,
      selection,
    );
    final scale = 1 + 0.12 * AppMotion.settle.transform(selection);

    return Semantics(
      button: true,
      selected: selection > 0.5,
      label: item.text,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Transform.translate(
            offset: Offset(0, -1.5 * selection),
            child: Transform.scale(
              scale: scale,
              child: AppIconWidget(
                iconData: item.iconData,
                iconPath: item.iconPath,
                color: color,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppTabBarItem {
  final String key;
  final String? text;
  final IconData? iconData;
  final String? iconPath;

  AppTabBarItem({
    required this.key,
    this.text,
    this.iconData,
    this.iconPath,
  }) : assert(
          iconData == null || iconPath == null,
          'iconData and iconPath cannot be not null at the same time',
        );
}
