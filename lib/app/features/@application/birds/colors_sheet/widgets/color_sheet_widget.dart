import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import '../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/constants/app_constants.dart';
import '../providers/colors_sheet_controller_provider.dart';
import '../providers/colors_sheet_user_index_provider.dart';

class ColorSheetWidget extends ConsumerWidget {
  const ColorSheetWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSelectionModeEnabled = ref.watch(
      colorsSheetControllerProvider.select(
        (value) => value.isSelectionModeEnabled,
      ),
    );

    final viewModels = ref.watch(
      colorsSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.read(
      colorsSheetColorIndexProvider,
    );

    final viewModel = viewModels[index];

    final color = viewModel.data;
    final isSelected = viewModel.isSelected;

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    return AppContainerWidget(
      width: context.width,
      border: !isSelected
          ? null
          : Border.all(
              color: context.theme.colorScheme.primary,
              width: AppDimensions.width01,
            ),
      padding: EdgeInsets.zero,
      onTap: () async {
        final controller = ref.read(
          colorsSheetControllerProvider.notifier,
        );
        controller.selectCategory(
          viewModel: viewModel,
        );
      },
      child: AppTextWidget(
        color.name[locale] ?? AppConstants.dashToken,
        textColor: AppColors.black07,
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w700,
        maxLines: 1,
        isChip: true,
        withBackground: true,

      ),
    );
  }
}
