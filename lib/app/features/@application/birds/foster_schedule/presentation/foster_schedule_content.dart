import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/foster_schedule_controller_provider.dart';
import 'widgets/views/foster_schedule_list_view.dart';

class FosterScheduleContent extends HookConsumerWidget {
  const FosterScheduleContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    useEffect(
      () {
        Future.delayed(Duration.zero, () {
          ref.read(fosterScheduleControllerProvider.notifier).afterViewReady(
            onFailure: (message, dialogTypeEnum) async {
              context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogTypeEnum,
              );
            },
          );
        });
        return null;
      },
      const [],
    );

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(fosterScheduleControllerProvider.notifier);
        controller.refresh(
          onFailure: (message, dialogTypeEnum) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      child: const CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.zero,
            ),
            sliver: FosterScheduleListView(),
          ),
        ],
      ),
    );
  }
}
