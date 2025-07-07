import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../../../../core/values/constants/app_assets.dart';
import '../../../../../global_pages/app_page.dart';
import '../../../../../global_widgets/app_profile_app_bar_widget.dart';
import '../../../dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'cart_content.dart';
import 'providers/cart_controller_provider.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({
    super.key,
  });

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          cartControllerProvider.notifier,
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
        title: 'عربة النقل'.hardcoded,
        appBar: AppProfileAppBarWidget(),
        content: CartContent(),
        headerBackgroundImagePath: AppAssets.cartBackground,
        appBarSpace: AppDimensions.marginOrPadding30,
        headerSpace: AppDimensions.height160,
        withBackgroundLogo: true,
      ),
    );
  }
}
