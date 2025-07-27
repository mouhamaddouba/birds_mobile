import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/storage/app_storage_provider.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/l10n/app_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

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
    final itemState = useState<ColorModel?>(
      color,
    );

    useEffect(
      () {
        if (color?.id != itemState.value?.id) {
          itemState.value = color;
        }

        return null;
      },
      [
        color,
      ],
    );

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.colors,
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
      valueWidget: AppDropDownWidget<ColorModel>(
        value: color,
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
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
          ),
        ),
        onChanged: (
          ColorModel? value,
        ) {
          itemState.value = value;

          onChange.call(
            value,
          );
        },
      ),
    );
  }
}
