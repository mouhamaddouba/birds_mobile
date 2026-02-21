import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_gender_translation_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/gender_enum.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/providers/pedigree_list_controller_provider.dart';

class PedigreeGenderView extends HookConsumerWidget {
  final bool showLabel;

  const PedigreeGenderView({
    super.key,
    this.showLabel = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final sex = ref.watch(
      pedigreeListControllerProvider.select(
        (value) => value.sex,
      ),
    );

    final isLoading = ref.watch(
      pedigreeListControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final genderState = useState<GenderEnum?>(
      sex.isEmpty ? null : GenderEnum.fromKey(sex),
    );

    useEffect(
      () {
        genderState.value = sex.isEmpty ? null : GenderEnum.fromKey(sex);
        return null;
      },
      [
        sex,
      ],
    );

    final valueWidget = AppDropDownWidget<GenderEnum>(
      isEnabled: !isLoading,
      value: genderState.value,
      items: GenderEnum.types,
      builder: (
        BuildContext context,
        int index,
      ) {
        return AppTextWidget(
          ref.watch(
            birdsGenderTranslationProvider(
              GenderEnum.values[index].key,
            ),
          ),
          withBackground: true,
          backgroundVerticalPadding: AppDimensions.marginOrPadding10,
        );
      },
      selectedItem: AppTextWidget(
        genderState.value == null
            ? context.localization.all
            : ref.watch(
                birdsGenderTranslationProvider(
                  genderState.value!.key,
                ),
              ),
        textColor: context.theme.colorScheme.onSurface,
        withBackground: true,
        backgroundColor: context.theme.cardColor,
        suffix: AppIconWidget(
          iconData: Icons.arrow_drop_down_rounded,
          color: context.theme.colorScheme.onSurface,
        ),
      ),
      onChanged: (
        GenderEnum? value,
      ) {
        genderState.value = value;

        final controller = ref.read(
          pedigreeListControllerProvider.notifier,
        );

        controller.updateFilter(
          sex: value?.key ?? '',
          onFailure: (
            message,
            dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );

    if (!showLabel) {
      return valueWidget;
    }

    return AppLabelValueWidget(
      label: context.localization.sex,
      valueWidget: valueWidget,
    );
  }
}
