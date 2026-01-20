import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/routing/health_dashboard_routing.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class HealthDashboardListView extends ConsumerWidget {
  const HealthDashboardListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Upcoming vaccines section
          _Section(
            title: context.localization.upcomingVaccines,
            viewAllOnPressed: () {
              context.healthDashboardToVaccines();
            },
            child: const _EmptyStateCard(
              message: "No upcoming vaccines", // TODO: Localization
            ),
          ),

          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Upcoming preventions section
          _Section(
            title: context.localization.upcomingPreventiveCare,
            viewAllOnPressed: () {
              context.healthDashboardToPreventions();
            },
            child: const _EmptyStateCard(
              message: "No upcoming preventions", // TODO: Localization
            ),
          ),

          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Active Diseases section
          _Section(
            title: context.localization.activeDiseases,
            viewAllOnPressed: () {
              context.healthDashboardToDiseases();
            },
            child: const _EmptyStateCard(
              message: "No active diseases or cures", // TODO: Localization
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final VoidCallback viewAllOnPressed;
  final Widget child;

  const _Section({
    required this.title,
    required this.viewAllOnPressed,
    required this.child,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title
            AppTextWidget(
              title,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.bold,
              textColor: const Color(
                0xFF1E2630,
              ),
            ),

            // View All Button
            AppContainerWidget(
              onTap: viewAllOnPressed,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.marginOrPadding12,
                vertical: AppDimensions.marginOrPadding06,
              ),
              color: Colors.transparent,
              borderRadius: AppDimensions.radius08,
              border: Border.all(
                color: const Color(
                  0xFF5D9CEC,
                ),
              ),
              child: AppTextWidget(
                context.localization.viewAll,
                fontSize: AppDimensions.fontSize12,
                textColor: const Color(
                  0xFF5D9CEC,
                ),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Section Content
        child,
      ],
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  final String message;

  const _EmptyStateCard({
    required this.message,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      width: double.infinity,
      color: Colors.white,
      borderRadius: AppDimensions.radius12,
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding24,
      ),
      border: Border.all(
        color: context.theme.dividerColor.applyOpacity(
          value: 0.5,
        ),
      ),
      child: Center(
        child: AppTextWidget(
          message,
          textColor: Colors.grey,
          fontSize: AppDimensions.fontSize14,
        ),
      ),
    );
  }
}
