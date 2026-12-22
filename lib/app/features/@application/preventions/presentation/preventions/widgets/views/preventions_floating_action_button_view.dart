import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/preventions/providers/preventions_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/preventions/routing/preventions_routing.dart';
import 'package:flutter/material.dart';
import 'package:birds_mobile/app/global_widgets/app_fab_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../core/values/app_colors.dart';
import '../../../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';

class PreventionsFloatingActionButtonView extends ConsumerWidget {
  const PreventionsFloatingActionButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppFabWidget(
      backgroundColor: context.theme.primaryColor,
      clipBehavior: Clip.hardEdge,
      child: AppIconWidget(
        iconData: Icons.add,
        color: AppColors.white01,
      ),
      onPressed: () async {
        final healthInfo = ref
            .read(
              healthDashboardControllerProvider,
            )
            .healthInfo;

        await context.preventionsToPreventionUpsert(
          prevention: null,
          preventionTypes: healthInfo.preventionTypes,
        );

        final controller = ref.watch(
          preventionsControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            message,
            dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );
  }
}
