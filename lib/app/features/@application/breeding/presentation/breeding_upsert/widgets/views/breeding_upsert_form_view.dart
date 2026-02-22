import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'components/breeding_upsert_behavior_notes_view.dart';
import 'components/breeding_upsert_box_view.dart';
import 'components/breeding_upsert_cock_bird_view.dart';
import 'components/breeding_upsert_compatibility_notes_view.dart';
import 'components/breeding_upsert_egg_section_view.dart';
import 'components/breeding_upsert_eggs_table_view.dart';
import 'components/breeding_upsert_general_notes_view.dart';
import 'components/breeding_upsert_health_observations_view.dart';
import 'components/breeding_upsert_hen_bird_view.dart';
import 'components/breeding_upsert_pair_date_view.dart';
import 'components/breeding_upsert_pair_status_view.dart';
import 'components/breeding_upsert_season_view.dart';
import 'components/breeding_upsert_youngsters_table_view.dart';
import '../../providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertFormView extends ConsumerWidget {
  const BreedingUpsertFormView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final id = ref.watch(breedingUpsertControllerProvider.select((value) => value.id));

    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BreedingUpsertSeasonView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertBoxView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertPairStatusView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertCockBirdView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertHenBirdView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertPairDateView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // if (id == null) ...[
          // First Egg
          const BreedingUpsertEggSectionView(
            isFirstEgg: true,
          ),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Second Egg
          const BreedingUpsertEggSectionView(
            isFirstEgg: false,
          ),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          // ],

          const BreedingUpsertHealthObservationsView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertBehaviorNotesView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertCompatibilityNotesView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          const BreedingUpsertGeneralNotesView(),
          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
          if (id != null) ...[
            const BreedingUpsertEggsTableView(),
            const BreedingUpsertYoungstersTableView(),
          ],
        ],
      ),
    );
  }
}
