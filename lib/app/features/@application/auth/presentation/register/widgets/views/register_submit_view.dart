import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';

import '../../providers/register_controller_provider.dart';

class RegisterSubmitView extends ConsumerWidget {
  const RegisterSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      registerControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const AppProgressWidget();
    }

    return AppButtonWidget(
      text:   context.localization.createAccount,
      isGradient: false,
      radius: AppDimensions.radius12,
      onPressed: () {
        final controller = ref.read(
          registerControllerProvider.notifier,
        );
        controller.register(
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
}
