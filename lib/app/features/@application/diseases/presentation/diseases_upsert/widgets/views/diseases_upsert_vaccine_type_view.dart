import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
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
import '../../../../models/disease.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseaseUpsertDiseaseTypeView extends HookConsumerWidget {
  const DiseaseUpsertDiseaseTypeView({
    super.key,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final isEditingMode = ref.watch(
      diseaseUpsertControllerProvider.select(
            (value) => value.isEditingMode,
      ),
    );

    final diseaseTypes = ref.watch(
      diseaseUpsertControllerProvider.select(
            (value) => value.diseaseTypes,
      ),
    );

    var disease = ref
        .read(
      diseaseUpsertControllerProvider,
    )
        .disease;

    final itemState = useState<DiseaseType?>(
      DiseaseType.fromKey(
        diseaseTypes,
        disease.diseaseType?.id ?? 0,
      ),
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;


    return AppLabelValueWidget(
      label: context.localization.diseaseType,
      valueWidget: AppDropDownWidget<DiseaseType>(
        isEnabled: isEditingMode,
        value: itemState.value,
        items: diseaseTypes,
        // isEnabled: isEditingMode,
        builder: (
            BuildContext context,
            int index,
            ) {
          return AppTextWidget(
            diseaseTypes[index].name[locale] ?? '',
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
            DiseaseType? value,
            ) {
          itemState.value = value;

          disease = ref
              .read(
            diseaseUpsertControllerProvider,
          )
              .disease;

          final controller = ref.read(
            diseaseUpsertControllerProvider.notifier,
          );
          controller.updateDisease(
            value: disease.copyWith(
              diseaseType: value,
              diseaseTypeId: value?.id,
            ),
          );
        },
      ),
    );
  }
}
