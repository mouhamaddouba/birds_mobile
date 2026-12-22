import 'dart:ui';

import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/motion/app_motion.dart';
import 'package:birds_mobile/app/core/motion/app_pressable.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/gender_enum.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/health_status_enum.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/spotlight_controller_provider.dart';

/// Quick find overlay. The screen behind blurs in step with the route's
/// animation, the field drops in with a soft bounce, and results drift in
/// one after another, with the typed part of each ring number lit up.
class SpotlightPage extends ConsumerWidget {
  final Animation<double> animation;

  const SpotlightPage({
    super.key,
    required this.animation,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDark = context.theme.brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final t = AppMotion.emphasized.transform(animation.value);
        return Stack(
          children: [
            // Blurred, dimmed backdrop: tap to close
            Positioned.fill(
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 18 * t,
                    sigmaY: 18 * t,
                  ),
                  child: ColoredBox(
                    color: (isDark ? Colors.black : const Color(0xFF1C1A17)).withValues(alpha: 0.32 * t),
                  ),
                ),
              ),
            ),
            Opacity(
              opacity: t.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, -40 * (1 - AppMotion.settle.transform(animation.value))),
                child: child,
              ),
            ),
          ],
        );
      },
      child: const SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: _SpotlightPanel(),
        ),
      ),
    );
  }
}

class _SpotlightPanel extends ConsumerWidget {
  const _SpotlightPanel();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;
    final state = ref.watch(
      spotlightControllerProvider,
    );

    return Material(
      type: MaterialType.transparency,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Search field
          Container(
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 30,
                  offset: const Offset(0, 14),
                  spreadRadius: -10,
                ),
              ],
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 8, 4),
            child: Row(
              children: [
                ShaderMask(
                  shaderCallback: (rect) => AppIridescence.linear(0.2).createShader(rect),
                  blendMode: BlendMode.srcATop,
                  child: const Icon(
                    Icons.search_rounded,
                    size: 26,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: TextField(
                    autofocus: true,
                    textInputAction: TextInputAction.search,
                    textCapitalization: TextCapitalization.characters,
                    style: TextStyle(
                      fontFamily: AppFonts.family,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      hintText: context.localization.spotlightHint,
                      hintStyle: TextStyle(
                        fontFamily: AppFonts.family,
                        color: scheme.onSurface.withValues(alpha: 0.35),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onChanged: (value) {
                      ref
                          .read(
                            spotlightControllerProvider.notifier,
                          )
                          .onQueryChanged(
                            value: value,
                          );
                    },
                  ),
                ),
                AnimatedSwitcher(
                  duration: AppMotion.quick,
                  child: state.isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        )
                      : IconButton(
                          icon: Icon(
                            Icons.close_rounded,
                            color: scheme.onSurface.withValues(alpha: 0.5),
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          // Results
          Flexible(
            child: AnimatedSize(
              duration: AppMotion.medium,
              curve: AppMotion.emphasized,
              alignment: Alignment.topCenter,
              child: _Results(
                query: state.query,
                isLoading: state.isLoading,
                results: state.results,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Results extends StatelessWidget {
  final String query;
  final bool isLoading;
  final List<Bird> results;

  const _Results({
    required this.query,
    required this.isLoading,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;

    Widget hint(String text, IconData icon) => Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 22,
            horizontal: 16,
          ),
          decoration: BoxDecoration(
            color: scheme.surface.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: scheme.primary.withValues(alpha: 0.6),
                size: 28,
              ),
              const SizedBox(
                height: 8,
              ),
              AppTextWidget(
                text,
                textColor: scheme.onSurface.withValues(alpha: 0.6),
                fontSize: AppDimensions.fontSize14,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );

    if (query.isEmpty) {
      return hint(
        context.localization.spotlightEmpty,
        Icons.radio_button_unchecked_rounded,
      );
    }

    if (results.isEmpty) {
      if (isLoading) {
        return const SizedBox.shrink();
      }
      return hint(
        context.localization.spotlightNoResults,
        Icons.search_off_rounded,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(
          vertical: 6,
        ),
        itemCount: results.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          indent: 16,
          endIndent: 16,
          color: scheme.onSurface.withValues(alpha: 0.05),
        ),
        itemBuilder: (context, index) => AppEntrance(
          key: ValueKey('${results[index].id}-$query'),
          index: index,
          offsetY: 12,
          tilt: false,
          child: _ResultRow(
            bird: results[index],
            query: query,
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final Bird bird;
  final String query;

  const _ResultRow({
    required this.bird,
    required this.query,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final gender = GenderEnum.fromKey(bird.sex);
    final colorName = bird.color?.name[locale] ?? bird.color?.name.values.firstOrNull ?? '';
    final statusColor = bird.status == HealthStatusEnum.sick.key
        ? const Color(0xFFD9643A)
        : bird.status == HealthStatusEnum.dead.key
            ? const Color(0xFF8A817A)
            : AppIridescence.jade;

    return AppPressable(
      child: InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
          final navigator = Navigator.of(context);
          navigator.pop();
          context.birdsToUpsertBird(
            id: bird.id,
            isFoster: bird.isFoster,
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: statusColor,
                  boxShadow: [
                    BoxShadow(
                      color: statusColor.withValues(alpha: 0.5),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _HighlightedRing(
                        text: bird.ringNumber.isNotEmpty ? bird.ringNumber : '${bird.cageNumber ?? '-'}',
                        query: query,
                      ),
                    ),
                    if (colorName.isNotEmpty)
                      AppTextWidget(
                        bird.isFoster
                            ? '$colorName · ${context.localization.foster}'
                            : '$colorName · ${bird.hatchYear}',
                        textColor: scheme.onSurface.withValues(alpha: 0.55),
                        fontSize: AppDimensions.fontSize12,
                        maxLines: 1,
                      ),
                  ],
                ),
              ),
              if (gender != GenderEnum.none)
                Icon(
                  gender == GenderEnum.cock ? Icons.male_rounded : Icons.female_rounded,
                  size: 18,
                  color: gender == GenderEnum.cock ? const Color(0xFF3D7BB8) : const Color(0xFFC0567A),
                ),
              const SizedBox(
                width: 6,
              ),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                color: scheme.onSurface.withValues(alpha: 0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ring number with the typed part lit in plumage colours.
class _HighlightedRing extends StatelessWidget {
  final String text;
  final String query;

  const _HighlightedRing({
    required this.text,
    required this.query,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final base = TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
      color: scheme.onSurface,
    );
    final start = query.isEmpty ? -1 : text.toLowerCase().indexOf(query.toLowerCase());

    if (start < 0) {
      return Text(
        text,
        textDirection: TextDirection.ltr,
        style: base,
      );
    }

    final end = start + query.length;
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(
            text: text.substring(0, start),
          ),
          TextSpan(
            text: text.substring(start, end),
            style: base.copyWith(
              color: AppIridescence.teal,
              fontWeight: FontWeight.w900,
              background: Paint()..color = AppIridescence.jade.withValues(alpha: 0.14),
            ),
          ),
          TextSpan(
            text: text.substring(end),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
    );
  }
}
