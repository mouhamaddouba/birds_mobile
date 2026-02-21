import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/routing/health_dashboard_routing.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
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
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          AppTextWidget(
            context.localization.quickActions,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.bold,
            textColor: const Color(
              0xFF1E2630,
            ),
          ),

          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Add Vaccination Record
          AppButtonWidget(
            text: context.localization.addVaccinationRecord,
            icon: Icon(
              Icons.vaccines,
              color: const Color(
                0xFF5D9CEC,
              ),
            ),
            isBordered: true,
            isGradient: false,
            borderColor: const Color(
              0xFF5D9CEC,
            ),
            textColor: const Color(
              0xFF5D9CEC,
            ),
            radius: AppDimensions.radius12,
            onPressed: () {
              final state = ref.read(
                healthDashboardControllerProvider,
              );
              context.healthDashboardToVaccineUpsert(
                vaccine: null,
                vaccineTypes: state.healthInfo.vaccineTypes,
              );
            },
          ),

          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Add Prevention Record
          AppButtonWidget(
            text: context.localization.addPreventionRecord,
            icon: const Icon(
              Icons.shield,
              color: Colors.cyan,
            ),
            isBordered: true,
            isGradient: false,
            borderColor: Colors.cyan,
            textColor: Colors.cyan,
            radius: AppDimensions.radius12,
            onPressed: () {
              final state = ref.read(
                healthDashboardControllerProvider,
              );
              context.healthDashboardToPreventionUpsert(
                prevention: null,
                preventionTypes: state.healthInfo.preventionTypes,
              );
            },
          ),

          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Add Disease Record
          AppButtonWidget(
            text: context.localization.addDiseaseRecord,
            icon: const Icon(
              Icons.settings,
              color: Colors.orange,
            ),
            isBordered: true,
            isGradient: false,
            borderColor: Colors.orange,
            textColor: Colors.orange,
            radius: AppDimensions.radius12,
            onPressed: () {
              final state = ref.read(
                healthDashboardControllerProvider,
              );
              context.healthDashboardToDiseaseUpsert(
                disease: null,
                diseaseTypes: state.healthInfo.diseaseTypes,
              );
            },
          ),

          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Dosage Tasks
          AppButtonWidget(
            text: context.localization.dosageTasks,
            icon: const Icon(
              Icons.list_alt,
              color: Colors.green,
            ),
            isBordered: true,
            isGradient: false,
            borderColor: Colors.green,
            textColor: Colors.green,
            radius: AppDimensions.radius12,
            onPressed: () {
              context.healthDashboardToDosageTasks();
            },
          ),
        ],
      ),
    );
  }
}
