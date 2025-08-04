import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';

import '../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../../global_widgets/app_icon_widget.dart';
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
    final isSelectionModeEnabled = ref.watch(
      birdsSheetControllerProvider.select(
        (value) => value.isSelectionModeEnabled,
      ),
    );

    final viewModels = ref.watch(
      birdsSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.read(
      birdsSheetBirdIndexProvider,
    );

    final controller = ref.read(
      birdsSheetControllerProvider.notifier,
    );

    final viewModel = viewModels[index];

    final bird = viewModel.data;
    final isSelected = viewModel.isSelected;

    return AppRippleWidget(
      onTap: () async {
        controller.selectCategory(
          viewModel: viewModel,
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
              isFlexible: true,
              prefix: isSelectionModeEnabled
                  ? AppIconWidget(
                      iconData: Icons.check,
                      backgroundColor: viewModel.isSelected ? context.theme.colorScheme.primary : context.theme.scaffoldBackgroundColor,
                      withBackground: true,
                      backgroundRadius: AppDimensions.radius05,
                      color: context.theme.colorScheme.surface,
                      size: AppDimensions.iconSize20,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
