import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../domain/models/dosage_task.dart';

class DosageTaskBirdSectionWidget extends ConsumerWidget {
  final DosageTask task;

  const DosageTaskBirdSectionWidget({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.localization;
    final birdTasks = task.tasks;
    if (birdTasks.isEmpty) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextWidget(
              loc.theBird,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.w600,
            ),
            const Gap(AppDimensions.marginOrPadding12),
            ...birdTasks.map(
              (birdTask) {
                final record = birdTask.diseaseRecord ?? birdTask.vaccinationRecord ?? birdTask.preventionRecord;
                final bird = record?.bird;
                if (bird == null) return const SizedBox.shrink();

                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppDimensions.marginOrPadding08,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(AppDimensions.radius08),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (bird.ringNumber != null && bird.ringNumber!.isNotEmpty)
                          _InfoRow(
                            label: loc.ringNumber,
                            value: bird.ringNumber!,
                          ),
                        if (bird.cageNumber != null)
                          _InfoRow(
                            label: loc.cageNumber,
                            value: '${bird.cageNumber}',
                          ),
                        if (bird.hatchYear != null)
                          _InfoRow(
                            label: loc.hatchYear,
                            value: '${bird.hatchYear}',
                          ),
                        if (bird.isFoster)
                          _InfoRow(
                            label: loc.isFoster,
                            value: loc.yes,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.marginOrPadding04,
      ),
      child: Row(
        children: [
          AppTextWidget(
            '$label: ',
            fontSize: AppDimensions.fontSize12,
            textColor: AppColors.black05,
          ),
          Expanded(
            child: AppTextWidget(
              value,
              fontSize: AppDimensions.fontSize12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
