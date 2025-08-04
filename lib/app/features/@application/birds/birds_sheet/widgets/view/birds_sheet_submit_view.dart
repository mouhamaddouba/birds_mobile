import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_sheet/providers/birds_sheet_controller_provider.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_button_widget.dart';

class BirdsSheetSubmitView extends ConsumerWidget {
  const BirdsSheetSubmitView({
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
              birdsSheetControllerProvider,
            )
            .selectedViewModels;

        final birds = selectedViewModels
            .map(
              (e) => e.data,
            )
            .toList();

        final controller = ref.read(
          birdsSheetControllerProvider.notifier,
        );
        context.pop(
          {
            AppRouterKeys.birds: birds,
          },
        );
      },
    );
  }
}
