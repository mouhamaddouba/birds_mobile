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

import '../../../../breeding/presentation/breeding_list/routing/breeding_routing.dart';
import '../../providers/bird_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/breeding_status_enum.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/breeding_status_translation_provider.dart';

class BirdUpsertFosterHistoryView extends ConsumerWidget {
  const BirdUpsertFosterHistoryView({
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

    final hasNoFosterHistory = !isFoster || bird.fosterHistory == null || bird.fosterHistory!.isEmpty;

    if (hasNoFosterHistory) {
      return const SizedBox.shrink();
    }

    final fosterHistory = bird.fosterHistory!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(
          AppDimensions.marginOrPadding20,
        ),
        AppTextWidget(
          context.localization.fosterHistory,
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
          itemCount: fosterHistory.length,
          separatorBuilder: (context, index) => const Gap(
            AppDimensions.marginOrPadding12,
          ),
          itemBuilder: (context, index) {
            final item = fosterHistory[index];

            final pairName = '${item.cockBird?.ringNumber ?? '-'} × ${item.henBird?.ringNumber ?? '-'}';
            final isFirstEgg = item.eggType == 'first_egg';
            final isSecondEgg = item.eggType == 'second_egg';
            final eggTypeStr = isFirstEgg ? context.localization.firstEgg : (isSecondEgg ? context.localization.secondEgg : item.eggType ?? '-');

            final formattedEggDate = item.eggDate?.split('T').first ?? '-';
            final formattedHatchDate = item.hatchDate?.split('T').first ?? '-';

            return AppRippleWidget(
              onTap: () {
                context.breedingToUpsertBreeding(
                  id: item.id,
                );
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
                    // Header Row: Season and Status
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
                                iconData: Icons.calendar_today_rounded,
                                size: 16,
                                color: context.theme.primaryColor,
                              ),
                              const Gap(8),
                              AppTextWidget(
                                item.breedingSeason.toString(),
                                textColor: context.theme.primaryColor,
                                fontSize: AppDimensions.fontSize14,
                                fontWeight: FontWeight.w900,
                              ),
                            ],
                          ),
                        ),
                        Consumer(
                          builder: (context, ref, child) {
                            final statusEnum = BreedingStatusEnum.fromKey(item.pairStatus ?? '');
                            return AppContainerWidget(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.marginOrPadding12,
                                vertical: AppDimensions.marginOrPadding06,
                              ),
                              borderRadius: AppDimensions.radius08,
                              color: statusEnum.color,
                              child: AppTextWidget(
                                ref.read(
                                  breedingStatusTranslationProvider(item.pairStatus ?? ''),
                                ),
                                textColor: statusEnum.textColor,
                                fontSize: AppDimensions.fontSize12,
                                fontWeight: FontWeight.w800,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const Gap(AppDimensions.marginOrPadding16),

                    // Pair Info Section
                    AppContainerWidget(
                      padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
                      color: AppColors.white05,
                      border: Border.all(color: AppColors.black01.withValues(alpha: 0.03)),
                      borderRadius: AppDimensions.radius08,
                      child: Row(
                        children: [
                          AppIconWidget(
                            iconData: Icons.favorite_rounded,
                            size: 18,
                            color: AppColors.red03,
                          ),
                          const Gap(10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTextWidget(
                                  context.localization.pair,
                                  fontSize: AppDimensions.fontSize12,
                                  textColor: AppColors.gray09,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppTextWidget(
                                  pairName,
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
                          child: _buildInfoItem(
                            context,
                            label: context.localization.eggType,
                            value: eggTypeStr,
                            icon: Icons.egg_outlined,
                            iconColor: AppColors.blue,
                          ),
                        ),
                        const Gap(AppDimensions.marginOrPadding12),
                        Expanded(
                          child: _buildInfoItem(
                            context,
                            label: context.localization.eggDate,
                            value: formattedEggDate,
                            icon: Icons.calendar_month_outlined,
                            iconColor: AppColors.gray06,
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
                            label: context.localization.hatchDate,
                            value: formattedHatchDate,
                            icon: Icons.child_care_rounded,
                            iconColor: Colors.green,
                          ),
                        ),
                        const Expanded(child: SizedBox.shrink()),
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
