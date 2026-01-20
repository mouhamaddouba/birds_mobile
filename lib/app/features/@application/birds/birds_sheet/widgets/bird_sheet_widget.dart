import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/constants/app_assets.dart';
import '../../../../../core/values/constants/app_constants.dart';
import '../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../global_widgets/app_image_widget.dart';
import '../../../../../global_widgets/app_label_value_widget.dart';
import '../../core/enum/health_status_enum.dart';
import '../providers/birds_sheet_controller_provider.dart';
import '../providers/birds_sheet_user_index_provider.dart';

class BirdSheetWidget extends ConsumerWidget {
  const BirdSheetWidget({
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

    final imageIsNull = bird.primaryImage == null;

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
        controller.selectCategory(
          viewModel: viewModel,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // List before expanded
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              AppImageWidget(
                path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                // path: AppAssets.birdsBackground,
                height: AppDimensions.height100,
                width: AppDimensions.width100,
                fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
                // fit: isImageNull ? BoxFit.contain : BoxFit.cover,
              ),

              // Row content card
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(
                    AppDimensions.marginOrPadding10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AppTextWidget(
                              bird.ringNumber.isNotEmpty ? bird.ringNumber.toString() : AppConstants.dashToken,
                              textColor: AppColors.black07,
                              fontSize: AppDimensions.fontSize18,
                              fontWeight: FontWeight.w700,
                              maxLines: 1,
                            ).addMargin(
                              bottom: AppDimensions.marginOrPadding04,
                            ),
                          ),

                          // Is Foster
                          if (bird.isFoster)
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: AppTextWidget(
                                bird.isFoster ? context.localization.foster : '',
                                backgroundColor: context.theme.colorScheme.primary.applyOpacity(),
                                fontSize: AppDimensions.fontSize12,
                                fontWeight: FontWeight.w500,
                                withBackground: true,
                                isCenterVertical: true,
                                backgroundRadius: AppDimensions.radius05,
                                height: AppDimensions.height20,
                                isFlexible: true,
                              ),
                            ),
                        ],
                      ),

                      // Color const
                      AppLabelValueWidget(
                        // label: context.localization.color,
                        labelTextColor: AppColors.black03,
                        labelFontSize: AppDimensions.fontSize14,
                        labelFontWeight: FontWeight.w400,
                        isVertical: false,
                        isSpaceBetween: false,
                        valueWidget: Expanded(
                          child: AppTextWidget(
                            bird.color?.name[locale].toString() ?? '',
                            textColor: AppColors.black03,
                            fontSize: AppDimensions.fontSize14,
                            fontWeight: FontWeight.w700,
                            maxLines: AppConstants.maxLines1,
                          ),
                        ),
                      ).addMargin(
                        bottom: AppDimensions.marginOrPadding04,
                      ),

                      // Markings
                      AppLabelValueWidget(
                        // label: context.localization.markings,
                        labelTextColor: AppColors.black03,
                        labelFontSize: AppDimensions.fontSize14,
                        labelFontWeight: FontWeight.w400,
                        isVertical: false,
                        isSpaceBetween: false,
                        valueWidget: Expanded(
                          child: AppTextWidget(
                            bird.markings.isEmpty
                                ? context.localization.noFound
                                : bird.markings
                                    .map(
                                      (e) => e.name[locale],
                                    )
                                    .toList()
                                    .join('_'),
                            textColor: AppColors.black03,
                            fontSize: AppDimensions.fontSize14,
                            fontWeight: FontWeight.w700,
                            maxLines: AppConstants.maxLines1,
                          ),
                        ),
                      ).addMargin(
                        bottom: AppDimensions.marginOrPadding04,
                      ),

                      // Patterns
                      AppLabelValueWidget(
                        // label: context.localization.patterns,
                        labelTextColor: AppColors.black03,
                        labelFontSize: AppDimensions.fontSize14,
                        labelFontWeight: FontWeight.w400,
                        isVertical: false,
                        isSpaceBetween: false,
                        valueWidget: Expanded(
                          child: AppTextWidget(
                            bird.patterns.isEmpty
                                ? context.localization.noFound
                                : bird.patterns
                                    .map(
                                      (e) => e.name[locale],
                                    )
                                    .toList()
                                    .join('_'),
                            textColor: AppColors.black03,
                            fontSize: AppDimensions.fontSize14,
                            fontWeight: FontWeight.w700,
                            maxLines: AppConstants.maxLines1,
                          ),
                        ),
                      ).addMargin(
                        bottom: AppDimensions.marginOrPadding04,
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // HatchYear
                          AppTextWidget(
                            bird.hatchYear.toString(),
                            textColor: AppColors.black07,
                            fontSize: AppDimensions.fontSize16,
                            fontWeight: FontWeight.w500,
                            maxLines: AppConstants.maxLines1,
                            isFlexible: true,
                          ),

                          // Status
                          AppTextWidget(
                            bird.status.toString(),
                            textColor:
                                bird.status == HealthStatusEnum.sick.key || bird.status == HealthStatusEnum.dead.key ? Colors.white : Colors.white,
                            backgroundColor: bird.status == HealthStatusEnum.sick.key || bird.status == HealthStatusEnum.dead.key
                                ? AppColors.red01
                                : AppColors.green07,
                            fontSize: AppDimensions.fontSize12,
                            fontWeight: FontWeight.w500,
                            withBackground: true,
                            isCenterVertical: true,
                            backgroundRadius: AppDimensions.radius05,
                            height: AppDimensions.height20,
                            isFlexible: true,
                            suffix: AppIconWidget(
                              iconPath: AppAssets.healthy,
                              size: AppDimensions.iconSize16,
                              color: AppColors.white01,
                              // color: status.color,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
