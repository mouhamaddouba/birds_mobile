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
import '../../providers/diseases_index_provider.dart';
import '../../providers/diseases_controller_provider.dart';
import '../disease_widget.dart';
import '../disease_group_header_widget.dart';
import '../disease_date_group_header_widget.dart';
import '../disease_next_dosage_group_header_widget.dart';

class DiseasesGroupedListView extends HookConsumerWidget {
  const DiseasesGroupedListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final groupedData = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.groupedData,
      ),
    );

    final expandedTypeIds = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.expandedTypeIds,
      ),
    );

    final expandedAdminDates = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.expandedAdminDates,
      ),
    );

    final expandedNextDueDates = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.expandedNextDueDates,
      ),
    );

    final isPaging = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final paging = ref.watch(
      diseasesControllerProvider.select(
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
              diseasesControllerProvider.notifier,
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
          diseasesControllerProvider.notifier,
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
          bottom: AppDimensions.marginOrPadding40,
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
              return DiseaseGroupHeaderWidget(
                type: typeGroup.type,
                count: typeGroup.count,
                isExpanded: isTypeExpanded,
                onToggle: () {
                  ref.read(diseasesControllerProvider.notifier).toggleTypeExpansion(typeId);
                },
              );
            }
            currentIndex++;

            if (!isTypeExpanded) continue;

            // Level 2: Diagnosed Date Groups
            for (var diagnosedGroup in typeGroup.diagnosedGroups) {
              final diagnosedKey = '$typeId-${diagnosedGroup.date}';
              final isDiagnosedExpanded = expandedAdminDates.contains(diagnosedKey);

              if (index == currentIndex) {
                return DiseaseDateGroupHeaderWidget(
                  diagnosedDate: diagnosedGroup.date,
                  count: diagnosedGroup.count,
                  isExpanded: isDiagnosedExpanded,
                  onToggle: () {
                    ref.read(diseasesControllerProvider.notifier).toggleAdminDateExpansion(diagnosedKey);
                  },
                );
              }
              currentIndex++;

              if (!isDiagnosedExpanded) continue;

              // Level 3: Next Dosage Date Groups
              for (var nextDosageGroup in diagnosedGroup.nextDosageGroups) {
                final nextDosageKey = '$diagnosedKey-${nextDosageGroup.date ?? nextDosageGroup.datetime ?? "none"}';
                final isNextDosageExpanded = expandedNextDueDates.contains(nextDosageKey);

                if (index == currentIndex) {
                  return DiseaseNextDosageGroupHeaderWidget(
                    nextDosageDate: nextDosageGroup.date,
                    nextDosageDateTime: nextDosageGroup.datetime,
                    count: nextDosageGroup.count,
                    isExpanded: isNextDosageExpanded,
                    onToggle: () {
                      ref.read(diseasesControllerProvider.notifier).toggleNextDueDateExpansion(nextDosageKey);
                    },
                  );
                }
                currentIndex++;

                if (!isNextDosageExpanded) continue;

                // Level 4: Individual Records (Leaf Nodes)
                for (int i = 0; i < nextDosageGroup.records.length; i++) {
                  if (index == currentIndex) {
                    final recordIndex = _findRecordIndex(groupedData, nextDosageGroup.records[i]);
                    return ProviderScope(
                      overrides: [
                        diseasesIndexProvider.overrideWithValue(recordIndex),
                      ],
                      child: AppEntrance(
                        index: 0,
                        child: const DiseaseWidget(),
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
    List<dynamic> groupedData,
    Set<String> expandedTypeIds,
    Set<String> expandedAdminDates,
    Set<String> expandedNextDueDates,
  ) {
    int count = 0;
    for (var typeGroup in groupedData) {
      final typeId = typeGroup.type.id.toString();
      count++; // Type header (Level 1)

      if (!expandedTypeIds.contains(typeId)) continue;

      for (var diagnosedGroup in typeGroup.diagnosedGroups) {
        final diagnosedKey = '$typeId-${diagnosedGroup.date}';
        count++; // Diagnosed date header (Level 2)

        if (!expandedAdminDates.contains(diagnosedKey)) continue;

        for (var nextDosageGroup in diagnosedGroup.nextDosageGroups) {
          final nextDosageKey = '$diagnosedKey-${nextDosageGroup.date ?? nextDosageGroup.datetime ?? "none"}';
          count++; // Next dosage date header (Level 3)

          if (!expandedNextDueDates.contains(nextDosageKey)) continue;

          count += nextDosageGroup.records.length as int; // Individual records (Level 4)
        }
      }
    }
    return count;
  }

  int _calculateItemCount(
    List<dynamic> groupedData,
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

  int _findRecordIndex(List<dynamic> groupedData, dynamic targetRecord) {
    int flatIndex = 0;
    for (var typeGroup in groupedData) {
      for (var diagnosedGroup in typeGroup.diagnosedGroups) {
        for (var nextDosageGroup in diagnosedGroup.nextDosageGroups) {
          for (var record in nextDosageGroup.records) {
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
