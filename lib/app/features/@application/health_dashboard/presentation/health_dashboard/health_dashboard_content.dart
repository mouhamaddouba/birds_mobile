import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_header_view.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_filter_view.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_list_view.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_quick_actions_view.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/widgets/views/health_dashboard_statistics_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HealthDashboardContent extends ConsumerWidget {
  const HealthDashboardContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dashboard Header
          const HealthDashboardHeaderView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Filter
          const HealthDashboardFilterView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Statistics section
          // const HealthDashboardStatisticsView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding20,
          // ),

          // Quick Actions section
          const HealthDashboardQuickActionsView(),

          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Task lists section
          const HealthDashboardListView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding40,
          ),
        ],
      ),
    );
  }
}
