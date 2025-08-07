import 'package:bird_matching_app/app/core/extensions/colors_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/storage/app_storage_provider.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/bird/bird_menu_widget.dart';
import 'package:bird_matching_app/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/l10n/app_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../global_widgets/app_container_widget.dart';
import '../../../birds_upsert/providers/bird_upsert_health_status_enum_translation_provider.dart';
import '../../../core/enum/health_status_enum.dart';
import '../../providers/birds_controller_provider.dart';

class BirdWidget extends HookConsumerWidget {
  final int index;

  const BirdWidget({
    super.key,
    required this.index,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    final viewModels = ref.watch(
      birdsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final bird = viewModel.bird;
    final imageIsNull = bird.primaryImage == null;

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    return AppRippleWidget(
      onTap: () async {
        await context.birdsToUpsertBird(
          id: bird.id,
          isFoster: isFoster ? true : false,
        );

        final controller = ref.read(
          birdsControllerProvider.notifier,
        );
        controller.getAllBirds(
          onFailure: (
            message,
            dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      onLongPress: () async {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            // widget: const
            return GeneralOperationSheetView(
              withDelete: true,
              onDelete: () {
                final controller = ref.read(
                  birdsControllerProvider.notifier,
                );
                controller.delete(
                  id: bird.id,
                  onFailure: (
                    message,
                    dialogTypeEnum,
                  ) async {
                    context.showAlertDialog(
                      message: message,
                      dialogTypeEnum: dialogTypeEnum,
                    );
                  },
                );
                context.pop();
              },
            );
          },
        );
      },
      child: AppContainerWidget(
        padding: EdgeInsets.zero,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTextWidget(
                              bird.ringNumber.isNotEmpty ? bird.ringNumber.toString() : AppConstants.dashToken,
                              textColor: AppColors.black07,
                              fontSize: AppDimensions.fontSize18,
                              fontWeight: FontWeight.w700,
                              maxLines: 1,
                            ).addMargin(
                              bottom: AppDimensions.marginOrPadding04,
                            ),

                            // Menu
                            BirdMenuWidget(
                              index: index,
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
                              ref.watch(
                                birdUpsertHealthStatusTranslationProvider(
                                  bird.status,
                                ),
                              ),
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
      ),
    );
  }
}
