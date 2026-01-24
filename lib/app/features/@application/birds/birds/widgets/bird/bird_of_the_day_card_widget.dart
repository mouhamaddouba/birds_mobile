import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/view_models/bird_view_model.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdOfTheDayCardWidget extends ConsumerWidget {
  final BirdViewModel viewModel;

  const BirdOfTheDayCardWidget({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bird = viewModel.bird;
    final imageIsNull = bird.primaryImage == null;

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();
    final locale = localeKey.split('_').first;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.marginOrPadding16,
      ),
      child: AppContainerWidget(
        padding: EdgeInsets.zero,
        onTap: () async {
          await context.birdsToUpsertBird(
            id: bird.id,
            isFoster: bird.isFoster,
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              AppDimensions.radius08,
            ),
            gradient: LinearGradient(
              colors: [
                context.theme.primaryColor,
                context.theme.primaryColor.withValues(
                  alpha: 0.8,
                ),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: context.theme.primaryColor.withValues(
                  alpha: 0.3,
                ),
                blurRadius: AppDimensions.radius10,
                offset: const Offset(
                  0,
                  4,
                ),
              ),
            ],
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Bird Image with Badge
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadiusDirectional.only(
                        topStart: Radius.circular(
                          AppDimensions.radius08,
                        ),
                        bottomStart: Radius.circular(
                          AppDimensions.radius08,
                        ),
                      ).resolve(
                        Directionality.of(context),
                      ),
                      child: AppImageWidget(
                        path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                        height: AppDimensions.height120,
                        width: AppDimensions.width120,
                        fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
                      ),
                    ),
                    PositionedDirectional(
                      top: AppDimensions.marginOrPadding08,
                      start: AppDimensions.marginOrPadding08,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding08,
                          vertical: AppDimensions.marginOrPadding04,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radius04,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              color: AppColors.white01,
                              size: AppDimensions.iconSize12,
                            ),
                            const Gap(
                              AppDimensions.marginOrPadding04,
                            ),
                            AppTextWidget(
                              context.localization.birdOTD,
                              textColor: AppColors.white01,
                              fontSize: AppDimensions.fontSize10,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(
                      AppDimensions.marginOrPadding16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            // Title
                            AppTextWidget(
                              context.localization.birdOfTheDay,
                              textColor: AppColors.white01.withValues(
                                alpha: 0.9,
                              ),
                              fontSize: AppDimensions.fontSize12,
                              fontWeight: FontWeight.w500,
                            ),

                            // Foster Chip
                            if (bird.isFoster) ...[
                              // Space
                              const Gap(
                                AppDimensions.marginOrPadding08,
                              ),

                              // Foster
                              AppTextWidget(
                                context.localization.foster,
                                textColor: Colors.white,
                                fontSize: AppDimensions.fontSize10,
                                fontWeight: FontWeight.w600,
                                backgroundColor: AppColors.blue,
                                isChip: true,
                              ),
                            ],
                          ],
                        ),
                        const Gap(
                          AppDimensions.marginOrPadding04,
                        ),
                        AppTextWidget(
                          bird.isFoster
                              ? '${context.localization.cageNumber}: ${bird.cageNumber ?? AppConstants.dashToken}'
                              : (bird.ringNumber.isNotEmpty ? bird.ringNumber : AppConstants.dashToken),
                          textColor: AppColors.white01,
                          fontSize: AppDimensions.fontSize18,
                          fontWeight: FontWeight.bold,
                          maxLines: 1,
                        ),
                        const Gap(
                          AppDimensions.marginOrPadding08,
                        ),
                        Row(
                          children: [
                            AppIconWidget(
                              iconPath: AppAssets.bird,
                              size: AppDimensions.iconSize16,
                              color: AppColors.white01.withValues(
                                alpha: 0.8,
                              ),
                            ),
                            const Gap(
                              AppDimensions.marginOrPadding04,
                            ),
                            Expanded(
                              child: AppTextWidget(
                                bird.color?.name[locale]?.toString() ?? bird.color?.name.values.firstOrNull?.toString() ?? '',
                                textColor: AppColors.white01.withValues(
                                  alpha: 0.8,
                                ),
                                fontSize: AppDimensions.fontSize14,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Arrow Icon
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding08,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.white01.withValues(
                        alpha: 0.5,
                      ),
                      size: AppDimensions.iconSize16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
