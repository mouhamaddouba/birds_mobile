import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:collection/collection.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../breeding_list/routing/breeding_routing.dart';

class BreedingUpsertEggSectionView extends ConsumerWidget {
  final bool isFirstEgg;

  const BreedingUpsertEggSectionView({
    super.key,
    required this.isFirstEgg,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final localization = context.localization;
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );

    final eggDate = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => isFirstEgg ? value.breeding.firstEggDate : value.breeding.secondEggDate,
      ),
    );

    final hatchDate = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => isFirstEgg ? value.breeding.firstEggHatchDate : value.breeding.secondEggHatchDate,
      ),
    );

    final fosterBirds = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.fosterBirds,
      ),
    );
    final breeding = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding,
      ),
    );

    final fosterId = isFirstEgg ? breeding.firstEggFosterId : breeding.secondEggFosterId;
    final fosterBird = fosterBirds.firstWhereOrNull(
          (e) => e.id == fosterId,
        ) ??
        (isFirstEgg ? breeding.firstEggFoster : breeding.secondEggFoster);

    final fosterEggDates = ref.watch(
      breedingUpsertControllerProvider.select(
        (state) => isFirstEgg ? state.firstEggFosterEggDates : state.secondEggFosterEggDates,
      ),
    );

    final isLoadingFosterDates = ref.watch(
      breedingUpsertControllerProvider.select(
        (state) => isFirstEgg ? state.isLoadingFirstEggFosterDates : state.isLoadingSecondEggFosterDates,
      ),
    );

    // fosterId is already defined above from breeding object

    final fosterBreedingId = ref.watch(
      breedingUpsertControllerProvider.select(
        (state) => isFirstEgg ? state.firstEggFosterBreedingId : state.secondEggFosterBreedingId,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppLabelWidget(
          label: isFirstEgg ? localization.firstEgg : localization.secondEgg,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w600,
        ),
        const Gap(AppDimensions.marginOrPadding08),
        // Egg date - full width
        AppLabelValueWidget(
          label: localization.eggDate,
          valueWidget: AppDateTimePickWidget(
            dateTime: eggDate != null ? DateTime.tryParse(eggDate) : null,
            withTime: false,
            onChange: (date) {
              if (isFirstEgg) {
                controller.updateFirstEggDate(date);
              } else {
                controller.updateSecondEggDate(date);
              }
            },
          ),
        ),
        const Gap(AppDimensions.marginOrPadding12),
        // Foster bird - full width
        AppTextWidget(
          '${localization.fosterBird} (${localization.availableOnly})',
          fontSize: AppDimensions.fontSize12,
        ),
        const Gap(AppDimensions.marginOrPadding04),
        AppDropDownWidget<Bird>(
          items: fosterBirds,
          value: fosterBird,
          selectedItem: AppContainerWidget(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding12,
              vertical: AppDimensions.marginOrPadding08,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: context.theme.dividerColor),
              borderRadius: BorderRadius.circular(AppDimensions.radius08),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radius04,
                  ),
                  child: AppImageWidget(
                    path: fosterBird?.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                    height: AppDimensions.height24,
                    width: AppDimensions.width24,
                    fit: fosterBird?.primaryImage == null ? BoxFit.contain : BoxFit.cover,
                  ),
                ),
                const Gap(
                  AppDimensions.marginOrPadding12,
                ),
                Expanded(
                  child: AppTextWidget(
                    fosterBird != null
                        ? '${localization.cageNumber}: ${fosterBird.cageNumber ?? ''} - ${fosterBird.updatedAt.split('T')[0]}'
                        : localization.select,
                  ),
                ),
                const AppIconWidget(
                  iconData: Icons.arrow_drop_down,
                ),
              ],
            ),
          ),
          builder: (
            context,
            index,
          ) {
            final bird = fosterBirds[index];

            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.marginOrPadding12,
                vertical: AppDimensions.marginOrPadding04,
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radius04,
                    ),
                    child: AppImageWidget(
                      path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                      height: AppDimensions.height32,
                      width: AppDimensions.width32,
                      fit: bird.primaryImage == null ? BoxFit.contain : BoxFit.cover,
                    ),
                  ),
                  const Gap(
                    AppDimensions.marginOrPadding12,
                  ),
                  Expanded(
                    child: AppTextWidget(
                      '${localization.cageNumber}: ${bird.cageNumber ?? ''} - ${bird.updatedAt.split('T')[0]}',
                    ),
                  ),
                ],
              ),
            );
          },
          onChanged: (bird) {
            controller.updateFosterBird(
              bird: bird,
              isFirstEgg: isFirstEgg,
            );

            // Fetch or clear foster egg dates
            if (bird?.id != null) {
              controller.fetchFosterEggDates(
                isFirstEgg: isFirstEgg,
                fosterBirdId: bird!.id,
              );
            } else {
              controller.clearFosterEggDates(isFirstEgg: isFirstEgg);
            }
          },
        ),
        // Foster egg dates section
        if (fosterId != null && fosterId != 0) ...[
          const Gap(AppDimensions.marginOrPadding08),
          _FosterEggDatesSection(
            isLoading: isLoadingFosterDates,
            eggDates: fosterEggDates,
            localization: localization,
          ),
          if (fosterBreedingId != null && fosterBreedingId != 0) ...[
            const Gap(AppDimensions.marginOrPadding12),
            SizedBox(
              width: double.infinity,
              child: AppButtonWidget(
                text: localization.update,
                onPressed: () {
                  context.pop();
                  context.breedingToUpsertBreeding(id: fosterBreedingId);
                },
                isBordered: true,
                height: 44.0,
                textColor: context.theme.colorScheme.primary,
                borderColor: context.theme.colorScheme.primary.withValues(alpha: 0.3),
              ),
            ),
          ],
        ],
        const Gap(AppDimensions.marginOrPadding12),
        // Hatch date - full width
        AppLabelValueWidget(
          label: localization.hatchDate,
          valueWidget: AppDateTimePickWidget(
            dateTime: hatchDate != null ? DateTime.tryParse(hatchDate) : null,
            withTime: false,
            onChange: (date) {
              if (isFirstEgg) {
                controller.updateFirstEggHatchDate(date);
              } else {
                controller.updateSecondEggHatchDate(date);
              }
            },
          ),
        ),
      ],
    );
  }
}

