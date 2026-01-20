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

class VaccineUpsertFrequencyView extends HookConsumerWidget {
  const VaccineUpsertFrequencyView({
    super.key,
  });

  static const List<String> frequencyOptions = [
    'daily',
    'bidaily',
    'weekly',
    'biweekly',
    'monthly',
    'bimonthly',
    'half_year',
    'yearly',
  ];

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

    // If current frequency is not in list (e.g. empty or null), treat as null selection
    final currentFrequency = vaccine.frequency;
    final selectedFrequency = frequencyOptions.contains(currentFrequency) ? currentFrequency : null;

    final itemState = useState<String?>(selectedFrequency);

    // Sync state if external change happens (though less likely in this flow)
    useEffect(
      () {
        if (frequencyOptions.contains(currentFrequency)) {
          itemState.value = currentFrequency;
        }
        return null;
      },
      [currentFrequency],
    );

    return AppLabelValueWidget(
      label: context.localization.frequency,
      valueWidget: AppDropDownWidget<String>(
        isEnabled: isEditingMode,
        value: itemState.value,
        items: frequencyOptions,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            frequencyOptions[index],
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          itemState.value ?? context.localization.select, // Fallback to "Select"
          textColor: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
            color: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          ),
        ),
        onChanged: (
          String? value,
        ) {
          itemState.value = value;
          final controller = ref.read(
            vaccineUpsertControllerProvider.notifier,
          );
          controller.updateFrequency(
            value: value,
          );
        },
      ),
    );
  }
}
