import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_list_view.dart';
import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_quick_actions_view.dart';
import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_statistics_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/app_dimensions.dart';

class HealthDashboardContent extends ConsumerWidget {
  const HealthDashboardContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      healthDashboardControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return AppProgressWidget();
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Statistics
          HealthDashboardStatisticsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // QuickActions
          HealthDashboardQuickActionsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // List
          HealthDashboardListView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),
        ],
      ),
    );
  }
}
