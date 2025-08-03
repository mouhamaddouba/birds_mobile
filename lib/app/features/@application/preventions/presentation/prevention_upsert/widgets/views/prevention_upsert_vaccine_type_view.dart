import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/preventions/presentation/prevention_upsert/providers/prevention_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../../../l10n/app_localization.dart';
import '../../../../../../../core/storage/app_storage.dart';
import '../../../../../../../core/storage/app_storage_provider.dart';
import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_drop_down_widget.dart';
import '../../../../../../../global_widgets/app_text_widget.dart';
import '../../../../models/prevention.dart';

class PreventionUpsertPreventionTypeView extends HookConsumerWidget {
  const PreventionUpsertPreventionTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final preventionTypes = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.preventionTypes,
      ),
    );

    var prevention = ref
        .read(
          preventionUpsertControllerProvider,
        )
        .prevention;

    final itemState = useState<PreventionType?>(
      PreventionType.fromKey(
        preventionTypes,
        prevention.preventionType.id ,
      ),
    );

    final localeKey = ref
        .read(
          appStorageProvider,
        )
        .read(
          key: AppStorageKeys.localeKey,
          defaultValue: AppLocalization.arabicLocale,
        );

    final locale = localeKey.split('_').first;

    return AppLabelValueWidget(
      label: context.localization.preventionType,
      valueWidget: AppDropDownWidget<PreventionType>(
        isEnabled: isEditingMode,
        value: itemState.value,
        items: preventionTypes,
        // isEnabled: isEditingMode,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            preventionTypes[index].name[locale] ?? '',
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
          PreventionType? value,
        ) {
          itemState.value = value;

          prevention = ref
              .read(
                preventionUpsertControllerProvider,
              )
              .prevention;

          final controller = ref.read(
            preventionUpsertControllerProvider.notifier,
          );
          controller.updatePrevention(
            value: prevention.copyWith(
              preventionType: value,
              preventionTypeId: value?.id,
            ),
          );
        },
      ),
    );
  }
}
