import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/providers/vaccine_upsert_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_drop_down_widget.dart';
import '../../../../../../../global_widgets/app_text_widget.dart';
import '../../../../../birds/core/enum/frequency_enum.dart';
import '../../../../../birds/birds/providers/frequency_translation_provider.dart';

class VaccineUpsertFrequencyView extends HookConsumerWidget {
  const VaccineUpsertFrequencyView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final vaccine = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.vaccine,
      ),
    );

    final itemState = useState<FrequencyEnum?>(
      FrequencyEnum.fromKey(
        vaccine.frequency ?? '',
      ),
    );

    useEffect(
      () {
        itemState.value = FrequencyEnum.fromKey(vaccine.frequency ?? '');
        return null;
      },
      [
        vaccine.frequency,
      ],
    );

    return AppLabelValueWidget(
      label: context.localization.frequency,
      valueWidget: AppDropDownWidget<FrequencyEnum>(
        value: itemState.value,
        items: FrequencyEnum.types,
        isEnabled: isEditingMode,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            ref.watch(
              frequencyTranslationProvider(
                FrequencyEnum.types[index].key,
              ),
            ),
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          ref.watch(
            frequencyTranslationProvider(
              itemState.value?.key ?? '',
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
          FrequencyEnum? value,
        ) {
          itemState.value = value;
          final controller = ref.read(
            vaccineUpsertControllerProvider.notifier,
          );
          controller.updateFrequency(
            value: value?.key,
          );
        },
      ),
    );
  }
}
