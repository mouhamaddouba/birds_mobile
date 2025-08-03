import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/routing/health_dashboard_routing.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HealthDashboardQuickActionsView extends ConsumerWidget {
  const HealthDashboardQuickActionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding10,
      ),
      scrollDirection: Axis.horizontal,
      child: Wrap(
        spacing: AppDimensions.marginOrPadding10,
        children: [
          // Add Vaccination Record
          QuickAction(
            text: context.localization.addVaccinationRecord,
            icon: Icons.vaccines,
            color: Colors.green,
            onPressed: () {
              final state = ref.read(
                healthDashboardControllerProvider,
              );

              context.healthDashboardToVaccineUpsert(
                vaccine: null,
                vaccineTypes: state.upcomingVaccines
                    .map(
                      (e) => e.vaccineType,
                    )
                    .toList(),
              );
            },
          ),

          // Add Prevention Record
          QuickAction(
            text: context.localization.addPreventionRecord,
            icon: Icons.shield,
            color: Colors.cyan,
            onPressed: () {
              final state = ref.read(
                healthDashboardControllerProvider,
              );

              context.healthDashboardToPreventionUpsert(
                prevention: null,
                preventionTypes: state.upcomingPreventions
                    .map(
                      (e) => e.preventionType,
                    )
                    .toList(),
              );
            },
          ),

          // Add Disease Record
          QuickAction(
            text: context.localization.addDiseaseRecord,
            icon: Icons.medical_services,
            color: Colors.amber,
            onPressed: () {
              final state = ref.read(
                healthDashboardControllerProvider,
              );

              context.healthDashboardToDiseaseUpsert(
                disease: null,
                diseaseTypes: state.activeDiseases
                    .map(
                      (e) => e.diseaseType,
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class QuickAction extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final void Function() onPressed;

  const QuickAction({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppIconWidget(
            iconData: icon,
            color: Colors.white,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding08,
          ),

          //
          AppTextWidget(
            text,
            textColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
