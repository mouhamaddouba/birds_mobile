import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../domain/models/dosage_task.dart';
import '../../dosage_tasks/widgets/dosage_task_status_badge_widget.dart';

class DosageTaskInfoSectionWidget extends ConsumerWidget {
  final DosageTask task;

  const DosageTaskInfoSectionWidget({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.localization;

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
            /// Title & Status row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextWidget(
                        loc.name,
                        fontSize: AppDimensions.fontSize12,
                        textColor: AppColors.black05,
                      ),
                      const Gap(AppDimensions.marginOrPadding04),
                      AppTextWidget(
                        task.title ?? '',
                        fontSize: AppDimensions.fontSize16,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppTextWidget(
                      loc.status,
                      fontSize: AppDimensions.fontSize12,
                      textColor: AppColors.black05,
                    ),
                    const Gap(AppDimensions.marginOrPadding04),
                    DosageTaskStatusBadgeWidget(
                      status: task.status,
                    ),
                  ],
                ),
              ],
            ),

            const Gap(AppDimensions.marginOrPadding16),

            /// Due date & Completion date row
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextWidget(
                        loc.dueDate,
                        fontSize: AppDimensions.fontSize12,
                        textColor: AppColors.black05,
                      ),
                      const Gap(AppDimensions.marginOrPadding04),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding08,
                          vertical: AppDimensions.marginOrPadding04,
                        ),
                        decoration: BoxDecoration(
                          color: task.status == 'overdue' ? Colors.red.shade50 : Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(AppDimensions.radius06),
                        ),
                        child: AppTextWidget(
                          task.dueDate != null ? DateFormat('yyyy-MM-dd').format(task.dueDate!) : '-',
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w600,
                          textColor: task.status == 'overdue' ? Colors.red : Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextWidget(
                        loc.completionDate,
                        fontSize: AppDimensions.fontSize12,
                        textColor: AppColors.black05,
                      ),
                      const Gap(AppDimensions.marginOrPadding04),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding08,
                          vertical: AppDimensions.marginOrPadding04,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(AppDimensions.radius06),
                        ),
                        child: AppTextWidget(
                          task.completedAt != null ? DateFormat('yyyy-MM-dd').format(task.completedAt!) : loc.notCompleted,
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w500,
                          textColor: task.completedAt != null ? Colors.green : AppColors.black05,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
