import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/orders/presentation/orders/providers/orders_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/orders/presentation/orders/routing/orders_routing.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../models/order_item.dart';

class OrderProductWidget extends ConsumerWidget {
  final Order order;
  final OrderItem orderItem;
  final Product product;

  const OrderProductWidget({
    super.key,
    required this.order,
    required this.orderItem,
    required this.product,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isImageNull = product.image == null;

    final statusText = orderItem.rejected == null
        ? 'التفاصيل'
        : orderItem.rejected == 1
            ? 'مخالف'
            : 'تم التهجيز';

    final statusColor = orderItem.rejected == null
        ? AppColors.black00
        : orderItem.rejected == 1
            ? AppColors.red05
            : AppColors.orange01;

    final iconData = orderItem.rejected == null
        ? null
        : orderItem.rejected == 1
            ? Icons.clear
            : Icons.check;

    return GestureDetector(
      onTap: () async {
        await context.ordersToProductDetails(
          productId: product.id!,
          product: product,
          order: order,
          orderItem: orderItem,
        );

        final controller = ref.read(
          ordersControllerProvider.notifier,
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
      child: AppBorderedContainerWidget(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image
            AppImageWidget(
              path: product.image?.toUrl ?? AppAssets.logo,
              width: AppDimensions.width60,
              height: AppDimensions.height60,
              isRounded: true,
              radius: AppDimensions.radius10,
              backgroundColor: AppColors.gray08,
              fit: isImageNull ? BoxFit.contain : BoxFit.cover,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  AppTextWidget(
                    product.name.toString(),
                    textColor: AppColors.black07,
                    fontSize: AppDimensions.fontSize18,
                    fontWeight: FontWeight.w700,
                  ).addMargin(
                    bottom: AppDimensions.marginOrPadding04,
                  ),

                  // Info
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Code
                      AppTextWidget(
                        'الكود: ${product.code}',
                        textColor: AppColors.black06,
                        fontSize: AppDimensions.fontSize12,
                        fontWeight: FontWeight.w400,
                        isChip: true,
                        withBackground: true,
                        backgroundRadius: AppDimensions.radius50,
                      ),

                      // Space
                      const Gap(
                        AppDimensions.marginOrPadding10,
                      ),

                      // Count
                      AppTextWidget(
                        'العدد: ${orderItem.quantity.toString()}',
                        textColor: AppColors.black06,
                        fontSize: AppDimensions.fontSize12,
                        fontWeight: FontWeight.w400,
                        isChip: true,
                        withBackground: true,
                        backgroundRadius: AppDimensions.radius08,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Spacer
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Status [null, rejected, prepared]
            SizedBox(
              height: AppDimensions.height22,
              child: AppTextWidget(
                statusText,
                textColor: AppColors.white01,
                fontSize: AppDimensions.fontSize09,
                fontWeight: FontWeight.bold,
                withBackground: true,
                isFlexible: true,
                isCenterVertical: true,
                backgroundColor: statusColor,
                backgroundRadius: AppDimensions.radius05,
                suffix: iconData == null
                    ? null
                    : AppIconWidget(
                        iconData: iconData,
                        color: AppColors.white01,
                        size: AppDimensions.width16,
                      ),
              ),
            ),
          ],
        ).addMargin(
          start: AppDimensions.marginOrPadding10,
          top: AppDimensions.marginOrPadding10,
          end: AppDimensions.marginOrPadding10,
          bottom: AppDimensions.marginOrPadding10,
        ),
      ),
    );
  }
}
