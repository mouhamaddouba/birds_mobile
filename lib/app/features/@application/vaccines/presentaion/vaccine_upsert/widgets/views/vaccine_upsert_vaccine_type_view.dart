import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/providers/vaccine_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../../../l10n/app_localization.dart';
import '../../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../../core/storage/app_storage.dart';
import '../../../../../../../core/storage/app_storage_provider.dart';
import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_drop_down_widget.dart';
import '../../../../../../../global_widgets/app_text_widget.dart';
import '../../../model/vaccine.dart';

class VaccineUpsertVaccineTypeView extends HookConsumerWidget {
  const VaccineUpsertVaccineTypeView({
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

    final vaccineTypes = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.vaccineTypes,
      ),
    );

    var vaccine = ref
        .read(
          vaccineUpsertControllerProvider,
        )
        .vaccine;

    final itemState = useState<VaccineType?>(
      VaccineType.fromKey(
        vaccineTypes,
        vaccine.vaccineType?.id ?? 0,
      ),
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;


    return AppLabelValueWidget(
      label: context.localization.vaccineType,
      valueWidget: AppDropDownWidget<VaccineType>(
        isEnabled: isEditingMode,
        value: itemState.value,
        items: vaccineTypes,
        // isEnabled: isEditingMode,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            vaccineTypes[index].name[locale] ?? '',
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          itemState.value?.name[locale] ?? '',
          textColor: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
            color: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          ),
        ),
        onChanged: (
          VaccineType? value,
        ) {
          itemState.value = value;

          vaccine = ref
              .read(
                vaccineUpsertControllerProvider,
              )
              .vaccine;

          final controller = ref.read(
            vaccineUpsertControllerProvider.notifier,
          );
          controller.updateVaccine(
            value: vaccine.copyWith(
              vaccineType: value,
              vaccineTypeId: value?.id,
            ),
          );
        },
      ),
    );
  }
}
