import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/date_time_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../enums/order_status_enum.dart';

class OrderStatusTimelineWidget extends HookConsumerWidget {
  final String statusTitle;
  final Map<String, String?> statuses;

  const OrderStatusTimelineWidget({
    super.key,
    required this.statusTitle,
    required this.statuses,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isExpandedState = useState<bool>(
      false,
    );

    final orderStatusEnum = OrderStatusEnum.fromCode(
      statusTitle,
    );

    final pendingDate = statuses[OrderStatusEnum.pending.code] ?? '';
    final acceptedDate = statuses[OrderStatusEnum.accepted.code] ?? '';
    final readyDate = statuses[OrderStatusEnum.ready.code] ?? '';
    final shippedDate = statuses[OrderStatusEnum.shipped.code] ?? '';
    final deliveredDate = statuses[OrderStatusEnum.delivered.code] ?? '';
    final canceledDate = statuses[OrderStatusEnum.canceled.code] ?? '';

    final isCancelled = orderStatusEnum.code == OrderStatusEnum.canceled.code;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status
        AppTextWidget(
          'حالة الطلب'.hardcoded,
          // textColor: AppColors.black07,
          // fontSize: AppDimensions.fontSize14,
          // fontWeight: FontWeight.w300,
          withBackground: true,
          backgroundColor: AppColors.white01,
          backgroundVerticalPadding: AppDimensions.zero,
          suffix: AppIconWidget(
            iconData: isExpandedState.value ? Icons.arrow_drop_up : Icons.arrow_drop_down,
            // color: filterStatus == order.statusTitle ? context.theme.colorScheme.primary : AppColors.black01,
            size: AppDimensions.iconSize20,
          ),
          onWidgetTap: () {
            isExpandedState.value = !isExpandedState.value;
          },
        ).addMargin(
          bottom: AppDimensions.zero,
        ),

        // Timeline
        if (isExpandedState.value)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Accepted
              if (!isCancelled)
                _getStatusWidget(
                  orderStatusEnum: orderStatusEnum,
                  iconPath: AppAssets.accepted,
                  statusEnum: OrderStatusEnum.accepted,
                  date: acceptedDate,
                ),

              // Divider
              if (!isCancelled)
                _getVerticalDivider(
                  isActive: readyDate.isNotEmpty,
                ),

              // Ready
              if (!isCancelled)
                _getStatusWidget(
                  orderStatusEnum: orderStatusEnum,
                  iconPath: AppAssets.ready,
                  statusEnum: OrderStatusEnum.ready,
                  date: readyDate,
                ),

              // Divider
              if (!isCancelled)
                _getVerticalDivider(
                  isActive: shippedDate.isNotEmpty,
                ),

              // Shipped
              if (!isCancelled)
                _getStatusWidget(
                  orderStatusEnum: orderStatusEnum,
                  iconPath: AppAssets.shipped,
                  statusEnum: OrderStatusEnum.shipped,
                  date: shippedDate,
                ),

              // Divider
              if (!isCancelled)
                _getVerticalDivider(
                  isActive: deliveredDate.isNotEmpty,
                ),

              // Delivered
              if (!isCancelled)
                _getStatusWidget(
                  orderStatusEnum: orderStatusEnum,
                  iconPath: AppAssets.delivered,
                  statusEnum: OrderStatusEnum.delivered,
                  date: deliveredDate,
                ).addMargin(
                  bottom: AppDimensions.marginOrPadding20,
                ),

              // Cancelled
              if (isCancelled)
                _getStatusWidget(
                  orderStatusEnum: orderStatusEnum,
                  iconPath: AppAssets.accepted,
                  statusEnum: OrderStatusEnum.canceled,
                  date: canceledDate,
                  activeColor: AppColors.red05,
                ).addMargin(
                  bottom: AppDimensions.marginOrPadding20,
                )
            ],
          ).addMargin(
            start: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
          ),
      ],
    );
  }

  Widget _getStatusWidget({
    required OrderStatusEnum orderStatusEnum,
    required String iconPath,
    required OrderStatusEnum statusEnum,
    required String date,
    Color activeColor = AppColors.green05,
  }) {
    // final isActive = orderStatusEnum.displayOrder >= statusEnum.displayOrder;
    final isActive = date.isNotEmpty;

    return SizedBox(
      height: AppDimensions.height50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          AppImageWidget(
            path: iconPath,
            width: AppDimensions.width50,
            height: AppDimensions.height50,
            fit: BoxFit.contain,
            isRounded: true,
            border: Border.all(
              color: isActive ? activeColor : AppColors.gray10,
            ),
          ),

          // Description
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Description
                AppTextWidget(
                  statusEnum.description,
                  fontSize: AppDimensions.fontSize16,
                  fontWeight: FontWeight.w500,
                  maxLines: 1,
                ).addMargin(
                  start: AppDimensions.marginOrPadding10,
                  bottom: AppDimensions.marginOrPadding06,
                ),

                // Next description
                AppTextWidget(
                  statusEnum.nextDescription,
                  textColor: AppColors.black07,
                  fontSize: AppDimensions.fontSize14,
                  fontWeight: FontWeight.w300,
                  maxLines: 1,
                ).addMargin(
                  start: AppDimensions.marginOrPadding10,
                ),
              ],
            ),
          ),

          // Date
          AppTextWidget(
            JiffyExtensions.parseOrNowNullable(
                  date,
                )?.dateTime.toString().toDate() ??
                '',
            textColor: AppColors.black01,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w400,
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  Widget _getVerticalDivider({
    required bool isActive,
  }) {
    return Container(
      width: AppDimensions.width01,
      height: AppDimensions.marginOrPadding20,
      color: isActive ? AppColors.green05 : AppColors.gray10,
    ).addMargin(
      start: AppDimensions.width25,
    );
  }
}
