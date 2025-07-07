import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/transfer_order..dart';
import 'package:bird_matching_app/app/global_pages/app_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../models/order_item.dart';
import '../../../../models/product.dart';
import 'product_details_content.dart';
import 'providers/product_details_controller_provider.dart';
import 'widgets/views/product_details_app_bar_view.dart';

class ProductDetailsPage extends ConsumerStatefulWidget {
  final int productId;
  final Product? product;
  final Order? order;
  final OrderItem? orderItem;
  final TransferOrder? transferOrder;
  final int quantity;

  const ProductDetailsPage({
    super.key,
    required this.productId,
    required this.product,
    required this.order,
    required this.orderItem,
    required this.transferOrder,
    required this.quantity,
  });

  @override
  ConsumerState<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends ConsumerState<ProductDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          productDetailsControllerProvider.notifier,
        );
        controller.afterViewReady(
          productId: widget.productId,
          product: widget.product,
          order: widget.order,
          orderItem: widget.orderItem,
          transferOrder: widget.transferOrder,
          quantity: widget.quantity,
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
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppPage(
      title: ''.hardcoded,
      appBar: ProductDetailsAppBarView().addMargin(
        start: AppDimensions.pageHorizontalPadding,
        end: AppDimensions.pageHorizontalPadding,
      ),
      content: ProductDetailsContent(),
      appBarSpace: AppDimensions.marginOrPadding16,
      headerSpace: AppDimensions.height240,
      pageHorizontalPadding: AppDimensions.zero,
      withBackgroundLogo: true,
      backgroundLogoBottomPadding: AppDimensions.zero,
    );
  }
}