class _FosterEggDatesSection extends StatelessWidget {
  final bool isLoading;
  final List<String> eggDates;
  final dynamic localization;

  const _FosterEggDatesSection({
    required this.isLoading,
    required this.eggDates,
    required this.localization,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppDimensions.marginOrPadding04,
        ),
        child: SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (eggDates.isEmpty) {
      return AppTextWidget(
        localization.noRegisteredEggDates,
        fontSize: AppDimensions.fontSize12,
        textColor: Colors.grey,
      );
    }

    // Sort dates descending to find the latest
    final sortedDates = List<String>.from(eggDates)..sort((a, b) => b.compareTo(a));
    final lastEggDate = sortedDates.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextWidget(
          localization.fosterOwnEggDates,
          fontSize: AppDimensions.fontSize12,
          fontWeight: FontWeight.w600,
        ),
        const Gap(AppDimensions.marginOrPadding04),
        Wrap(
          spacing: AppDimensions.marginOrPadding04,
          runSpacing: AppDimensions.marginOrPadding04,
          children: eggDates
              .map(
                (date) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding08,
                    vertical: AppDimensions.marginOrPadding04,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4FC3F7),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radius04,
                    ),
                  ),
                  child: AppTextWidget(
                    date,
                    fontSize: AppDimensions.fontSize12,
                    textColor: Colors.white,
                  ),
                ),
              )
              .toList(),
        ),
        const Gap(AppDimensions.marginOrPadding04),
        AppTextWidget(
          '${localization.lastEggLaid} $lastEggDate',
          fontSize: AppDimensions.fontSize12,
        ),
      ],
    );
  }
}
