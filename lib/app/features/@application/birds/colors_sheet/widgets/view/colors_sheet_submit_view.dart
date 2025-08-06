import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_button_widget.dart';
import '../../providers/colors_sheet_controller_provider.dart';

class ColorsSheetSubmitView extends ConsumerWidget {
  const ColorsSheetSubmitView({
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
              colorsSheetControllerProvider,
            )
            .selectedViewModels;

        final colors = selectedViewModels
            .map(
              (e) => e.data,
            )
            .toList();

        final controller = ref.read(
          colorsSheetControllerProvider.notifier,
        );
        context.pop(
          {
            AppRouterKeys.colors: colors,
          },
        );
      },
    );
  }
}
