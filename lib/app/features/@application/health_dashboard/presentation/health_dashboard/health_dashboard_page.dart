import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import 'health_dashboard_content.dart';
import 'providers/health_dashboard_controller_provider.dart';
import 'widgets/views/health_dashboard_app_bar_view.dart';

class HealthDashboardPage extends ConsumerStatefulWidget {
  const HealthDashboardPage({
    super.key,
  });

  @override
  ConsumerState<HealthDashboardPage> createState() => _HealthDashboardPageState();
}

class _HealthDashboardPageState extends ConsumerState<HealthDashboardPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          healthDashboardControllerProvider.notifier,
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
    return AppBasePage(
      appBar: HealthDashboardAppBarView(),
      content: HealthDashboardContent(),
      withHorizontalPadding: false,
    );
  }
}
