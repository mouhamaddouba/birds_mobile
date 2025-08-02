import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/routing/vaccines_routing.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';

import '../../providers/vaccines_controller_provider.dart';

class VaccinesFloatingActionButtonView extends ConsumerWidget {
  const VaccinesFloatingActionButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return FloatingActionButton(
      backgroundColor: context.theme.floatingActionButtonTheme.backgroundColor,
      heroTag: 'VaccinesFloatingActionButtonView',
      onPressed: () async {
        // await context.toVaccineUpsert(
        //   vaccine: null,
        // );

        final controller = ref.read(
          vaccinesControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      child: AppIconWidget(
        iconData: Icons.add,
        color: context.theme.floatingActionButtonTheme.foregroundColor,
      ),
    );
  }
}
