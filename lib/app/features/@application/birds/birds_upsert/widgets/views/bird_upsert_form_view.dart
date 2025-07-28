import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_color_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_hatch_year_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_health_status_View.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_marking_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';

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

          // Hatch year
          BirdUpsertHatchYearView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Ring Number
          BirdUpsertRainNumberView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Gender
          BirdUpsertGenderView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Bird color
          BirdUpsertColorView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // HealthStatus
          BirdUpsertHealthStatusView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Marking
          BirdUpsertMarkingView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Sex
          // BirdUpsertSexTypeView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Sire
          BirdUpsertSireView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Dam
          BirdUpsertDamView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Notes
          BirdUpsertNotesView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Is foster
          BirdUpsertIsFosterView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),
        ],
      ),
    );
  }
}
