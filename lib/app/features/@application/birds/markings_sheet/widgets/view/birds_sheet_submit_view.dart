import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_button_widget.dart';
import '../../providers/markings_sheet_controller_provider.dart';

class MarkingsSheetSubmitView extends ConsumerWidget {
  const MarkingsSheetSubmitView({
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
              markingsSheetControllerProvider,
            )
            .selectedViewModels;

        final markings = selectedViewModels
            .map(
              (e) => e.data,
            )
            .toList();

        final controller = ref.read(
          markingsSheetControllerProvider.notifier,
        );
        context.pop(
          {
            AppRouterKeys.markings: markings,
          },
        );
      },
    );
  }
}
