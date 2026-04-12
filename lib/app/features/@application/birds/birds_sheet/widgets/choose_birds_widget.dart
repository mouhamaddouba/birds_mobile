import 'dart:math';

import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../@application/birds/birds/models/bird.dart';
import '../birds_sheet_view.dart';

class ChooseBirdsWidget extends HookConsumerWidget {
  final String? title;
  final String? sex;
  final String? departmentsCodes;
  final bool isSingleSelectionMode;
  final List<Bird>? birds;
  final void Function(
    List<Bird>? birds,
  )? onChanged;
  final bool isEnabled;
  final bool? isFoster;

  const ChooseBirdsWidget({
    super.key,
    this.title,
    this.sex,
    this.departmentsCodes,
    this.birds,
    this.isSingleSelectionMode = false,
    this.onChanged,
    required this.isEnabled,
    this.isFoster,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    final birdsState = useState<List<Bird>?>(
      birds,
    );

    useEffect(
      () {
        birdsState.value = birds;

        return () {};
      },
      [
        birds,
      ],
    );

    final currentBirds = birdsState.value;
    final name = (currentBirds == null || currentBirds.isEmpty)
        ? ''
        : currentBirds.map(
            (
              element,
            ) {
              return element.ringNumber.isEmpty
                  ? '${element.color?.name[locale] ?? ''} (${element.hatchYear})'
                  : '${element.ringNumber} (${element.hatchYear})';
            },
          ).join(
            ' - ',
          );

    return AppTextWidget(
      name,
      textColor: isEnabled ? null : context.disabledColor,
      isAutoSized: true,
      withBackground: true,
      suffix: birdsState.value == null
          ? AppIconWidget(
              iconData: Icons.arrow_drop_down_outlined,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
            )
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      birdsState.value = null;

                      onChanged?.call(
                        birdsState.value,
                      );
                    },
            ),
      onWidgetTap: !isEnabled
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                widget: BirdsSheetView(
                  sex: sex,
                  title: title,
                  selectedIds: birds
                          ?.map(
                            (e) => e.id,
                          )
                          .toList() ??
                      [],
                  isSingleSelectionMode: isSingleSelectionMode,
                  isFoster: isFoster,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedBird = result[AppRouterKeys.birds] as List<Bird>;

                birdsState.value = selectedBird;

                onChanged!.call(
                  birdsState.value,
                );
              }
            },
    );
  }
}
