import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../@application/birds/birds/models/bird.dart';
import '../birds_sheet_view.dart';

class ChooseBirdsWidget extends HookConsumerWidget {
  final String? title;
  final String? sex;
  final String? departmentsCodes;
  final bool isSingleSelectionMode;
  final List<Bird>? birds;
  final void Function(
    List<Bird>? bird,
  )? onChanged;
  final bool isEnabled;

  const ChooseBirdsWidget({
    super.key,
    this.title,
    this.sex,
    this.departmentsCodes,
    this.birds,
    this.isSingleSelectionMode = false,
    this.onChanged,
    required this.isEnabled,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final birdState = useState<List<Bird>?>(
      birds,
    );

    useEffect(
      () {
        birdState.value = birds;

        return () {};
      },
      [
        birds,
      ],
    );

    return AppTextWidget(
      birdState.value
              ?.map(
                (e) => e.ringNumber,
              )
              .toList()
              .join(' , ') ??
          '',
      textColor: isEnabled ? null : context.disabledColor,
      isAutoSized: true,
      withBackground: true,
      suffix: birdState.value == null
          ? SizedBox.shrink()
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      birdState.value = null;

                      onChanged?.call(
                        birdState.value,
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
                  selectedIds: [],
                  isSingleSelectionMode: isSingleSelectionMode,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedBird = result[AppRouterKeys.birds] as List<Bird>;

                birdState.value = selectedBird;

                onChanged!.call(
                  birdState.value,
                );
              }
            },
    );
  }
}
