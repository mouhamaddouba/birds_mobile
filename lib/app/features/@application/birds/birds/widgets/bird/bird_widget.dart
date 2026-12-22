import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/bird/bird_menu_widget.dart';
import 'package:birds_mobile/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'dart:math' as math;

import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/gender_enum.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../birds_upsert/providers/bird_upsert_health_status_enum_translation_provider.dart';
import '../../../core/enum/health_status_enum.dart';
import '../../providers/birds_controller_provider.dart';

class BirdWidget extends HookConsumerWidget {
  final int index;

  const BirdWidget({
    super.key,
    required this.index,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    final viewModels = ref.watch(
      birdsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final bird = viewModel.bird;
    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    return AppRippleWidget(
      onTap: () async {
        await context.birdsToUpsertBird(
          id: bird.id,
          isFoster: isFoster ? true : false,
        );

        final controller = ref.read(
          birdsControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            message,
            dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      onLongPress: () async {
        showModalBottomSheet(
          context: context,
          builder: (
            context,
          ) {
            return GeneralOperationSheetView(
              withDelete: true,
              onDelete: () {
                final controller = ref.read(
                  birdsControllerProvider.notifier,
                );

                controller.delete(
                  id: bird.id,
                  onFailure: (
                    message,
                    dialogTypeEnum,
                  ) async {
                    context.showAlertDialog(
                      message: message,
                      dialogTypeEnum: dialogTypeEnum,
                    );
                  },
                );

                context.pop();
              },
            );
          },
        );
      },
      borderRadius: BorderRadius.circular(
        22,
      ),
      child: _BirdCard(
        index: index,
        bird: bird,
        locale: locale,
        statusText: ref.watch(
          birdUpsertHealthStatusTranslationProvider(
            bird.status,
          ),
        ),
      ),
    );
  }
}

/// "Leg ring" card: the ring number is set like the band on a bird's leg,
/// the photo sits in a porthole framed by a status arc, and colour,
/// markings and patterns read as quiet tags.
class _BirdCard extends StatelessWidget {
  final int index;
  final Bird bird;
  final String locale;
  final String statusText;

  const _BirdCard({
    required this.index,
    required this.bird,
    required this.locale,
    required this.statusText,
  });

  Color get _statusColor {
    if (bird.status == HealthStatusEnum.sick.key) {
      return const Color(0xFFD9643A);
    }
    if (bird.status == HealthStatusEnum.dead.key) {
      return const Color(0xFF8A817A);
    }
    if (bird.status == HealthStatusEnum.sold.key) {
      return AppIridescence.violet;
    }
    return AppIridescence.jade;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final gender = GenderEnum.fromKey(bird.sex);
    final colorName = bird.color?.name[locale]?.toString() ?? bird.color?.name.values.firstOrNull?.toString() ?? '';
    final tags = <String>[
      if (colorName.isNotEmpty) colorName,
      if (!bird.isFoster) ...bird.markings.map((e) => e.name[locale] ?? e.name.values.firstOrNull ?? ''),
      if (!bird.isFoster) ...bird.patterns.map((e) => e.name[locale] ?? e.name.values.firstOrNull ?? ''),
    ].where((e) => e.isNotEmpty).toList();
    final imageIsNull = bird.primaryImage == null;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: scheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B2F22).withValues(alpha: isDark ? 0.0 : 0.07),
            blurRadius: 24,
            offset: const Offset(0, 10),
            spreadRadius: -8,
          ),
        ],
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 6, 14),
      child: Row(
        children: [
          // Porthole photo with status arc
          SizedBox(
            width: 76,
            height: 76,
            child: CustomPaint(
              painter: _StatusArcPainter(
                color: _statusColor,
                track: scheme.onSurface.withValues(alpha: 0.06),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: ClipOval(
                  child: ColoredBox(
                    color: scheme.primary.withValues(alpha: 0.08),
                    child: AppImageWidget(
                      path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                      width: 64,
                      height: 64,
                      fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    // Leg ring
                    Flexible(
                      child: _LegRing(
                        text: bird.isFoster
                            ? '${context.localization.cageNumber} ${bird.cageNumber ?? AppConstants.dashToken}'
                            : (bird.ringNumber.isNotEmpty ? bird.ringNumber : AppConstants.dashToken),
                      ),
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    if (gender != GenderEnum.none)
                      Icon(
                        gender == GenderEnum.cock ? Icons.male_rounded : Icons.female_rounded,
                        size: 18,
                        color: gender == GenderEnum.cock ? const Color(0xFF3D7BB8) : const Color(0xFFC0567A),
                      ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),

                // Tags
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final tag in tags.take(4))
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.onSurface.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: AppTextWidget(
                          tag,
                          fontSize: AppDimensions.fontSize12,
                          fontWeight: FontWeight.w500,
                          textColor: scheme.onSurface.withValues(alpha: 0.72),
                          maxLines: 1,
                        ),
                      ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),

                // Year / foster + status
                Row(
                  children: [
                    if (bird.isFoster)
                      AppTextWidget(
                        context.localization.foster,
                        textColor: AppIridescence.violet,
                        fontSize: AppDimensions.fontSize12,
                        fontWeight: FontWeight.w700,
                      )
                    else
                      AppTextWidget(
                        bird.hatchYear.toString(),
                        textColor: scheme.onSurface.withValues(alpha: 0.5),
                        fontSize: AppDimensions.fontSize14,
                        fontWeight: FontWeight.w500,
                      ),
                    const SizedBox(
                      width: 10,
                    ),
                    _GlowDot(
                      color: _statusColor,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Flexible(
                      child: AppTextWidget(
                        statusText,
                        textColor: _statusColor,
                        fontSize: AppDimensions.fontSize12,
                        fontWeight: FontWeight.w700,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Menu
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: BirdMenuWidget(
              index: index,
            ),
          ),
        ],
      ),
    );
  }
}

/// The ring number styled as a leg band: a capsule with a thin iridescent
/// edge and tabular figures.
class _LegRing extends StatelessWidget {
  final String text;

  const _LegRing({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(1.4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            AppIridescence.teal,
            AppIridescence.violet,
            AppIridescence.copper,
          ],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 3,
        ),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontFamily: AppFonts.family,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
            color: scheme.onSurface,
            fontFeatures: const [
              FontFeature.tabularFigures(),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlowDot extends StatelessWidget {
  final Color color;

  const _GlowDot({
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.55),
            blurRadius: 6,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}

class _StatusArcPainter extends CustomPainter {
  final Color color;
  final Color track;

  _StatusArcPainter({
    required this.color,
    required this.track,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(1.5);
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..color = track;
    canvas.drawArc(arcRect, 0, math.pi * 2, false, trackPaint);

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        transform: const GradientRotation(-math.pi / 2),
        colors: [
          color.withValues(alpha: 0.15),
          color,
          color,
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(rect);
    canvas.drawArc(arcRect, -math.pi / 2, math.pi * 1.4, false, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _StatusArcPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.track != track;
}
