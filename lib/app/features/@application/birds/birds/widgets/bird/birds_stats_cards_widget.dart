import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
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
          (bird) => bird.bird.status == 'Healthy' && bird.bird.sex.isNotEmpty,
        )
        .length;
    final healthMonitored = viewModels
        .where(
          (bird) => bird.bird.status == 'Healthy',
        )
        .length;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Total Birds Card
          _StatCard(
            icon: Icons.pets,
            iconColor: context.theme.primaryColor,
            gradientColors: [
              context.theme.primaryColor.withValues(alpha: 0.1),
              context.theme.primaryColor.withValues(alpha: 0.05),
            ],
            count: totalBirds,
            label: context.localization.theBirds,
          ),

          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Breeding Ready and Health Monitored Row
          Row(
            children: [
              // Breeding Ready Card
              Expanded(
                child: _StatCard(
                  icon: Icons.favorite,
                  iconColor: Colors.pink,
                  gradientColors: [
                    Colors.pink.withValues(alpha: 0.1),
                    Colors.pink.withValues(alpha: 0.05),
                  ],
                  count: breedingReady,
                  label: 'Breeding Ready',
                  isSmall: true,
                ),
              ),

              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Health Monitored Card
              Expanded(
                child: _StatCard(
                  icon: Icons.health_and_safety,
                  iconColor: Colors.green,
                  gradientColors: [
                    Colors.green.withValues(alpha: 0.1),
                    Colors.green.withValues(alpha: 0.05),
                  ],
                  count: healthMonitored,
                  label: 'Health Monitored',
                  isSmall: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Individual stat card widget
class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final List<Color> gradientColors;
  final int count;
  final String label;
  final bool isSmall;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.gradientColors,
    required this.count,
    required this.label,
    this.isSmall = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      padding: EdgeInsets.all(
        isSmall ? AppDimensions.marginOrPadding12 : AppDimensions.marginOrPadding16,
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              padding: EdgeInsets.all(
                isSmall ? AppDimensions.marginOrPadding08 : AppDimensions.marginOrPadding12,
              ),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius08,
                ),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: isSmall ? AppDimensions.iconSize24 : AppDimensions.iconSize32,
              ),
            ),

            const Gap(
              AppDimensions.marginOrPadding12,
            ),

            // Count and Label
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextWidget(
                    '$count',
                    textColor: context.theme.colorScheme.onSurface,
                    fontSize: isSmall ? AppDimensions.fontSize20 : AppDimensions.fontSize24,
                    fontWeight: FontWeight.bold,
                  ),
                  const Gap(
                    AppDimensions.marginOrPadding04,
                  ),
                  AppTextWidget(
                    label,
                    textColor: context.theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: isSmall ? AppDimensions.fontSize12 : AppDimensions.fontSize14,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
