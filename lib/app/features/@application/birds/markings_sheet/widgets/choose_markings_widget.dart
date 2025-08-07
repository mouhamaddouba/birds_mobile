import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../l10n/providers/app_localization_provider.dart';
import '../../birds/models/bird.dart';
import '../markings_sheet_view.dart';

class ChooseMarkingsWidget extends HookConsumerWidget {
  final String? title;
  final bool isSingleSelectionMode;
  final List<Marking>? markings;
  final void Function(
    List<Marking>? markings,
  )? onChanged;
  final bool isEnabled;

  const ChooseMarkingsWidget({
    super.key,
    this.title,
    this.markings,
    this.isSingleSelectionMode = false,
    this.onChanged,
    required this.isEnabled,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final markingsState = useState<List<Marking>?>(
      markings,
    );

    // useEffect(
    //   () {
    //     markingsState.value = markings;
    //
    //     return () {};
    //   },
    //   [
    //     markings,
    //   ],
    // );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    return AppTextWidget(
      markingsState.value?.isEmpty==true
          ? AppConstants.dashToken
          : markingsState.value
                  ?.map(
                    (e) => e.name[locale],
                  )
                  .toList()
                  .join(' - ') ??
              '',
      textColor: isEnabled ? null : context.disabledColor,
      isAutoSized: true,
      withBackground: true,
      suffix: markingsState.value == null
          ? SizedBox.shrink()
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      markingsState.value = null;

                      onChanged?.call(
                        markingsState.value,
                      );
                    },
            ),
      onWidgetTap: !isEnabled
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                widget: MarkingsSheetView(
                  selectedIds: markings
                          ?.map(
                            (e) => e.id,
                          )
                          .toList() ??
                      [],
                  isSingleSelectionMode: isSingleSelectionMode,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedMarking = result[AppRouterKeys.markings] as List<Marking>;

                markingsState.value = selectedMarking;

                onChanged!.call(
                  markingsState.value,
                );
              }
            },
    );
  }
}
