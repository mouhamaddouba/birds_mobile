import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../dashboard/presentation/dashboard/models/color/color_model.dart';
import '../colors_sheet_view.dart';

class ChooseColorsWidget extends HookConsumerWidget {
  final String? title;
  final bool isSingleSelectionMode;
  final List<ColorModel>? colors;
  final void Function(
    List<ColorModel>? colors,
  )? onChanged;
  final bool isEnabled;
  final bool isColorModifier;

  const ChooseColorsWidget({
    super.key,
    this.title,
    this.colors,
    this.isSingleSelectionMode = false,
    this.onChanged,
    required this.isEnabled,
    this.isColorModifier = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final colorsState = useState<List<ColorModel>?>(
      colors,
    );

    useEffect(
      () {
        colorsState.value = colors;

        return null;
      },
      [
        colors,
      ],
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey
        .split(
          '_',
        )
        .first;

    final displayValue = colorsState.value
        ?.map(
          (element) => element.name[locale],
        )
        .toList()
        .join(
          ' - ',
        );

    return AppTextWidget(
      displayValue ?? '',
      textColor: isEnabled ? null : context.disabledColor,
      isAutoSized: true,
      withBackground: true,
      suffix: colorsState.value == null
          ? const SizedBox.shrink()
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      colorsState.value = null;

                      onChanged?.call(
                        colorsState.value,
                      );
                    },
            ),
      onWidgetTap: !isEnabled
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                widget: ColorsSheetView(
                  title: title,
                  selectedIds: colors
                          ?.map(
                            (e) => e.id,
                          )
                          .toList() ??
                      [],
                  isSingleSelectionMode: isSingleSelectionMode,
                  isColorModifier: isColorModifier,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedColor = result[AppRouterKeys.colors] as List<ColorModel>;

                colorsState.value = selectedColor;

                onChanged!.call(
                  colorsState.value,
                );
              }
            },
    );
  }
}
