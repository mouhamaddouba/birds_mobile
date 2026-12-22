import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/health_status_enum.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'dart:math' as math;

import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Widget displaying bird statistics in attractive cards
class BirdsStatsCardsWidget extends ConsumerWidget {
  const BirdsStatsCardsWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      birdsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    // Calculate stats
    final totalBirds = viewModels.length;
    final breedingReady = viewModels
        .where(
          (bird) => bird.bird.status == HealthStatusEnum.healthy.key && bird.bird.sex.isNotEmpty,
        )
        .length;
    final healthMonitored = viewModels
        .where(
          (bird) => bird.bird.status == HealthStatusEnum.healthy.key,
        )
        .length;

    final scheme = context.theme.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.marginOrPadding16,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 8,
        ),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: scheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF3B2F22).withValues(alpha: isDark ? 0 : 0.06),
              blurRadius: 24,
              offset: const Offset(0, 10),
              spreadRadius: -8,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: _StatOrb(
                count: totalBirds,
                total: totalBirds,
                label: context.localization.theBirds,
                icon: Icons.pets_rounded,
                color: AppIridescence.teal,
                iridescent: true,
              ),
            ),
            _divider(context),
            Expanded(
              child: _StatOrb(
                count: breedingReady,
                total: totalBirds,
                label: context.localization.breedingReady,
                icon: Icons.favorite_rounded,
                color: const Color(0xFFC0567A),
              ),
            ),
            _divider(context),
            Expanded(
              child: _StatOrb(
                count: healthMonitored,
                total: totalBirds,
                label: context.localization.healthMonitored,
                icon: Icons.health_and_safety_rounded,
                color: AppIridescence.jade,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider(BuildContext context) => Container(
        width: 1,
        height: 54,
        color: context.theme.colorScheme.onSurface.withValues(alpha: 0.06),
      );
}

/// A ring that fills up to count/total while the number counts up.
class _StatOrb extends StatelessWidget {
  final int count;
  final int total;
  final String label;
  final IconData icon;
  final Color color;
  final bool iridescent;

  const _StatOrb({
    required this.count,
    required this.total,
    required this.label,
    required this.icon,
    required this.color,
    this.iridescent = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = context.theme.colorScheme;
    final ratio = total == 0 ? 0.0 : count / total;

    return TweenAnimationBuilder<double>(
      tween: Tween(
        begin: 0,
        end: 1,
      ),
      duration: const Duration(milliseconds: 1100),
      curve: AppMotion.emphasized,
      builder: (context, t, _) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 62,
              height: 62,
              child: CustomPaint(
                painter: _OrbPainter(
                  progress: ratio * t,
                  color: color,
                  track: scheme.onSurface.withValues(alpha: 0.07),
                  iridescent: iridescent,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icon,
                        size: 14,
                        color: color.withValues(alpha: 0.8),
                      ),
                      AppTextWidget(
                        '${(count * t).round()}',
                        textColor: scheme.onSurface,
                        fontSize: AppDimensions.fontSize18,
                        fontWeight: FontWeight.w800,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Gap(
              10,
            ),
            AppTextWidget(
              label,
              textColor: scheme.onSurface.applyOpacity(
                value: 0.6,
              ),
              fontSize: AppDimensions.fontSize12,
              fontWeight: FontWeight.w500,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}

class _OrbPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color track;
  final bool iridescent;

  _OrbPainter({
    required this.progress,
    required this.color,
    required this.track,
    required this.iridescent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(3);
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = track,
    );
    if (progress <= 0) {
      return;
    }
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          transform: const GradientRotation(-math.pi / 2),
          colors: iridescent
              ? const [
                  AppIridescence.teal,
                  AppIridescence.jade,
                  AppIridescence.violet,
                  AppIridescence.copper,
                ]
              : [
                  color.withValues(alpha: 0.5),
                  color,
                ],
        ).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(covariant _OrbPainter oldDelegate) => oldDelegate.progress != progress || oldDelegate.color != color;
}
