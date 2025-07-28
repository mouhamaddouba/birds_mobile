import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import '../../../../../../../l10n/app_localization.dart';
import '../../../../../../core/storage/app_storage.dart';
import '../../../../../../core/storage/app_storage_provider.dart';
import '../../../../birds/birds_upsert/providers/bird_upsert_controller_provider.dart';

class MarkingDropDownWidget extends HookConsumerWidget {
  final MarkingModel? marking;
  final void Function(
    MarkingModel? marking,
  ) onChange;

  const MarkingDropDownWidget({
    super.key,
    required this.marking,
    required this.onChange,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    var bird = ref
        .read(
          birdUpsertControllerProvider,
        )
        .bird;

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.marking,
      ),
    );

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final id = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.id,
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

    final markingSelect = MarkingModel.fromKey(
      items,
      bird.markings
          .map(
            (e) => e.id,
          )
          .toList(),
    );

    final itemState = useState<MarkingModel?>(null);

    if (id != null && isEditingMode == false) {
      return Row(
        children: [
          AppTextWidget(
            markingSelect
                .map(
                  (e) => e.name[locale],
                )
                .join(
                  ' , ',
                ),
            withBackground: true,
            isExpanded: true,
          ),
        ],
      );
    }
    return AppLabelValueWidget(
      label: ''.hardcoded,
      valueWidget: AppDropDownWidget<MarkingModel>(
        value: itemState.value,
        isEnabled: isEditingMode,
        items: items,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            items[index].name[locale] ?? '',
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
          MarkingModel? value,
        ) {
          itemState.value = value;

          onChange.call(
            value,
          );

          bird = ref
              .read(
                birdUpsertControllerProvider,
              )
              .bird;

          final controller = ref.read(
            birdUpsertControllerProvider.notifier,
          );

          // controller.updateBird(
          //   value: bird.copyWith(
          //     markings: [value],
          //   ),
          // );
        },
      ),
    );
  }
}
