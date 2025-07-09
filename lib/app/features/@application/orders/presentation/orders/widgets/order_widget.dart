import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get_time_ago/get_time_ago.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart' show AppColors;
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:bird_matching_app/app/features/@application/orders/presentation/orders/providers/orders_controller_provider.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_divider_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../enums/order_status_enum.dart';
import 'order/order_status_timeline_widget.dart';
import 'order/order_status_widget.dart';
import 'order_product_widget.dart';
import 'user_widget.dart';

class OrderWidget extends ConsumerWidget {
  final Order order;

  const OrderWidget({
    super.key,
    required this.order,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEmployee = ref.watch(
      ordersControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    final statusEnum = OrderStatusEnum.fromCode(
      order.statusTitle,
    );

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
                      order.orderTitle,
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
                  bottom: AppDimensions.marginOrPadding10,
                ),

                // Employee
                if (!isEmployee && order.employee != null)
                  UserWidget(
                    name: order.employee!.name,
                    address: order.employee!.marking?.name['ar'] ?? '',
                    image: order.employee!.image?.toUrl,
                  ).addPadding(
                    bottom: AppDimensions.marginOrPadding04,
                  ),

                // User
                if (isEmployee && order.user != null)
                  UserWidget(
                    name: order.user!.name ?? '',
                    address: order.user!.marking?.name['ar'] ?? '',
                    image: order.user!.image?.toUrl,
                  ).addPadding(
                    bottom: AppDimensions.marginOrPadding04,
                  ),

                if (order.employee != null)
                  AppDividerWidget().addPadding(
                    bottom: AppDimensions.marginOrPadding02,
                  ),

                // Date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Data
                    AppTextWidget(
                      order.createdAt.toString().toDate(
                            formatType: DateTimeTypeEnum.dateFormat06,
                          ),
                      textColor: AppColors.black05,
                      fontWeight: FontWeight.w500,
                    ),

                    // Ago
                    if (statusEnum.code == OrderStatusEnum.pending.code)
                      AppTextWidget(
                        GetTimeAgo.parse(
                          order.createdAt,
                        ),
                        textColor: AppColors.orange02,
                        fontWeight: FontWeight.w600,
                      ),

                    // Status
                    if (statusEnum.code != OrderStatusEnum.pending.code)
                      AppTextWidget(
                        statusEnum.description,
                        textColor: AppColors.orange02,
                        fontWeight: FontWeight.w600,
                      ),
                  ],
                ).addPadding(
                  bottom: AppDimensions.marginOrPadding08,
                ),
              ],
            ).addPadding(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
            ),
          ),

          // Products
          Column(
            children: [
              // Space
              Gap(
                AppDimensions.marginOrPadding16,
              ),

              for (var index = 0; index < order.items.length; ++index)
                OrderProductWidget(
                  order: order,
                  orderItem: order.items[index],
                  product: order.items[index].product!,
                ).addPadding(
                  bottom: AppDimensions.marginOrPadding16,
                ),
            ],
          ).addPadding(
            start: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
          ),

          // Divider
          AppDividerWidget(
            topValue: AppDimensions.zero,
            bottomValue: isEmployee ? AppDimensions.marginOrPadding16 : AppDimensions.marginOrPadding10,
          ).addPadding(
            start: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
          ),

          // Status
          if (isEmployee)
            OrderStatusWidget(
              order: order,
            ).addPadding(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding16,
            ),

          // StatusTimeline
          if (!isEmployee)
            OrderStatusTimelineWidget(
              statusTitle: order.statusTitle,
              statuses: order.statuses,
            ).addPadding(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding10,
            ),
        ],
      ),
    );
  }
}
