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

import 'app_about_content.dart';
import 'providers/app_about_controller_provider.dart';

class AppAboutPage extends ConsumerStatefulWidget {
  const AppAboutPage({
    super.key,
  });

  @override
  ConsumerState<AppAboutPage> createState() => _AppAboutPageState();
}

class _AppAboutPageState extends ConsumerState<AppAboutPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          appAboutControllerProvider.notifier,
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
      appBar: AppProfileAppBarWidget(
        titleAppBar: 'عن التطبيق',
      ),
      content: AppAboutContent(),
    );
  }
}
