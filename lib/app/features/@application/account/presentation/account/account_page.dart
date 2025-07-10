import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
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
import 'account_content.dart';
import 'providers/account_controller_provider.dart';

class AccountPage extends ConsumerStatefulWidget {
  const AccountPage({
    super.key,
  });

  @override
  ConsumerState<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends ConsumerState<AccountPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          accountControllerProvider.notifier,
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
      child: AppBasePage(
        appBar: AppProfileAppBarWidget(
          titleAppBar: 'الحساب',
        ),
        content: AccountContent(),
      ),
    );
  }
}
