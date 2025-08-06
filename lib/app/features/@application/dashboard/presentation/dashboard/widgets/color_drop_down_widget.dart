import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/storage/app_storage_provider.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/l10n/app_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../birds/birds_upsert/providers/bird_upsert_controller_provider.dart';

class ColorDropDownWidget extends HookConsumerWidget {
  final ColorModel? color;
  final void Function(
    ColorModel? color,
  ) onChange;

  const ColorDropDownWidget({
    super.key,
    required this.color,
    required this.onChange,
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

    var bird = ref
        .read(
          birdUpsertControllerProvider,
        )
        .bird;

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.colors,
      ),
    );

    final itemState = useState<ColorModel?>(
      ColorModel.fromKey(
        items,
        bird?.color.id ?? 0,
      ),
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    return AppLabelValueWidget(
      valueWidget: AppDropDownWidget<ColorModel>(
        value: itemState.value,
        items: items,
        isEnabled: isEditingMode,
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
          ColorModel? value,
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
          controller.updateBird(
            value: bird.copyWith(
              colorId: value?.id,
            ),
          );
        },
      ),
    );
  }
}
