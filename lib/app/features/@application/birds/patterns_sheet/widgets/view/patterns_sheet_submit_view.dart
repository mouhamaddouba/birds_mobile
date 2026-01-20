import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_button_widget.dart';
import '../../providers/patterns_sheet_controller_provider.dart';

class PatternsSheetSubmitView extends ConsumerWidget {
  const PatternsSheetSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppButtonWidget(
      text: context.localization.save,
      // disabled: buttonIsDisabled,
      isGradient: true,
      onPressed: () async {
        final selectedViewModels = ref
            .read(
              patternsSheetControllerProvider,
            )
            .selectedViewModels;

        final patterns = selectedViewModels
            .map(
              (e) => e.data,
            )
            .toList();

        context.pop(
          {
            AppRouterKeys.patterns: patterns,
          },
        );
      },
    );
  }
}
