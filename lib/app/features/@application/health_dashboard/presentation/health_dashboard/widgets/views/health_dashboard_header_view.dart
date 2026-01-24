import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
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

    return AppContainerWidget(
      width: double.infinity,
      color: Colors.transparent,
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(
              0xFF8B2D26,
            ), // Dark Red/Brown
            const Color(
              0xFFA6392D,
            ), // Lighter Red
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(
            AppDimensions.radius20,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Space
          Gap(
            MediaQuery.of(context).padding.top + AppDimensions.marginOrPadding10,
          ),

          // Title
          AppTextWidget(
            context.localization.healthManagement,
            fontSize: AppDimensions.fontSize24,
            fontWeight: FontWeight.bold,
            textColor: Colors.white,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Subtitle
          AppTextWidget(
            context.localization.healthTrackingSubtitle,
            fontSize: AppDimensions.fontSize14,
            textColor: Colors.white.applyOpacity(
              value: 0.9,
            ),
            maxLines: 2,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Total Birds Capsule
          _getCapsuleWidget(
            icon: Icons.favorite,
            label: "${statistics.totalBirds} ${context.localization.totalBirds.replaceAll('Total ', '')}",
            color: Colors.redAccent.applyOpacity(
              value: 0.2,
            ),
            textColor: Colors.white,
          ),

          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Total Vaccines Capsule
          _getCapsuleWidget(
            icon: Icons.vaccines,
            label: "${statistics.totalVaccines} ${context.localization.vaccines}",
            color: Colors.white.applyOpacity(
              value: 0.2,
            ),
            textColor: Colors.white,
          ),

          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Total Preventions Capsule
          _getCapsuleWidget(
            icon: Icons.shield,
            label: "${statistics.totalPreventions} ${context.localization.preventions}",
            color: Colors.white.applyOpacity(
              value: 0.2,
            ),
            textColor: Colors.white,
          ),

          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Active Diseases Capsule
          _getCapsuleWidget(
            icon: Icons.coronavirus,
            label: "${statistics.activeDiseases} ${context.localization.activeDiseases}",
            color: Colors.white.applyOpacity(
              value: 0.2,
            ),
            textColor: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _getCapsuleWidget({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
  }) {
    return AppContainerWidget(
      width: double.infinity,
      color: color,
      borderRadius: AppDimensions.radius20,
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.marginOrPadding12,
        horizontal: AppDimensions.marginOrPadding16,
      ),
      border: Border.all(
        color: Colors.white.applyOpacity(
          value: 0.2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          AppIconWidget(
            iconData: icon,
            color: textColor,
            size: AppDimensions.iconSize20,
          ),

          Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Label
          AppTextWidget(
            label,
            textColor: textColor,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
