import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_color_modifier_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_color_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_egg_dates_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_hatch_year_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_health_status_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_hen_ring_number_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_male_ring_number_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_marking_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_pattern_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';

import 'bird_upsert_cage_number_view.dart';
import 'bird_upsert_dam_view.dart';
import 'bird_upsert_gender_view.dart';
import 'bird_upsert_is_foster_view.dart';
import 'bird_upsert_notes_view.dart';
import 'bird_upsert_ring_number_view.dart';
import 'bird_upsert_sire_view.dart';

class BirdUpsertFormView extends HookConsumerWidget {
  const BirdUpsertFormView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Cage Number (foster only)
          BirdUpsertCageNumberView(),

          // Hatch year (normal only)
          BirdUpsertHatchYearView(),

          // Ring Number (normal only)
          BirdUpsertRingNumberView(),

          // Gender (normal only)
          BirdUpsertGenderView(),

          // Bird color
          BirdUpsertColorView(),

          // HealthStatus
          BirdUpsertHealthStatusView(),

          // Sire (normal only)
          BirdUpsertSireView(),

          // Dam (normal only)
          BirdUpsertDamView(),

          // Notes
          BirdUpsertNotesView(),

          // Color Modifier (normal only - optional)
          const BirdUpsertColorModifierView(),

          // Pattern (normal only)
          const BirdUpsertPatternView(),

          // Marking (normal only)
          const BirdUpsertMarkingView(),

          // MaleRingNumber (foster only)
          BirdUpsertMaleRingNumberView(),

          // HenRingNumber (foster only)
          BirdUpsertHenRingNumberView(),

          // EggDates (foster only - read only)
          const BirdUpsertEggDatesView(),
        ],
      ),
    );
  }
}
