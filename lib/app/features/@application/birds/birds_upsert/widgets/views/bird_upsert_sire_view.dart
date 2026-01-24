import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/gender_enum.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';

import '../../../birds/models/bird.dart';
import '../../../birds_sheet/widgets/choose_birds_widget.dart';
import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertSireView extends HookConsumerWidget {
  const BirdUpsertSireView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    if (isFoster) {
      return SizedBox.shrink();
    }

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final bird = ref.read(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    // Sire selection label and widget
    return AppLabelValueWidget(
      label: context.localization.sire,
      valueWidget: ChooseBirdsWidget(
        isSingleSelectionMode: true,
        title: context.localization.sire,
        birds: bird.sire == null
            ? null
            : [
                bird.sire!,
              ],
        sex: GenderEnum.cock.key,
        isEnabled: isEditingMode,
        onChanged: (
          List<Bird>? values,
        ) {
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
              sireId: values?.firstOrNull?.id,
              sire: values?.firstOrNull,
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
