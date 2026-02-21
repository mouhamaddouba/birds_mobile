import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../domain/models/dosage_task.dart';
import 'dosage_task_status_badge_widget.dart';

class DosageTaskCardWidget extends ConsumerWidget {
  final DosageTask task;
  final VoidCallback onTap;
  final VoidCallback? onMarkCompleted;
  final VoidCallback? onMarkSkipped;
  final VoidCallback? onMarkPending;

  const DosageTaskCardWidget({
    super.key,
    required this.task,
    required this.onTap,
    this.onMarkCompleted,
    this.onMarkSkipped,
    this.onMarkPending,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.localization;

    final String recordTypeLabel;
    switch (task.recordType) {
      case 'disease':
        recordTypeLabel = loc.diseaseRecord;
        break;
      case 'vaccination':
        recordTypeLabel = loc.vaccinationRecord;
        break;
      case 'prevention':
        recordTypeLabel = loc.preventionRecord;
        break;
      default:
        recordTypeLabel = '';
    }

    final Color recordTypeColor;
    switch (task.recordType) {
      case 'disease':
        recordTypeColor = Colors.red;
        break;
      case 'vaccination':
        recordTypeColor = Colors.blue;
        break;
      case 'prevention':
        recordTypeColor = Colors.teal;
        break;
      default:
        recordTypeColor = Colors.grey;
    }

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding04,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextWidget(
                      task.title ?? '',
                      fontSize: AppDimensions.fontSize14,
                      fontWeight: FontWeight.w600,
                      maxLines: 2,
                    ),
                  ),
                  const Gap(AppDimensions.marginOrPadding08),
                  DosageTaskStatusBadgeWidget(
                    status: task.status,
                  ),
                ],
              ),

              const Gap(AppDimensions.marginOrPadding08),

              /// Info row
              Row(
                children: [
                  /// Record type chip
                  if (task.recordType.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.marginOrPadding08,
                        vertical: AppDimensions.marginOrPadding02,
                      ),
                      decoration: BoxDecoration(
                        color: recordTypeColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppDimensions.radius06),
                        border: Border.all(
                          color: recordTypeColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: AppTextWidget(
                        recordTypeLabel,
                        fontSize: AppDimensions.fontSize10,
                        textColor: recordTypeColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                  const Gap(AppDimensions.marginOrPadding08),

                  /// Birds count
                  Icon(
                    Icons.flutter_dash,
                    size: AppDimensions.iconSize14,
                    color: Colors.grey.shade600,
                  ),
                  const Gap(AppDimensions.marginOrPadding04),
                  AppTextWidget(
                    '${task.birdsCount}',
                    fontSize: AppDimensions.fontSize12,
                    textColor: Colors.grey.shade600,
                  ),

                  const Spacer(),

                  /// Due date
                  if (task.dueDate != null)
                    AppTextWidget(
                      DateFormat('yyyy-MM-dd').format(task.dueDate!),
                      fontSize: AppDimensions.fontSize12,
                      textColor: task.status == 'overdue' ? Colors.red : Colors.grey.shade600,
                      fontWeight: task.status == 'overdue' ? FontWeight.w600 : FontWeight.normal,
                    ),
                ],
              ),

              const Gap(AppDimensions.marginOrPadding08),

              /// Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (task.status != 'completed' && onMarkCompleted != null)
                    _ActionButton(
                      icon: Icons.check_circle,
                      color: const Color(0xFF4CAF50),
                      onTap: onMarkCompleted!,
                    ),
                  if (task.status != 'skipped' && onMarkSkipped != null)
                    _ActionButton(
                      icon: Icons.cancel,
                      color: const Color(0xFF9E9E9E),
                      onTap: onMarkSkipped!,
                    ),
                  if (task.status != 'pending' && task.status != 'overdue' && onMarkPending != null)
                    _ActionButton(
                      icon: Icons.pending,
                      color: const Color(0xFFFFC107),
                      onTap: onMarkPending!,
                    ),
                  // View button always visible
                  _ActionButton(
                    icon: Icons.visibility,
                    color: const Color(0xFF2196F3),
                    onTap: onTap,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppDimensions.marginOrPadding04,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(AppDimensions.marginOrPadding06),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: AppDimensions.iconSize18,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
