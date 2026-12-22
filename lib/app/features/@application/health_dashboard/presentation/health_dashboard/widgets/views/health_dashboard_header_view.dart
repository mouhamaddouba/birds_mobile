import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:birds_mobile/app/core/motion/app_feather_barbs_painter.dart';
import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HealthDashboardHeaderView extends ConsumerWidget {
  const HealthDashboardHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final statistics = ref.watch(
      healthDashboardControllerProvider.select(
        (s) => s.statistics,
      ),
    );

    final tiles = [
      _HealthTileData(
        icon: Icons.favorite_rounded,
        count: statistics.totalBirds,
        label: context.localization.totalBirds.replaceAll('Total ', ''),
      ),
      _HealthTileData(
        icon: Icons.vaccines_rounded,
        count: statistics.totalVaccines,
        label: context.localization.vaccines,
      ),
      _HealthTileData(
        icon: Icons.shield_rounded,
        count: statistics.totalPreventions,
        label: context.localization.preventions,
      ),
      _HealthTileData(
        icon: Icons.coronavirus_rounded,
        count: statistics.activeDiseases,
        label: context.localization.activeDiseases,
        alert: statistics.activeDiseases > 0,
      ),
    ];

    return AppAmbientLoop(
      period: const Duration(seconds: 16),
      builder: (context, t, child) => Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppIridescence.linear(t),
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(32),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(32),
          ),
          child: CustomPaint(
            painter: AppFeatherBarbsPainter(
              t: t,
            ),
            child: child,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(
              MediaQuery.of(context).padding.top + AppDimensions.marginOrPadding10,
            ),

            // Title
            AppTextWidget(
              context.localization.healthManagement,
              fontSize: AppDimensions.fontSize26,
              fontWeight: FontWeight.w800,
              textColor: Colors.white,
            ),

            Gap(
              AppDimensions.marginOrPadding04,
            ),

            // Subtitle
            AppTextWidget(
              context.localization.healthTrackingSubtitle,
              fontSize: AppDimensions.fontSize14,
              textColor: Colors.white.applyOpacity(
                value: 0.85,
              ),
              maxLines: 2,
            ),

            Gap(
              AppDimensions.marginOrPadding20,
            ),

            // 2 x 2 glass tiles
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.1,
              children: [
                for (var i = 0; i < tiles.length; i++)
                  AppEntrance(
                    index: i,
                    tilt: false,
                    child: _HealthTile(
                      data: tiles[i],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthTileData {
  final IconData icon;
  final int count;
  final String label;
  final bool alert;

  const _HealthTileData({
    required this.icon,
    required this.count,
    required this.label,
    this.alert = false,
  });
}

class _HealthTile extends StatelessWidget {
  final _HealthTileData data;

  const _HealthTile({
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: data.alert ? 0.24 : 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: data.alert ? 0.5 : 0.24),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.2),
            ),
            child: Icon(
              data.icon,
              color: data.alert ? const Color(0xFFFFD2C2) : Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(
                    begin: 0,
                    end: data.count.toDouble(),
                  ),
                  duration: const Duration(milliseconds: 900),
                  curve: AppMotion.emphasized,
                  builder: (context, value, _) => AppTextWidget(
                    '${value.round()}',
                    textColor: Colors.white,
                    fontSize: AppDimensions.fontSize20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                AppTextWidget(
                  data.label,
                  textColor: Colors.white.withValues(alpha: 0.85),
                  fontSize: AppDimensions.fontSize12,
                  fontWeight: FontWeight.w500,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
