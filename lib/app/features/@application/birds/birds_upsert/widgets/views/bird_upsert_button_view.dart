import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';

import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertButtonView extends HookConsumerWidget {
  const BirdUpsertButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    if (!isEditingMode) {
      return SizedBox(
        height: AppDimensions.marginOrPadding20,
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Space
          Gap(
            AppDimensions.marginOrPadding36,
          ),

          // Submit
          AppButtonWidget(
            text: context.localization.save,
            isGradient: false,
            color: isEditingMode ? context.theme.colorScheme.primary : context.theme.disabledColor,
            onPressed: () {
              final bird = ref
                  .read(
                    birdUpsertControllerProvider,
                  )
                  .bird;

              final controller = ref.read(
                birdUpsertControllerProvider.notifier,
              );
              controller.upsert(
                onSuccess: (
                  String message,
                ) async {
                  await context.showAlertDialog(
                      message: message,
                      dialogTypeEnum: DialogTypeEnum.success,
                      onOk: () {
                        context.pop();
                        context.pop();

                        final dashboardController = ref.read(
                          birdUpsertControllerProvider.notifier,
                        );
                        // dashboardController.updateCurrentPageKey(
                        //   value: DashboardPageEnum.home.key,
                        // );
                      });
                },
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
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding32,
          ),
        ],
      ),
    );
  }
}
