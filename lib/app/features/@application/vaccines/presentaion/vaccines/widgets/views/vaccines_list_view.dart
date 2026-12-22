import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_progress_widget.dart';
import '../../../../../../../global_widgets/app_refresh_indicator_widget.dart';
import '../../providers/vaccines_controller_provider.dart';
import '../../providers/vaccines_index_provider.dart';
import '../vaccine_widget.dart';
import '../vaccine_group_header_widget.dart';
import '../vaccine_date_group_header_widget.dart';
import '../vaccine_next_due_group_header_widget.dart';
import '../../../../data/models/remote/response/vaccine_grouped_response_dto.dart';
import '../../../model/vaccine.dart';

class VaccinesListView extends HookConsumerWidget {
  const VaccinesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final groupedData = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.groupedData,
      ),
    );

    final expandedTypeIds = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.expandedTypeIds,
      ),
    );

    final expandedAdminDates = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.expandedAdminDates,
      ),
    );

    final expandedNextDueDates = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.expandedNextDueDates,
      ),
    );

    final isPaging = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final paging = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.paging,
      ),
    );

    if (!isPaging && isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    if (groupedData.isEmpty) {
      return Center(
        child: AppNoDataFoundWidget(
          onRefresh: () {
            final controller = ref.read(
              vaccinesControllerProvider.notifier,
            );

            controller.refresh(
              onFailure: (
                String message,
                DialogTypeEnum dialogTypeEnum,
              ) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: dialogTypeEnum,
                  onOk: () {
                    context.pop();
                  },
                );
              },
            );
          },
        ),
      );
    }

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          vaccinesControllerProvider.notifier,
        );

        controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
              },
            );
          },
        );
      },
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        padding: const EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
          bottom: AppDimensions.marginOrPadding16,
        ),
        itemCount: _calculateItemCount(
          groupedData,
          expandedTypeIds,
          expandedAdminDates,
          expandedNextDueDates,
          isPaging,
          paging,
        ),
        physics: AlwaysScrollableScrollPhysics(),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          // Handle loading indicator at the end
          if (isPaging &&
              index == _calculateMainItems(groupedData, expandedTypeIds, expandedAdminDates, expandedNextDueDates)) {
            return const Center(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  top: AppDimensions.marginOrPadding10,
                ),
                child: AppProgressWidget(),
              ),
            );
          }

          if (paging.nextPage == -1 &&
              index == _calculateMainItems(groupedData, expandedTypeIds, expandedAdminDates, expandedNextDueDates)) {
            return Center(
              child: AppTextWidget(
                context.localization.noMoreData,
                textColor: context.theme.textTheme.labelMedium!.color,
              ),
            );
          }

          // Build flat list with proper hierarchy
          int currentIndex = 0;

          for (var typeGroup in groupedData) {
            final typeId = typeGroup.type.id.toString();
            final isTypeExpanded = expandedTypeIds.contains(typeId);

            // Level 1: Type Header
            if (index == currentIndex) {
              return VaccineGroupHeaderWidget(
                type: typeGroup.type,
                count: typeGroup.count,
                isExpanded: isTypeExpanded,
                onToggle: () {
                  ref.read(vaccinesControllerProvider.notifier).toggleTypeExpansion(typeId);
                },
              );
            }
            currentIndex++;

            if (!isTypeExpanded) continue;

            // Level 2: Administered Date Groups
            for (var adminGroup in typeGroup.administeredGroups) {
              final adminKey = '$typeId-${adminGroup.date}';
              final isAdminExpanded = expandedAdminDates.contains(adminKey);

              if (index == currentIndex) {
                return VaccineDateGroupHeaderWidget(
                  administeredDate: adminGroup.date,
                  count: adminGroup.count,
                  isExpanded: isAdminExpanded,
                  onToggle: () {
                    ref.read(vaccinesControllerProvider.notifier).toggleAdminDateExpansion(adminKey);
                  },
                );
              }
              currentIndex++;

              if (!isAdminExpanded) continue;

              // Level 3: Next Due Date Groups
              for (var nextDueGroup in adminGroup.nextDueGroups) {
                final nextDueKey = '$adminKey-${nextDueGroup.date ?? nextDueGroup.datetime ?? "none"}';
                final isNextDueExpanded = expandedNextDueDates.contains(nextDueKey);

                if (index == currentIndex) {
                  return VaccineNextDueGroupHeaderWidget(
                    nextDueDate: nextDueGroup.date,
                    nextDueDateTime: nextDueGroup.datetime,
                    count: nextDueGroup.count,
                    isExpanded: isNextDueExpanded,
                    onToggle: () {
                      ref.read(vaccinesControllerProvider.notifier).toggleNextDueDateExpansion(nextDueKey);
                    },
                  );
                }
                currentIndex++;

                if (!isNextDueExpanded) continue;

                // Level 4: Individual Records (Leaf Nodes)
                for (int i = 0; i < nextDueGroup.records.length; i++) {
                  if (index == currentIndex) {
                    final recordIndex = _findRecordIndex(groupedData, nextDueGroup.records[i]);
                    return ProviderScope(
                      overrides: [
                        vaccinesIndexProvider.overrideWithValue(recordIndex),
                      ],
                      child: AppEntrance(
                        index: 0,
                        child: const VaccineWidget(),
                      ),
                    );
                  }
                  currentIndex++;
                }
              }
            }
          }

          return SizedBox.shrink();
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return const Gap(
            AppDimensions.marginOrPadding10,
          );
        },
      ),
    );
  }

  int _calculateMainItems(
    List<VaccineGroupedResponseDto> groupedData,
    Set<String> expandedTypeIds,
    Set<String> expandedAdminDates,
    Set<String> expandedNextDueDates,
  ) {
    int count = 0;
    for (var typeGroup in groupedData) {
      final typeId = typeGroup.type.id.toString();
      count++; // Type header (Level 1)

      if (!expandedTypeIds.contains(typeId)) continue;

      for (var adminGroup in typeGroup.administeredGroups) {
        final adminKey = '$typeId-${adminGroup.date}';
        count++; // Administered date header (Level 2)

        if (!expandedAdminDates.contains(adminKey)) continue;

        for (var nextDueGroup in adminGroup.nextDueGroups) {
          final nextDueKey = '$adminKey-${nextDueGroup.date ?? nextDueGroup.datetime ?? "none"}';
          count++; // Next due date header (Level 3)

          if (!expandedNextDueDates.contains(nextDueKey)) continue;

          count += nextDueGroup.records.length; // Individual records (Level 4)
        }
      }
    }
    return count;
  }

  int _calculateItemCount(
    List<VaccineGroupedResponseDto> groupedData,
    Set<String> expandedTypeIds,
    Set<String> expandedAdminDates,
    Set<String> expandedNextDueDates,
    bool isPaging,
    dynamic paging,
  ) {
    int baseCount = _calculateMainItems(
      groupedData,
      expandedTypeIds,
      expandedAdminDates,
      expandedNextDueDates,
    );
    if (isPaging) baseCount++;
    if (paging.nextPage == -1) baseCount++;
    return baseCount;
  }

  int _findRecordIndex(
    List<VaccineGroupedResponseDto> groupedData,
    Vaccine targetRecord,
  ) {
    int flatIndex = 0;
    for (var typeGroup in groupedData) {
      for (var adminGroup in typeGroup.administeredGroups) {
        for (var nextDueGroup in adminGroup.nextDueGroups) {
          for (var record in nextDueGroup.records) {
            if (record.id == targetRecord.id) {
              return flatIndex;
            }
            flatIndex++;
          }
        }
      }
    }
    return 0;
  }
}
