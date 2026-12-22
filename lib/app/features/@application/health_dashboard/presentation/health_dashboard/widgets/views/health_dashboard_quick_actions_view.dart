import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:birds_mobile/app/core/motion/app_pressable.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/routing/health_dashboard_routing.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Quick actions as a row of soft "orbs": one tap to add a record.
class HealthDashboardQuickActionsView extends ConsumerWidget {
  const HealthDashboardQuickActionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final actions = [
      _QuickAction(
        icon: Icons.vaccines_rounded,
        label: context.localization.addVaccinationRecord,
        color: const Color(0xFF3D7BB8),
        onTap: () {
          final state = ref.read(
            healthDashboardControllerProvider,
          );
          context.healthDashboardToVaccineUpsert(
            vaccine: null,
            vaccineTypes: state.healthInfo.vaccineTypes,
          );
        },
      ),
      _QuickAction(
        icon: Icons.shield_rounded,
        label: context.localization.addPreventionRecord,
        color: const Color(0xFF1F9C8C),
        onTap: () {
          final state = ref.read(
            healthDashboardControllerProvider,
          );
          context.healthDashboardToPreventionUpsert(
            prevention: null,
            preventionTypes: state.healthInfo.preventionTypes,
          );
        },
      ),
      _QuickAction(
        icon: Icons.coronavirus_rounded,
        label: context.localization.addDiseaseRecord,
        color: const Color(0xFFD9643A),
        onTap: () {
          final state = ref.read(
            healthDashboardControllerProvider,
          );
          context.healthDashboardToDiseaseUpsert(
            disease: null,
            diseaseTypes: state.healthInfo.diseaseTypes,
          );
        },
      ),
      _QuickAction(
        icon: Icons.checklist_rounded,
        label: context.localization.dosageTasks,
        color: const Color(0xFF6B4FA0),
        onTap: () {
          context.healthDashboardToDosageTasks();
        },
      ),
    ];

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
            fontWeight: FontWeight.w800,
            textColor: context.theme.colorScheme.onSurface,
          ),

          Gap(
            AppDimensions.marginOrPadding16,
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < actions.length; i++)
                Expanded(
                  child: AppEntrance(
                    index: i,
                    child: _QuickActionOrb(
                      action: actions[i],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}

class _QuickActionOrb extends StatelessWidget {
  final _QuickAction action;

  const _QuickActionOrb({
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;

    return AppPressable(
      pressedScale: 0.92,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.lightImpact();
          action.onTap();
        },
        child: Column(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: const Alignment(-0.3, -0.4),
                  colors: [
                    action.color.withValues(alpha: 0.22),
                    action.color.withValues(alpha: 0.1),
                  ],
                ),
                border: Border.all(
                  color: action.color.withValues(alpha: 0.25),
                ),
              ),
              child: Icon(
                action.icon,
                color: action.color,
                size: 26,
              ),
            ),
            const Gap(
              8,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 2,
              ),
              child: AppTextWidget(
                action.label,
                textColor: scheme.onSurface.withValues(alpha: 0.75),
                fontSize: AppDimensions.fontSize12,
                fontWeight: FontWeight.w600,
                maxLines: 2,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
