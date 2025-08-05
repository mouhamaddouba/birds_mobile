import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_color_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_hatch_year_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_health_status_View.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_hen_ring_number_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_male_ring_number_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_marking_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';

import 'bird_upsert_cage_number_view.dart';
import 'bird_upsert_dam_view.dart';
import 'bird_upsert_gender_View.dart';
import 'bird_upsert_is_foster_view.dart';
import 'bird_upsert_notes_view.dart';
import 'bird_upsert_rain_number_view.dart';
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

          // Cage Number
          BirdUpsertCageNumberView(),

          // Hatch year
          BirdUpsertHatchYearView(),

          // Ring Number
          BirdUpsertRainNumberView(),

          // Gender
          BirdUpsertGenderView(),

          // Bird color
          BirdUpsertColorView(),

          // HealthStatus
          BirdUpsertHealthStatusView(),

          // Marking
          BirdUpsertMarkingView(),

          // Sex
          // BirdUpsertSexTypeView(),

          // Sire
          BirdUpsertSireView(),

          // Dam
          BirdUpsertDamView(),

          // MaleRingNumber
          BirdUpsertMaleRingNumberView(),

          // HenRingNumber
          BirdUpsertHenRingNumberView(),

          // Notes
          BirdUpsertNotesView(),

          // Is foster
          // BirdUpsertIsFosterView(),
          //
          // Space
          // Gap(
          //   AppDimensions.marginOrPadding10,
          // ),
        ],
      ),
    );
  }
}
