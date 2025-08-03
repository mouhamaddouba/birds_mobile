import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/routing/health_dashboard_routing.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../../core/values/app_colors.dart';

class HealthDashboardListView extends ConsumerWidget {
  const HealthDashboardListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          // Upcoming vaccines
          EmptyList(
            title: context.localization.upcomingVaccines,
            message: context.localization.noFound,
            onPressed: () {
              context.healthDashboardToVaccines();
            },
          ),

          // Upcoming preventive care
          EmptyList(
            title: context.localization.upcomingPreventiveCare,
            message: context.localization.noFound,
            onPressed: () {
              context.healthDashboardToPreventions();
            },
          ),

          // Upcoming active diseases
          EmptyList(
            title: context.localization.activeDiseases,
            message: context.localization.noFound,
            onPressed: () {
              context.healthDashboardToDiseases();
            },
          ),
        ],
      ),
    );
  }
}

class EmptyList extends StatelessWidget {
  final String title;
  final String message;
  final String? additionalInfo;
  final void Function()? onPressed;

  const EmptyList({
    super.key,
    required this.title,
    required this.message,
    this.additionalInfo,
    required this.onPressed,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.marginOrPadding16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppTextWidget(
                  title,
                  fontSize: AppDimensions.fontSize16,
                  fontWeight: FontWeight.bold,
                ),

                //
                Spacer(),

                //
                ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radius08,
                      ),
                    ),
                  ),
                  child: AppTextWidget(
                    context.localization.viewAll,
                    textColor: context.theme.colorScheme.onPrimary,
                  ),
                ),
              ],
            ),

            //
            Gap(
              AppDimensions.marginOrPadding16,
            ),

            //
            // AppTextWidget(
            //   message,
            // ),

            //
            if (additionalInfo != null)
              Padding(
                padding: const EdgeInsets.only(
                  top: AppDimensions.marginOrPadding08,
                ),
                child: AppTextWidget(
                  additionalInfo ?? '',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
