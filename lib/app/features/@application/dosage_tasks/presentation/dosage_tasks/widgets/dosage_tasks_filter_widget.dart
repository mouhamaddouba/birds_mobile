import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../providers/dosage_tasks_controller_provider.dart';

class DosageTasksFilterWidget extends ConsumerWidget {
  const DosageTasksFilterWidget({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final statusFilter = ref.watch(
      dosageTasksControllerProvider.select(
        (state) => state.statusFilter,
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String?>(
                  value: statusFilter,
                  hint: Text(context.localization.allStatuses),
                  isExpanded: true,
                  items: [
                    DropdownMenuItem<String?>(
                      value: null,
                      child: Text(context.localization.allStatuses),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'pending',
                      child: Text(context.localization.statusPending),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'completed',
                      child: Text(context.localization.statusCompleted),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'overdue',
                      child: Text(context.localization.statusOverdue),
                    ),
                    DropdownMenuItem<String?>(
                      value: 'skipped',
                      child: Text(context.localization.statusSkipped),
                    ),
                  ],
                  onChanged: (value) {
                    ref
                        .read(
                          dosageTasksControllerProvider.notifier,
                        )
                        .updateStatusFilter(
                          status: value,
                          onFailure: (
                            String message,
                            DialogTypeEnum dialogTypeEnum,
                          ) async {
                            await context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: dialogTypeEnum,
                            );
                          },
                        );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(
              Icons.clear,
              color: Colors.grey,
            ),
            onPressed: () {
              ref
                  .read(
                dosageTasksControllerProvider.notifier,
              )
                  .clearFilters(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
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
