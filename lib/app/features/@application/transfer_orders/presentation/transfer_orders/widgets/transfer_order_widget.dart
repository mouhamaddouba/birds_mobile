import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get_time_ago/get_time_ago.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart' show AppColors;
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:bird_matching_app/app/features/@application/transfer_orders/presentation/transfer_orders/routing/transfer_orders_routing.dart';
import 'package:bird_matching_app/app/features/models/transfer_order..dart';
import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_divider_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../orders/enums/order_status_enum.dart';
import '../../../../orders/presentation/orders/widgets/order/order_status_timeline_widget.dart';
import '../providers/transfer_orders_controller_provider.dart';
import 'transfer_order_status_widget.dart';

class TransferOrderWidget extends ConsumerWidget {
  final TransferOrder transferOrder;

  const TransferOrderWidget({
    super.key,
    required this.transferOrder,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmployee = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    final filterStatus = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.filterStatus,
      ),
    );

    final statusEnum = OrderStatusEnum.fromCode(
      transferOrder.statusTitle,
    );

    final isNew = transferOrder.acceptance == 'pending';

    return AppBorderedContainerWidget(
      child: Column(
        children: [
          // Info
          AppBorderedContainerWidget(
            child: Column(
              children: [
                // Title
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.orange01,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radius14,
                    ),
                  ),
                  child: Center(
                    child: AppTextWidget(
                      transferOrder.orderTitle,
                      textColor: context.theme.colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                      maxLines: 1,
                    ),
                  ).addMargin(
                    start: AppDimensions.marginOrPadding12,
                    top: AppDimensions.marginOrPadding12,
                    end: AppDimensions.marginOrPadding12,
                    bottom: AppDimensions.marginOrPadding12,
                  ),
                ).addMargin(
                  top: AppDimensions.marginOrPadding10,
                  bottom: AppDimensions.marginOrPadding16,
                ),

                // Employee
                // if (transferOrder.employee != null)
                //   UserWidget(
                //     name: transferOrder.employee!.nameMap,
                //     address: transferOrder.employee!.address,
                //     image: transferOrder.employee!.image,
                //   ).addPadding(
                //     bottom: AppDimensions.marginOrPadding04,
                //   ),
                //
                // if (transferOrder.employee != null)
                //   AppDividerWidget().addPadding(
                //     bottom: AppDimensions.marginOrPadding02,
                //   ),

                // Date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Data
                    AppTextWidget(
                      transferOrder.createdAt.toString().toDate(
                            formatType: DateTimeTypeEnum.dateFormat06,
                          ),
                      textColor: AppColors.black05,
                      fontWeight: FontWeight.w500,
                    ),

                    // Ago
                    if (isNew)
                      AppTextWidget(
                        GetTimeAgo.parse(
                          transferOrder.createdAt,
                        ),
                        textColor: AppColors.orange02,
                        fontWeight: FontWeight.w600,
                      ),

                    // Status
                    if (!isNew)
                      AppTextWidget(
                        statusEnum.nextDescription,
                        textColor: AppColors.orange02,
                        fontWeight: FontWeight.w600,
                      ),
                  ],
                ).addPadding(
                  bottom: AppDimensions.marginOrPadding10,
                ),
              ],
            ).addPadding(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
            ),
          ),

          // Description
          AppTextWidget(
            transferOrder.description,
            textColor: AppColors.black05,
            fontWeight: FontWeight.w500,
            prefix: AppIconWidget(
              iconPath: AppAssets.transfer,
              color: context.theme.colorScheme.primary,
            ),
          ).addMargin(
            start: AppDimensions.marginOrPadding10,
            top: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding10,
          ),

          // Divider
          AppDividerWidget().addPadding(
            start: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
          ),

          // Actions
          if (isNew && isEmployee)
            Row(
              children: [
                // Done
                Expanded(
                  child: AppButtonWidget(
                    text: 'استلام المهام'.hardcoded,
                    height: AppDimensions.height36,
                    isGradient: false,
                    onPressed: () {
                      _makeAnAction(
                        context: context,
                        ref: ref,
                        transferOrder: transferOrder,
                        isAccept: true,
                        onSuccess: () async {
                          context.pop();

                          await context.transferOrdersToProductUpsert(
                            product: null,
                            order: null,
                            transferOrder: transferOrder,
                          );

                          final controller = ref.read(
                            transferOrdersControllerProvider.notifier,
                          );
                          controller.getAll(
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
                      );
                    },
                  ),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding20,
                ),

                // Rejected
                Expanded(
                  child: AppButtonWidget(
                    text: ' رفض المهام'.hardcoded,
                    height: AppDimensions.height36,
                    color: AppColors.red05,
                    isGradient: false,
                    onPressed: () {
                      _makeAnAction(
                        context: context,
                        ref: ref,
                        transferOrder: transferOrder,
                        isAccept: true,
                        onSuccess: () async {
                          context.pop();

                          final controller = ref.read(
                            transferOrdersControllerProvider.notifier,
                          );
                          controller.getAll(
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
                      );
                    },
                  ),
                ),
              ],
            ).addMargin(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding16,
            ),

          // Status
          if (isEmployee)
            TransferOrderStatusWidget(
              transferOrder: transferOrder,
            ).addPadding(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding16,
            ),

          // StatusTimeline
          if (!isEmployee)
            OrderStatusTimelineWidget(
              statusTitle: transferOrder.statusTitle,
              statuses: transferOrder.statuses,
            ).addPadding(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding10,
            ),
        ],
      ),
    );
  }

  void _makeAnAction({
    required BuildContext context,
    required WidgetRef ref,
    required TransferOrder transferOrder,
    required bool isAccept,
    required Future<void> Function() onSuccess,
  }) {
    final controller = ref.read(
      transferOrdersControllerProvider.notifier,
    );
    controller.makeAnAction(
      orderId: transferOrder.id,
      isAccept: isAccept,
      onSuccess: (
        String message,
      ) async {
        await context.showAlertDialog(
          message: message,
          dialogTypeEnum: DialogTypeEnum.success,
          onOk: () {
            onSuccess();
          },
        );
      },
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
  }
}
