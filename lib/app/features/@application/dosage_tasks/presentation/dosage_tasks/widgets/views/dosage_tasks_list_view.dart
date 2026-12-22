import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../providers/dosage_tasks_controller_provider.dart';
import '../../routing/dosage_tasks_routing.dart';
import '../dosage_task_card_widget.dart';

class DosageTasksListView extends ConsumerWidget {
  const DosageTasksListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      dosageTasksControllerProvider.select(
        (state) => state.isLoading && !state.isPaging,
      ),
    );

    if (isLoading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppProgressWidget(),
        ),
      );
    }

    final viewModels = ref.watch(
      dosageTasksControllerProvider.select(
        (state) => state.viewModels,
      ),
    );

    final isPaging = ref.watch(
      dosageTasksControllerProvider.select(
        (state) => state.isPaging,
      ),
    );

    if (viewModels.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppNoDataFoundWidget(),
        ),
      );
    }

    // Total item count includes paging indicator at the bottom
    final itemCount = viewModels.length + (isPaging ? 1 : 0);

    return SliverPadding(
      padding: const EdgeInsets.only(
        left: AppDimensions.zero,
        right: AppDimensions.zero,
        top: AppDimensions.marginOrPadding04,
        bottom: AppDimensions.marginOrPadding60,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            // Paging spinner at bottom
            if (index == viewModels.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppDimensions.marginOrPadding16,
                ),
                child: Center(
                  child: AppProgressWidget(),
                ),
              );
            }

            final task = viewModels[index].data;

            return Padding(
              padding: const EdgeInsets.only(
                bottom: AppDimensions.marginOrPadding12,
              ),
              child: AppEntrance(
                index: index % 6,
                child: DosageTaskCardWidget(
                  task: task,
                  onTap: () {
                    context.dosageTasksToDetails(
                      taskId: task.id,
                    );
                  },
                  onMarkCompleted: task.status != 'completed'
                      ? () {
                          ref.dosageTasksController.markCompleted(
                            id: task.id,
                            onFailure: (message, dialogTypeEnum) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: dialogTypeEnum,
                              );
                            },
                            onSuccess: (message) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: DialogTypeEnum.success,
                              );
                            },
                          );
                        }
                      : null,
                  onMarkSkipped: task.status != 'skipped'
                      ? () {
                          ref.dosageTasksController.markSkipped(
                            id: task.id,
                            onFailure: (message, dialogTypeEnum) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: dialogTypeEnum,
                              );
                            },
                            onSuccess: (message) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: DialogTypeEnum.success,
                              );
                            },
                          );
                        }
                      : null,
                  onMarkPending: task.status != 'pending' && task.status != 'overdue'
                      ? () {
                          ref.dosageTasksController.markPending(
                            id: task.id,
                            onFailure: (message, dialogTypeEnum) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: dialogTypeEnum,
                              );
                            },
                            onSuccess: (message) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: DialogTypeEnum.success,
                              );
                            },
                          );
                        }
                      : null,
                ),
              ),
            );
          },
          childCount: itemCount,
        ),
      ),
    );
  }
}
