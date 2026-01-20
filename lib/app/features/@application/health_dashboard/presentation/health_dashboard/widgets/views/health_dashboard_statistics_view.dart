import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HealthDashboardStatisticsView extends ConsumerWidget {
  const HealthDashboardStatisticsView({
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

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Total Birds Statistic section
          _StatCardWidget(
            title: context.localization.totalBirds,
            value: statistics.totalBirds.toString(),
            icon: Icons.favorite,
            color: AppColors.blue,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Total Vaccinations Statistic section
          _StatCardWidget(
            title: context.localization.totalVaccinations,
            value: statistics.totalVaccines.toString(),
            icon: Icons.vaccines,
            color: AppColors.green07,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Total Preventions Statistic section
          _StatCardWidget(
            title: context.localization.totalPrevention,
            value: statistics.totalPreventions.toString(),
            icon: Icons.shield,
            color: AppColors.successLight,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Active Diseases Statistic section
          _StatCardWidget(
            title: context.localization.activeDiseases,
            value: statistics.activeDiseases.toString(),
            icon: Icons.coronavirus,
            color: AppColors.yellow01,
            isDarkText: true,
          ),
        ],
      ),
    );
  }
}

class _StatCardWidget extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool isDarkText;

  const _StatCardWidget({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.isDarkText = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      width: double.infinity,
      color: color,
      borderRadius: AppDimensions.radius12,
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Info section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              AppTextWidget(
                title,
                fontSize: AppDimensions.fontSize14,
                textColor: isDarkText
                    ? AppColors.black00.applyOpacity(
                        value: 0.7,
                      )
                    : AppColors.white01.applyOpacity(
                        value: 0.8,
                      ),
              ),

              // Space
              Gap(
                AppDimensions.marginOrPadding04,
              ),

              // Value
              AppTextWidget(
                value,
                fontSize: AppDimensions.fontSize24,
                fontWeight: FontWeight.bold,
                textColor: isDarkText ? AppColors.black00 : AppColors.white01,
              ),
            ],
          ),

          // Icon section
          AppContainerWidget(
            color: AppColors.white01.applyOpacity(
              value: 0.2,
            ),
            borderRadius: AppDimensions.radius08,
            padding: EdgeInsets.all(
              AppDimensions.marginOrPadding08,
            ),
            child: AppIconWidget(
              iconData: icon,
              color: isDarkText ? AppColors.black00 : AppColors.white01,
              size: AppDimensions.iconSize24,
            ),
          ),
        ],
      ),
    );
  }
}
