import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_app_bar_view.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:birds_mobile/app/global_widgets/app_fab_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import 'birds_content.dart';
import 'providers/birds_controller_provider.dart';

class BirdsPage extends ConsumerStatefulWidget {
  const BirdsPage({
    super.key,
  });

  @override
  ConsumerState<BirdsPage> createState() => _BirdsPageState();
}

class _BirdsPageState extends ConsumerState<BirdsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          birdsControllerProvider.notifier,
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
    final isFoster = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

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
        withHorizontalPadding: false,
        appBar: BirdsAppBarView(),
        content: BirdsContent(),
        floatingActionButton: AppFabWidget(
          backgroundColor: context.theme.primaryColor,
          clipBehavior: Clip.hardEdge,
          child: AppIconWidget(
            iconData: Icons.add,
            color: AppColors.white01,
          ),
          onPressed: () {
            context.birdsToUpsertBird(
              id: null,
              isFoster: isFoster,
            );
          },
        ),
      ),
    );
  }
}
