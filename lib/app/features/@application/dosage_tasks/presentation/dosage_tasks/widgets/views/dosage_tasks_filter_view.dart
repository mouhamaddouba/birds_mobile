import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:birds_mobile/app/features/generic/date_time_picker_sheet/core/enum/date_time_enum.dart';

import '../../providers/dosage_tasks_controller_provider.dart';

const _allStatusValue = '';

class DosageTasksFilterView extends ConsumerWidget {
  const DosageTasksFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      dosageTasksControllerProvider,
    );

    final statusItems = <String>[
      _allStatusValue,
      'pending',
      'completed',
      'overdue',
      'skipped',
    ];

    final currentStatus = state.statusFilter ?? _allStatusValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextWidget(
          context.localization.filterByStatus,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w600,
        ),

        const Gap(AppDimensions.marginOrPadding08),

        // Status dropdown
        AppDropDownWidget<String>(
          items: statusItems,
          value: currentStatus,
          selectedItem: _buildSelectedChip(
            context: context,
            text: _statusLabel(context, currentStatus),
          ),
          builder: (context, index) {
            final item = statusItems[index];
            return _buildDropdownItem(
              context: context,
              text: _statusLabel(context, item),
            );
          },
          onChanged: (val) {
            if (val == null || val == _allStatusValue) {
              ref.dosageTasksController.updateStatusFilter(
                status: null,
                onFailure: (message, dialogTypeEnum) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            } else {
              ref.dosageTasksController.updateStatusFilter(
                status: val,
                onFailure: (message, dialogTypeEnum) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            }
          },
        ),

        const Gap(AppDimensions.marginOrPadding12),

        // Date range row
        Row(
          children: [
            // From date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextWidget(
                    context.localization.dateFrom,
                    fontSize: AppDimensions.fontSize12,
                    fontWeight: FontWeight.w500,
                  ),
                  const Gap(AppDimensions.marginOrPadding04),
                  AppDateTimePickWidget(
                    pickMode: DateTimeEnum.date,
                    withTime: false,
                    dateTime: state.dateFrom != null ? DateTime.tryParse(state.dateFrom!) : null,
                    canClear: true,
                    withBorder: true,
                    borderColor: context.theme.dividerColor,
                    backgroundHorizontalPadding: AppDimensions.marginOrPadding12,
                    backgroundVerticalPadding: AppDimensions.marginOrPadding08,
                    onChange: (dateTime) {
                      final formatted = dateTime != null
                          ? '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}'
                          : null;
                      ref.dosageTasksController.updateDateFilter(
                        dateFrom: formatted,
                        dateTo: state.dateTo,
                        onFailure: (message, dialogTypeEnum) async {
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
            ),

            const Gap(AppDimensions.marginOrPadding08),

            // To date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextWidget(
                    context.localization.dateTo,
                    fontSize: AppDimensions.fontSize12,
                    fontWeight: FontWeight.w500,
                  ),
                  const Gap(AppDimensions.marginOrPadding04),
                  AppDateTimePickWidget(
                    pickMode: DateTimeEnum.date,
                    withTime: false,
                    dateTime: state.dateTo != null ? DateTime.tryParse(state.dateTo!) : null,
                    canClear: true,
                    withBorder: true,
                    borderColor: context.theme.dividerColor,
                    backgroundHorizontalPadding: AppDimensions.marginOrPadding12,
                    backgroundVerticalPadding: AppDimensions.marginOrPadding08,
                    onChange: (dateTime) {
                      final formatted = dateTime != null
                          ? '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}'
                          : null;
                      ref.dosageTasksController.updateDateFilter(
                        dateFrom: state.dateFrom,
                        dateTo: formatted,
                        onFailure: (message, dialogTypeEnum) async {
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
            ),
          ],
        ),

        if (_hasFilters(state))
          Padding(
            padding: const EdgeInsets.only(
              top: AppDimensions.marginOrPadding12,
            ),
            child: AppButtonWidget(
              text: context.localization.clearFilters,
              color: context.theme.textTheme.bodyLarge?.color,
              icon: AppIconWidget(
                iconData: Icons.close,
                color: context.theme.colorScheme.onPrimary,
              ),
              isBordered: true,
              isGradient: false,
              borderColor: context.theme.dividerColor,
              radius: AppDimensions.radius08,
              onPressed: () {
                ref.dosageTasksController.clearFilters(
                  onFailure: (message, dialogTypeEnum) async {
                    await context.showAlertDialog(
                      message: message,
                      dialogTypeEnum: dialogTypeEnum,
                    );
                  },
                );
              },
            ),
          ),
      ],
    );
  }

  bool _hasFilters(state) => state.statusFilter != null || state.dateFrom != null || state.dateTo != null;

  String _statusLabel(BuildContext context, String status) {
    switch (status) {
      case 'pending':
        return context.localization.statusPending;
      case 'completed':
        return context.localization.statusCompleted;
      case 'overdue':
        return context.localization.statusOverdue;
      case 'skipped':
        return context.localization.statusSkipped;
      default:
        return context.localization.allStatuses;
    }
  }

  Widget _buildSelectedChip({
    required BuildContext context,
    required String text,
  }) {
    return AppContainerWidget(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding12,
        vertical: AppDimensions.marginOrPadding08,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.theme.dividerColor,
        ),
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppTextWidget(text),
          const AppIconWidget(
            iconData: Icons.arrow_drop_down,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownItem({
    required BuildContext context,
    required String text,
  }) {
    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding12,
      ),
      child: AppTextWidget(text),
    );
  }
}
