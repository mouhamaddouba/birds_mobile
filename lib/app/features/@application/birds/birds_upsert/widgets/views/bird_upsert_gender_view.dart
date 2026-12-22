import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/gender_enum.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';

import '../../providers/bird_upsert_controller_provider.dart';
import '../../providers/bird_upsert_gender_translation_provider.dart';

class BirdUpsertGenderView extends HookConsumerWidget {
  const BirdUpsertGenderView({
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

    final genderState = useState<GenderEnum?>(
      GenderEnum.fromKey(
        bird.sex,
      ),
    );

    useEffect(() {
      genderState.value = GenderEnum.fromKey(bird.sex);
      return null;
    }, [bird.sex]);

    // Gender selection label and widget
    return AppLabelValueWidget(
      label: context.localization.sex,
      valueWidget: AppDropDownWidget<GenderEnum>(
        value: genderState.value,
        items: GenderEnum.types,
        isEnabled: isEditingMode,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            ref.watch(
              birdUpsertGenderTranslationProvider(
                GenderEnum.values[index].key,
              ),
            ),
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          ref.watch(
            birdUpsertGenderTranslationProvider(
              genderState.value?.key ?? '',
            ),
          ),
          textColor: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
            color: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          ),
        ),
        onChanged: (
          GenderEnum? value,
        ) {
          genderState.value = value;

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
              sex: value?.key,
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
