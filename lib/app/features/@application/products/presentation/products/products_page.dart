import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../../../../core/values/constants/app_assets.dart';
import 'products_content.dart';
import 'providers/products_controller_provider.dart';
import 'widgets/views/products_app_bar_view.dart';

class ProductsPage extends ConsumerStatefulWidget {
  const ProductsPage({
    super.key,
  });

  @override
  ConsumerState<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends ConsumerState<ProductsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          productsControllerProvider.notifier,
        );
        controller.afterViewReady(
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
      title: 'المنتجات'.hardcoded,
      appBar: ProductsAppBarView(),
      content: ProductsContent(),
      headerBackgroundImagePath: AppAssets.cartBackground,
      appBarSpace: AppDimensions.marginOrPadding16,
      headerSpace: AppDimensions.height260,
    );
  }
}
