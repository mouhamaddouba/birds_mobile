import 'package:bird_matching_app/app/core/extensions/colors_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../l10n/app_localization.dart';
import '../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../core/storage/app_storage.dart';
import '../../../../../core/storage/app_storage_provider.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/constants/app_assets.dart';
import '../../../../../core/values/constants/app_constants.dart';
import '../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../global_widgets/app_image_widget.dart';
import '../../../../../global_widgets/app_label_value_widget.dart';
import '../../core/enum/health_status_enum.dart';
import '../providers/markings_sheet_controller_provider.dart';
import '../providers/markings_sheet_user_index_provider.dart';

class MarkingSheetWidget extends ConsumerWidget {
  const MarkingSheetWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSelectionModeEnabled = ref.watch(
      markingsSheetControllerProvider.select(
        (value) => value.isSelectionModeEnabled,
      ),
    );

    final searchViewModels = ref.watch(
      markingsSheetControllerProvider.select(
        (value) => value.searchViewModels,
      ),
    );

    final index = ref.read(
      markingsSheetMarkingIndexProvider,
    );

    final viewModel = searchViewModels[index];

    final marking = viewModel.data;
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
          markingsSheetControllerProvider.notifier,
        );

        controller.select(
          viewModel: viewModel,
        );
      },
      child: AppTextWidget(

        marking.name[locale] ?? AppConstants.dashToken,
        textColor: AppColors.black07,
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w500,
        maxLines: 1,
        isChip: true,
        withBackground: true,
      ),
    );
  }
}
