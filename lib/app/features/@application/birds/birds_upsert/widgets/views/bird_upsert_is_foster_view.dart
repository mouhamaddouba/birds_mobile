import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_switch_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/bird_upsert_controller_provider.dart';
import 'package:flutter/widgets.dart';

class BirdUpsertIsFosterView extends HookConsumerWidget {
  const BirdUpsertIsFosterView({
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

    final bird = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    return Row(
      children: [
        Expanded(
          child: AppTextWidget(
            context.localization.isFoster,
          ),
        ),
        AppSwitchWidget(
          isEnabled: isEditingMode,
          initialValue: bird.isFoster,
          onChanged: (value) {
            final currentBird = ref
                .read(
                  birdUpsertControllerProvider,
                )
                .bird;

            final controller = ref.read(
              birdUpsertControllerProvider.notifier,
            );

            controller.updateBird(
              value: currentBird.copyWith(
                isFoster: value,
              ),
            );
          },
        ),
      ],
    );
  }
}
