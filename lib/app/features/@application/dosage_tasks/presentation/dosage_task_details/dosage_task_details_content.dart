import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import 'providers/dosage_task_details_controller_provider.dart';
import 'widgets/dosage_task_bird_section_widget.dart';
import 'widgets/dosage_task_info_section_widget.dart';
import 'widgets/dosage_task_record_section_widget.dart';
import 'widgets/dosage_task_status_action_widget.dart';

class DosageTaskDetailsContent extends ConsumerWidget {
  final int taskId;

  const DosageTaskDetailsContent({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final uiState = ref.watch(
      dosageTaskDetailsControllerProvider(taskId),
    );

    if (uiState.isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    final task = uiState.task;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// Info section (title, status, dates)
          DosageTaskInfoSectionWidget(
            task: task,
          ),

          /// Bird section
          DosageTaskBirdSectionWidget(
            task: task,
          ),

          /// Record section (disease / vaccination / prevention)
          if (task.diseaseRecord != null || task.vaccinationRecord != null || task.preventionRecord != null)
            DosageTaskRecordSectionWidget(
              task: task,
            ),

          /// Description section
          if (task.description != null && task.description!.isNotEmpty)
            Card(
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
                      context.localization.description,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w600,
                    ),
                    const Gap(AppDimensions.marginOrPadding08),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(AppDimensions.radius08),
                      ),
                      child: AppTextWidget(
                        task.description!,
                        fontSize: AppDimensions.fontSize14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          /// Status action section
          DosageTaskStatusActionWidget(
            currentStatus: task.status,
            isLoading: uiState.isStatusChanging,
            onMarkCompleted: () {
              ref
                  .read(
                dosageTaskDetailsControllerProvider(taskId).notifier,
              )
                  .markCompleted(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
                onSuccess: (String message) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: DialogTypeEnum.success,
                  );
                },
              );
            },
            onMarkSkipped: () {
              ref
                  .read(
                dosageTaskDetailsControllerProvider(taskId).notifier,
              )
                  .markSkipped(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
                onSuccess: (String message) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: DialogTypeEnum.success,
                  );
                },
              );
            },
            onMarkPending: () {
              ref
                  .read(
                dosageTaskDetailsControllerProvider(taskId).notifier,
              )
                  .markPending(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
                onSuccess: (String message) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: DialogTypeEnum.success,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
