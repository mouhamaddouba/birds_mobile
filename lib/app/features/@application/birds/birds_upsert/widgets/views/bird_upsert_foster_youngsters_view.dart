import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../birds/routing/birds_routing.dart';
import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertFosterYoungstersView extends ConsumerWidget {
  const BirdUpsertFosterYoungstersView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bird = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );
    final isFoster = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    final hasNoFosterYoungsters = !isFoster || bird.fosterYoungsters == null || bird.fosterYoungsters!.isEmpty;

    if (hasNoFosterYoungsters) {
      return const SizedBox.shrink();
    }

    final youngsters = bird.fosterYoungsters!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(
          AppDimensions.marginOrPadding20,
        ),
        AppTextWidget(
          context.localization.fosteredYoungsters,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.bold,
        ).addPadding(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
        Gap(
          AppDimensions.marginOrPadding12,
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding16,
          ),
          itemCount: youngsters.length,
          separatorBuilder: (context, index) => const Gap(
            AppDimensions.marginOrPadding12,
          ),
          itemBuilder: (context, index) {
            final item = youngsters[index];

            final breedingRecord = item.breedingRecord;
            final hasBreedingRecord = breedingRecord != null;
            final biologicalParentsStr =
                hasBreedingRecord ? '${breedingRecord.cockBird?.ringNumber ?? '-'} × ${breedingRecord.henBird?.ringNumber ?? '-'}' : '-';

            final isFirstEgg = item.eggType == 'first_egg';
            final isSecondEgg = item.eggType == 'second_egg';
            final eggTypeStr = isFirstEgg ? context.localization.firstEgg : (isSecondEgg ? context.localization.secondEgg : item.eggType ?? '-');

            final isCock = item.youngster?.sex == 'Cock';
            final isHen = item.youngster?.sex == 'Hen';
            final sexStr = isCock ? context.localization.cock : (isHen ? context.localization.hen : item.youngster?.sex ?? '-');

            final formattedHatchDate = item.hatchDate?.split('T').first ?? '-';
            final youngsterRingNumber = item.youngster?.ringNumber ?? '-';
            final youngsterStatus = item.youngster?.status ?? '-';
            final chickStr = item.chick ?? youngsterRingNumber;

            return AppRippleWidget(
              onTap: () {
                if (item.youngster?.id != null) {
                  context.birdsToUpsertBird(
                    id: item.youngster!.id,
                    isFoster: false,
                  );
                }
              },
              child: AppContainerWidget(
                padding: const EdgeInsets.all(
                  AppDimensions.marginOrPadding16,
                ),
                borderRadius: AppDimensions.radius12,
                color: context.theme.scaffoldBackgroundColor,
                border: Border.all(
                  color: AppColors.black01.withValues(alpha: 0.05),
                  width: 1.2,
                ),
                shadowBottom: true,
                shadowEnd: true,
                shadowColor: AppColors.black01.applyOpacity(
                  value: 0.05,
                ),
                shadowBlurRadius: 6,
                shadowSpreadRadius: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Row: Ring Number and Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppContainerWidget(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.marginOrPadding12,
                            vertical: AppDimensions.marginOrPadding06,
                          ),
                          color: context.theme.primaryColor.applyOpacity(
                            value: 0.1,
                          ),
                          borderRadius: AppDimensions.radius08,
                          child: Row(
                            children: [
                              AppIconWidget(
                                iconData: Icons.child_care_rounded,
                                size: 16,
                                color: context.theme.primaryColor,
                              ),
                              const Gap(8),
                              AppTextWidget(
                                chickStr,
                                textColor: context.theme.primaryColor,
                                fontSize: AppDimensions.fontSize14,
                                fontWeight: FontWeight.w900,
                              ),
                            ],
                          ),
                        ),
                        AppContainerWidget(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.marginOrPadding12,
                            vertical: AppDimensions.marginOrPadding06,
                          ),
                          borderRadius: AppDimensions.radius08,
                          color: Colors.green.withValues(alpha: 0.1),
                          child: AppTextWidget(
                            youngsterStatus,
                            textColor: Colors.green,
                            fontSize: AppDimensions.fontSize12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const Gap(AppDimensions.marginOrPadding16),

                    // Bio Parents Section
                    AppContainerWidget(
                      padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
                      color: AppColors.white05,
                      border: Border.all(color: AppColors.black01.withValues(alpha: 0.03)),
                      borderRadius: AppDimensions.radius08,
                      child: Row(
                        children: [
                          AppIconWidget(
                            iconData: Icons.family_restroom_rounded,
                            size: 18,
                            color: Colors.green,
                          ),
                          const Gap(10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTextWidget(
                                  context.localization.biologicalParents,
                                  fontSize: AppDimensions.fontSize12,
                                  textColor: AppColors.gray09,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppTextWidget(
                                  biologicalParentsStr,
                                  fontWeight: FontWeight.w900,
                                  fontSize: AppDimensions.fontSize16,
                                  textColor: AppColors.black02,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Gap(AppDimensions.marginOrPadding16),

                    // Details Section
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              AppContainerWidget(
                                padding: const EdgeInsets.all(6),
                                color: (isCock ? AppColors.blue : (isHen ? AppColors.red03 : AppColors.gray06)).withValues(alpha: 0.1),
                                borderRadius: 6,
                                child: AppIconWidget(
                                  iconData: isCock ? Icons.male : (isHen ? Icons.female : Icons.question_mark),
                                  size: 16,
                                  color: isCock ? AppColors.blue : (isHen ? AppColors.red03 : AppColors.gray06),
                                ),
                              ),
                              const Gap(10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTextWidget(
                                      context.localization.sex,
                                      fontSize: AppDimensions.fontSize12,
                                      textColor: AppColors.gray09,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    AppTextWidget(
                                      sexStr,
                                      fontSize: AppDimensions.fontSize14,
                                      fontWeight: FontWeight.w900,
                                      textColor: AppColors.black02,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Gap(AppDimensions.marginOrPadding12),
                        Expanded(
                          child: _buildInfoItem(
                            context,
                            label: context.localization.hatchDate,
                            value: formattedHatchDate,
                            icon: Icons.child_care_rounded,
                            iconColor: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const Gap(AppDimensions.marginOrPadding12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem(
                            context,
                            label: context.localization.ringNumber,
                            value: youngsterRingNumber,
                            icon: Icons.tag_rounded,
                            iconColor: AppColors.gray06,
                          ),
                        ),
                        Expanded(
                          child: _buildInfoItem(
                            context,
                            label: context.localization.eggType,
                            value: eggTypeStr,
                            icon: Icons.egg_outlined,
                            iconColor: AppColors.blue,
                          ),
                        ),
                      ],
                    ),
                    const Gap(AppDimensions.marginOrPadding12),
                    Row(
                      children: [
                        const Expanded(child: SizedBox.shrink()),
                        Expanded(
                          child: AppRippleWidget(
                            onTap: () {
                              if (item.youngster?.id != null) {
                                context.birdsToUpsertBird(
                                  id: item.youngster!.id,
                                  isFoster: false,
                                );
                              }
                            },
                            child: AppContainerWidget(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.marginOrPadding12,
                                vertical: AppDimensions.marginOrPadding08,
                              ),
                              borderRadius: AppDimensions.radius08,
                              border: Border.all(
                                color: context.theme.primaryColor.applyOpacity(value: 0.5),
                              ),
                              color: context.theme.primaryColor.applyOpacity(value: 0.05),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.visibility_outlined,
                                    size: 16,
                                    color: context.theme.primaryColor,
                                  ),
                                  const Gap(8),
                                  AppTextWidget(
                                    context.localization.view,
                                    textColor: context.theme.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInfoItem(
    BuildContext context, {
    required String label,
    required String value,
    IconData? icon,
    Color? iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          AppContainerWidget(
            padding: const EdgeInsets.all(6),
            color: (iconColor ?? AppColors.gray06).withValues(alpha: 0.1),
            borderRadius: 6,
            child: AppIconWidget(
              iconData: icon,
              size: 16,
              color: iconColor ?? AppColors.gray06,
            ),
          ),
          const Gap(10),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextWidget(
                label,
                fontSize: AppDimensions.fontSize12,
                textColor: AppColors.gray09,
                fontWeight: FontWeight.w600,
              ),
              AppTextWidget(
                value,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w900,
                textColor: value == '-' ? AppColors.gray05 : AppColors.black02,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
