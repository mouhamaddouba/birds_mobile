import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../providers/dosage_tasks_controller_provider.dart';

class DosageTasksStatsView extends ConsumerWidget {
  const DosageTasksStatsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final stats = ref.watch(
      dosageTasksControllerProvider.select(
        (state) => state.stats,
      ),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _StatCard(
            label: context.localization.totalTasks,
            value: stats.total,
            color: const Color(0xFF2196F3),
            icon: Icons.list_alt,
          ),
          const Gap(AppDimensions.marginOrPadding10),
          _StatCard(
            label: context.localization.statusPending,
            value: stats.pending,
            color: const Color(0xFFFFC107),
            icon: Icons.pending_actions,
          ),
          const Gap(AppDimensions.marginOrPadding10),
          _StatCard(
            label: context.localization.statusCompleted,
            value: stats.completed,
            color: const Color(0xFF4CAF50),
            icon: Icons.check_circle_outline,
          ),
          const Gap(AppDimensions.marginOrPadding10),
          _StatCard(
            label: context.localization.statusOverdue,
            value: stats.overdue,
            color: const Color(0xFFF44336),
            icon: Icons.warning_amber_rounded,
          ),
          const Gap(AppDimensions.marginOrPadding10),
          _StatCard(
            label: context.localization.statusSkipped,
            value: stats.skipped,
            color: const Color(0xFF9E9E9E),
            icon: Icons.cancel_outlined,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding12,
        vertical: AppDimensions.marginOrPadding12,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(
          AppDimensions.radius12,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: AppDimensions.iconSize20,
          ),
          const Gap(AppDimensions.marginOrPadding04),
          AppTextWidget(
            '$value',
            textColor: Colors.white,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.bold,
          ),
          const Gap(AppDimensions.marginOrPadding02),
          AppTextWidget(
            label,
            textColor: Colors.white.withValues(alpha: 0.9),
            fontSize: AppDimensions.fontSize10,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
