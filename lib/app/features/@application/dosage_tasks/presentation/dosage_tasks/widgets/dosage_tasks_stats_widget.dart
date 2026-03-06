import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';

import '../providers/dosage_tasks_controller_provider.dart';

class DosageTasksStatsWidget extends ConsumerWidget {
  const DosageTasksStatsWidget({super.key});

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
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Row(
        children: [
          _StatBadge(
            label: context.localization.totalTasks,
            value: stats.total,
            color: const Color(0xFF2196F3),
          ),
          const SizedBox(width: 8),
          _StatBadge(
            label: context.localization.statusPending,
            value: stats.pending,
            color: const Color(0xFFFFC107),
          ),
          const SizedBox(width: 8),
          _StatBadge(
            label: context.localization.statusCompleted,
            value: stats.completed,
            color: const Color(0xFF4CAF50),
          ),
          const SizedBox(width: 8),
          _StatBadge(
            label: context.localization.statusOverdue,
            value: stats.overdue,
            color: const Color(0xFFF44336),
          ),
          const SizedBox(width: 8),
          _StatBadge(
            label: context.localization.statusSkipped,
            value: stats.skipped,
            color: const Color(0xFF9E9E9E),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatBadge({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$value',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
