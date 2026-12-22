import 'dart:math' as math;

import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/motion/app_pressable.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/view_models/bird_view_model.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/l10n/providers/app_localization_provider.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// "Aurora" card for the bird of the day: a living iridescent surface with
/// slowly drifting feather barbs, and the bird's photo floating on it.
class BirdOfTheDayCardWidget extends ConsumerWidget {
  final BirdViewModel viewModel;

  const BirdOfTheDayCardWidget({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bird = viewModel.bird;
    final imageIsNull = bird.primaryImage == null;

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();
    final locale = localeKey.split('_').first;
    final colorName = bird.color?.name[locale]?.toString() ?? bird.color?.name.values.firstOrNull?.toString() ?? '';

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 14,
              ),
              const Gap(
                6,
              ),
              Flexible(
                child: AppTextWidget(
                  bird.isFoster ? '${context.localization.birdOfTheDay} · ${context.localization.foster}' : context.localization.birdOfTheDay,
                  textColor: Colors.white,
                  fontSize: AppDimensions.fontSize12,
                  fontWeight: FontWeight.w700,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
        const Gap(
          12,
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            bird.isFoster
                ? '${context.localization.cageNumber} ${bird.cageNumber ?? AppConstants.dashToken}'
                : (bird.ringNumber.isNotEmpty ? bird.ringNumber : AppConstants.dashToken),
            maxLines: 1,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontFamily: AppFonts.family,
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 12,
                ),
              ],
            ),
          ),
        ),
        if (colorName.isNotEmpty) ...[
          const Gap(
            6,
          ),
          AppTextWidget(
            colorName,
            textColor: Colors.white.withValues(alpha: 0.85),
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w500,
            maxLines: 1,
          ),
        ],
      ],
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.marginOrPadding16,
        AppDimensions.marginOrPadding04,
        AppDimensions.marginOrPadding16,
        AppDimensions.marginOrPadding16,
      ),
      child: AppPressable(
        child: GestureDetector(
          onTap: () async {
            await context.birdsToUpsertBird(
              id: bird.id,
              isFoster: bird.isFoster,
            );
          },
          child: AppAmbientLoop(
            period: const Duration(seconds: 14),
            child: details,
            builder: (context, t, details) {
              return Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: AppIridescence.linear(t),
                  boxShadow: [
                    BoxShadow(
                      color: AppIridescence.teal.withValues(alpha: 0.32),
                      blurRadius: 30,
                      offset: const Offset(0, 14),
                      spreadRadius: -10,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      // Drifting feather barbs
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _FeatherBarbsPainter(
                            t: t,
                          ),
                        ),
                      ),

                      // Floating photo
                      PositionedDirectional(
                        end: 18,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: Transform.translate(
                            offset: Offset(0, 5 * math.sin(t * 2 * math.pi * 3)),
                            child: Container(
                              width: 104,
                              height: 104,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.22),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  width: 1.2,
                                ),
                              ),
                              child: ClipOval(
                                child: ColoredBox(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  child: AppImageWidget(
                                    path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                                    width: 96,
                                    height: 96,
                                    fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Text
                      PositionedDirectional(
                        start: 20,
                        top: 16,
                        bottom: 16,
                        end: 140,
                        child: details!,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Fine curved lines like the barbs of a feather, slowly drifting, with a
/// few glints rising through them.
class _FeatherBarbsPainter extends CustomPainter {
  final double t;

  _FeatherBarbsPainter({
    required this.t,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final shift = math.sin(t * 2 * math.pi) * 18;
    for (var i = 0; i < 22; i++) {
      final p = i / 22;
      final x0 = size.width * (p * 1.4 - 0.2) + shift;
      final path = Path()
        ..moveTo(x0, size.height + 10)
        ..quadraticBezierTo(
          x0 + 40 + 20 * math.sin(t * 2 * math.pi + p * 6),
          size.height * 0.45,
          x0 + 110,
          -10,
        );
      paint.color = Colors.white.withValues(alpha: 0.05 + 0.05 * math.sin(p * math.pi));
      canvas.drawPath(path, paint);
    }

    final glint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < 9; i++) {
      final seed = i * 0.618;
      final x = ((seed * 7.3) % 1) * size.width;
      final phase = (t + seed) % 1;
      final y = size.height - phase * (size.height + 20);
      glint.color = Colors.white.withValues(alpha: 0.2 * math.sin(phase * math.pi));
      canvas.drawCircle(Offset(x, y), 1.4 + (i % 3) * 0.8, glint);
    }
  }

  @override
  bool shouldRepaint(covariant _FeatherBarbsPainter oldDelegate) => oldDelegate.t != t;
}
