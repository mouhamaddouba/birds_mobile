import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../providers/health_dashboard_controller_provider.dart';

class HealthDashboardStatisticsView extends ConsumerWidget {
  const HealthDashboardStatisticsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final statistics = ref.read(healthDashboardControllerProvider).statistics;

    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding10,
      ),
      scrollDirection: Axis.horizontal,
      child: Wrap(
        direction: Axis.horizontal,
        spacing: AppDimensions.marginOrPadding10,
        children: [
          // Total Birds
          StatisticCard(
            title: context.localization.totalBirds,
            value: statistics.totalBirds.toString(),
            color: Colors.blue,
            icon: Icons.pets,
          ),

          // Total Vaccinations
          StatisticCard(
            title: context.localization.totalVaccinations,
            value: statistics.totalVaccines.toString(),
            color: Colors.green,
            icon: Icons.vaccines,
          ),

          // Total Prevention
          StatisticCard(
            title: context.localization.totalPrevention,
            value: statistics.totalPreventions.toString(),
            color: Colors.cyan,
            icon: Icons.shield,
          ),

          // Active Diseases
          StatisticCard(
            title: context.localization.activeDiseases,
            value: statistics.activeDiseases.toString(),
            color: Colors.orange,
            icon: Icons.warning_amber_outlined,
          ),
        ],
      ),
    );
  }
}

class StatisticCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const StatisticCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppIconWidget(
            iconData: icon,
            color: Colors.white,
            size: AppDimensions.iconSize32,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding08,
          ),

          //
          AppTextWidget(
            title,
            textColor: Colors.white,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.bold,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding08,
          ),

          AppTextWidget(
            value,
            textColor: Colors.white,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
