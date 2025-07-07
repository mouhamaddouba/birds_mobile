import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/global_pages/app_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../models/transfer_order..dart';
import '../../../dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'product_upsert_content.dart';
import 'providers/product_upsert_controller_provider.dart';
import 'widgets/views/product_upsert_app_bar_view.dart';

class ProductUpsertPage extends ConsumerStatefulWidget {
  final Product? product;
  final Order? order;
  final TransferOrder? transferOrder;

  const ProductUpsertPage({
    super.key,
    required this.product,
    required this.order,
    required this.transferOrder,
  });

  @override
  ConsumerState<ProductUpsertPage> createState() => _ProductUpsertPageState();
}

class _ProductUpsertPageState extends ConsumerState<ProductUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          productUpsertControllerProvider.notifier,
        );
        controller.afterViewReady(
          product: widget.product,
          order: widget.order,
          transferOrder: widget.transferOrder,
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (
        bool canPop,
        dynamic result,
      ) {
        final dashboardController = ref.read(
          dashboardControllerProvider.notifier,
        );
        dashboardController.toFirsPage();
      },
      child: AppPage(
        title: ''.hardcoded,
        appBar: ProductUpsertAppBarView(),
        content: ProductUpsertContent(),
        appBarSpace: AppDimensions.marginOrPadding16,
        headerSpace: AppDimensions.height240,
        withBackgroundLogo: true,
      ),
    );
  }
}
