import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_utils.dart';

import '../../../../../../../global_widgets/app_progress_widget.dart';
import '../../../../../../../global_widgets/app_text_widget.dart';
import '../../../../../orders/enums/order_status_enum.dart';
import '../../providers/transfer_orders_controller_provider.dart';
import '../../ui/transfer_orders_ui_state.dart';

class TransferOrdersFilterView extends ConsumerWidget {
  const TransferOrdersFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final filterStatus = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.filterStatus,
      ),
    );

    final isLoading = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final isEmployee = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // New
        if (isEmployee)
          AppTextWidget(
            OrderStatusEnum.pending.arabicText,
            textColor: filterStatus == OrderStatusEnum.pending.code ? AppColors.white01 : AppColors.black00,
            fontWeight: FontWeight.w500,
            withBackground: true,
            isChip: true,
            backgroundColor: filterStatus == OrderStatusEnum.pending.code ? context.theme.colorScheme.primary : AppColors.white01,
            backgroundHorizontalPadding: AppDimensions.marginOrPadding24,
            onWidgetTap: () {
              _updateFilterStatus(
                context: context,
                ref: ref,
                status: OrderStatusEnum.pending.code,
              );
            },
          ),

        // Not new
        if (isEmployee)
          AppTextWidget(
            OrderStatusEnum.accepted.arabicText,
            textColor: filterStatus == OrderStatusEnum.accepted.code ? AppColors.white01 : AppColors.black00,
            fontWeight: FontWeight.w500,
            withBackground: true,
            isChip: true,
            backgroundColor: filterStatus == OrderStatusEnum.accepted.code ? context.theme.colorScheme.primary : AppColors.white01,
            backgroundHorizontalPadding: AppDimensions.marginOrPadding24,
            onWidgetTap: () {
              _updateFilterStatus(
                context: context,
                ref: ref,
                status: OrderStatusEnum.accepted.code,
              );
            },
          ).addMargin(
            start: AppDimensions.marginOrPadding16,
          ),

        // New
        if (!isEmployee)
          AppTextWidget(
            'جديدة'.hardcoded,
            textColor: filterStatus == newStep01FilterStatus || filterStatus == newStep02FilterStatus ? AppColors.white01 : AppColors.black00,
            fontWeight: FontWeight.w500,
            withBackground: true,
            isChip: true,
            backgroundColor: filterStatus == newStep01FilterStatus || filterStatus == newStep02FilterStatus
                ? context.theme.colorScheme.primary
                : AppColors.white01,
            backgroundHorizontalPadding: AppDimensions.marginOrPadding24,
            onWidgetTap: () {
              _updateFilterStatus(
                context: context,
                ref: ref,
                status: newStep01FilterStatus,
              );
            },
          ).addMargin(
            start: AppDimensions.marginOrPadding16,
          ),

        // Not new
        if (!isEmployee)
          AppTextWidget(
            'سابقة'.hardcoded,
            textColor: filterStatus == '' ? AppColors.white01 : AppColors.black00,
            fontWeight: FontWeight.w500,
            withBackground: true,
            isChip: true,
            backgroundColor: filterStatus == '' ? context.theme.colorScheme.primary : AppColors.white01,
            backgroundHorizontalPadding: AppDimensions.marginOrPadding24,
            onWidgetTap: () {
              _updateFilterStatus(
                context: context,
                ref: ref,
                status: '',
              );
            },
          ).addMargin(
            start: AppDimensions.marginOrPadding16,
          ),

        // Progress
        if (isLoading)
          AppProgressWidget(
            size: AppDimensions.spinSize18,
          ).addMargin(
            start: AppDimensions.marginOrPadding16,
          ),
      ],
    ).addMargin(
      top: AppDimensions.marginOrPadding16,
      bottom: AppDimensions.marginOrPadding16,
    );
  }

  void _updateFilterStatus({
    required BuildContext context,
    required WidgetRef ref,
    required String status,
  }) {
    final state = ref.read(
      transferOrdersControllerProvider,
    );

    final newState = state.copyWith(
      filterStatus: status,
    );

    final controller = ref.read(
      transferOrdersControllerProvider.notifier,
    );
    controller.updateState(
      newState: newState,
    );
    controller.getAll(
      onFailure: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {
        await context.showAlertDialog(
          message: message,
          dialogTypeEnum: dialogTypeEnum,
          onOk: () {
            AppRouterUtils.router.pop();
          },
        );
      },
    );
  }
}
