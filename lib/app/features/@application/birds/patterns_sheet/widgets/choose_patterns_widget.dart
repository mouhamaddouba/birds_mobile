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
import '../../birds/models/bird.dart';
import '../patterns_sheet_view.dart';

class ChoosePatternsWidget extends HookConsumerWidget {
  final String? title;
  final bool isSingleSelectionMode;
  final List<Pattern>? patterns;
  final void Function(
    List<Pattern>? patterns,
  )? onChanged;
  final bool isEnabled;

  const ChoosePatternsWidget({
    super.key,
    this.title,
    this.patterns,
    this.isSingleSelectionMode = false,
    this.onChanged,
    required this.isEnabled,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final patternsState = useState<List<Pattern>?>(
      patterns,
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    // Display selected patterns
    return AppTextWidget(
      patternsState.value?.isEmpty == true
          ? AppConstants.dashToken
          : patternsState.value
                  ?.map(
                    (
                      e,
                    ) =>
                        e.name[locale],
                  )
                  .toList()
                  .join(' - ') ??
              '',
      textColor: isEnabled ? null : context.disabledColor,
      isAutoSized: true,
      withBackground: true,
      suffix: patternsState.value == null
          ? const SizedBox.shrink()
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      patternsState.value = null;

                      onChanged?.call(
                        patternsState.value,
                      );
                    },
            ),
      onWidgetTap: !isEnabled
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                widget: PatternsSheetView(
                  selectedIds: patterns
                          ?.map(
                            (
                              e,
                            ) =>
                                e.id,
                          )
                          .toList() ??
                      [],
                  isSingleSelectionMode: isSingleSelectionMode,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedPattern = result[AppRouterKeys.patterns] as List<Pattern>;

                patternsState.value = selectedPattern;

                onChanged!.call(
                  patternsState.value,
                );
              }
            },
    );
  }
}
