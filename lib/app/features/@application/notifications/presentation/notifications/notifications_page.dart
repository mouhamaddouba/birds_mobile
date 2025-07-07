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
import 'notifications_content.dart';
import 'providers/notifications_controller_provider.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({
    super.key,
  });

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          notificationsControllerProvider.notifier,
        );

        controller.getAll(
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
      title: 'الاشعارات'.hardcoded,
      appBar: AppProfileAppBarWidget(
        withNotifications: false,
      ),
      content: NotificationsContent(),
      headerBackgroundImagePath: AppAssets.accountBackground,
      appBarSpace: AppDimensions.marginOrPadding30,
      headerSpace: AppDimensions.height160,
      titleSpace: AppDimensions.marginOrPadding30,
    );
  }
}
