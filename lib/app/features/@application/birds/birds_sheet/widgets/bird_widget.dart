import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';

import '../providers/birds_sheet_controller_provider.dart';
import '../providers/birds_sheet_user_index_provider.dart';

class BirdWidget extends ConsumerWidget {
  const BirdWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      birdsSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.read(
      birdsSheetBirdIndexProvider,
    );

    final viewModel = viewModels[index];

    final bird = viewModel.data;
    final isSelected = viewModel.isSelected;

    return AppRippleWidget(
      onTap: () async {
        context.pop(
          {
            AppRouterKeys.bird: bird,
          },
        );
      },
      child: AppContainerWidget(
        width: context.width,
        border: !isSelected
            ? null
            : Border.all(
                color: context.theme.colorScheme.primary,
                width: AppDimensions.width01,
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nickname
            AppTextWidget(
              bird.ringNumber,
            ),

            // Info
            // if (bird.info.isNotNullOrEmpty)
            //   AppTextWidget(
            //     '(${bird.info})',
            //     textColor: context.theme.colorScheme.primary,
            //   ),
          ],
        ),
      ),
    );
  }
}
