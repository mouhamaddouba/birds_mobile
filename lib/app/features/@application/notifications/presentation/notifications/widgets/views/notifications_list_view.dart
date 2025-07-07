import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../../../core/values/app_colors.dart';
import '../../../../../../../global_widgets/app_divider_widget.dart';
import '../../hooks/notifications_scroll_controller_hook.dart';
import '../../providers/notification_index_provider.dart';
import '../../providers/notifications_controller_provider.dart';
import '../notification_widget.dart';

class NotificationsListView extends HookConsumerWidget {
  const NotificationsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scrollController = useScrollController();

    useNotificationsScrollController(
      ref: ref,
      onError: (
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

    final viewModels = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    return ListView.separated(
      scrollDirection: Axis.vertical,
      padding: const EdgeInsetsDirectional.only(
        start: AppDimensions.marginOrPadding16,
        top: AppDimensions.marginOrPadding16,
        end: AppDimensions.marginOrPadding16,
        bottom: AppDimensions.marginOrPadding200,
      ),
      shrinkWrap: true,
      controller: scrollController,
      itemCount: viewModels.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return ProviderScope(
          overrides: [
            notificationIndexProvider.overrideWithValue(
              index,
            ),
          ],
          child: const NotificationWidget(),
        );
      },
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return AppDividerWidget(
          color: AppColors.gray10,
          topValue: AppDimensions.marginOrPadding16,
          bottomValue: AppDimensions.marginOrPadding16,
        );
      },
    );
  }
}
