import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_switch_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:flutter/widgets.dart';

import '../../providers/birds_controller_provider.dart';

class BirdsActionView extends HookConsumerWidget {
  const BirdsActionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppSwitchWidget(
      isTextFirst: true,
      initialValue: false,
      text: context.localization.foster,
      onChanged: (value) {
        final controller = ref.read(
          birdsControllerProvider.notifier,
        );
        controller.toggleIsFoster(
          isFoster: value,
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
