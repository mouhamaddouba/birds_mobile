import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/bird/bird_menu_widget.dart';
import 'package:birds_mobile/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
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
        controller.refresh(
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
          builder: (
            context,
          ) {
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
        borderRadius: AppDimensions.radius12,
        shadowBottom: true,
        shadowEnd: true,
        shadowColor: AppColors.black01.applyOpacity(
          value: 0.08,
        ),
        shadowBlurRadius: 4,
        shadowSpreadRadius: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // List content row
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: AppDimensions.width100,
                    child: ClipRRect(
                      borderRadius: const BorderRadiusDirectional.only(
                        topStart: Radius.circular(
                          AppDimensions.radius12,
                        ),
                        bottomStart: Radius.circular(
                          AppDimensions.radius12,
                        ),
                      ),
                      child: AppImageWidget(
                        path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                        height: double.infinity,
                        width: AppDimensions.width100,
                        fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
                      ),
                    ),
                  ),

                  // Bird Details
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimensions.marginOrPadding12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header info (Ring/Cage Number and Menu)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Ring Number for normal birds, Cage Number for foster birds
                              AppTextWidget(
                                bird.isFoster
                                    ? '${context.localization.cageNumber}: ${bird.cageNumber ?? AppConstants.dashToken}'
                                    : (bird.ringNumber.isNotEmpty ? bird.ringNumber.toString() : AppConstants.dashToken),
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

                          // Color view
                          AppLabelValueWidget(
                            label: '${context.localization.color}: ',
                            labelTextColor: AppColors.black03,
                            labelFontSize: AppDimensions.fontSize14,
                            labelFontWeight: FontWeight.w400,
                            isVertical: false,
                            isSpaceBetween: false,
                            valueWidget: Expanded(
                              child: AppTextWidget(
                                bird.color?.name[locale]?.toString() ?? bird.color?.name.values.firstOrNull?.toString() ?? '',
                                textColor: AppColors.black03,
                                fontSize: AppDimensions.fontSize14,
                                fontWeight: FontWeight.w700,
                                maxLines: AppConstants.maxLines1,
                              ),
                            ),
                          ).addMargin(
                            bottom: AppDimensions.marginOrPadding04,
                          ),

                          // Markings (normal birds only)
                          if (!bird.isFoster)
                            AppLabelValueWidget(
                              label: '${context.localization.markings}: ',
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

                          // Patterns (normal birds only)
                          if (!bird.isFoster)
                            AppLabelValueWidget(
                              label: '${context.localization.patterns}: ',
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

                          // Bottom row (Hatch Year/Foster badge and Status)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // HatchYear for normal birds, Foster badge for foster birds
                              if (bird.isFoster)
                                AppTextWidget(
                                  context.localization.foster,
                                  textColor: Colors.white,
                                  fontSize: AppDimensions.fontSize12,
                                  fontWeight: FontWeight.w600,
                                  backgroundColor: AppColors.blue,
                                  isChip: true,
                                )
                              else
                                AppTextWidget(
                                  bird.hatchYear.toString(),
                                  textColor: AppColors.black07,
                                  fontSize: AppDimensions.fontSize16,
                                  fontWeight: FontWeight.w500,
                                  maxLines: AppConstants.maxLines1,
                                  isFlexible: true,
                                ),

                              // Health Status
                              AppTextWidget(
                                ref.watch(
                                  birdUpsertHealthStatusTranslationProvider(
                                    bird.status,
                                  ),
                                ),
                                textColor: Colors.white,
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
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
