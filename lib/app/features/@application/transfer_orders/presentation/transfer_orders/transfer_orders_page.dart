import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_pages/app_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_profile_app_bar_widget.dart';

import '../../../dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'providers/transfer_orders_controller_provider.dart';
import 'transfer_orders_content.dart';

class TransferOrdersPage extends ConsumerStatefulWidget {
  const TransferOrdersPage({
    super.key,
  });

  @override
  ConsumerState<TransferOrdersPage> createState() => _TransferOrdersPageState();
}

class _TransferOrdersPageState extends ConsumerState<TransferOrdersPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          transferOrdersControllerProvider.notifier,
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
        title: 'طلبات النقل'.hardcoded,
        appBar: AppProfileAppBarWidget(),
        content: TransferOrdersContent(),
        headerBackgroundImagePath: AppAssets.transferBackground,
      ),
    );
  }
}
