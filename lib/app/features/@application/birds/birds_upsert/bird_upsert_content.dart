import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_button_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_form_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_images_view.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/bird_upsert_controller_provider.dart';
import 'widgets/views/bird_upsert_foster_history_view.dart';
import 'widgets/views/bird_upsert_foster_youngsters_view.dart';

class BirdUpsertContent extends ConsumerWidget {
  const BirdUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          BirdUpsertImagesView(),

          // Form
          BirdUpsertFormView(),

          // Foster History
          BirdUpsertFosterHistoryView(),

          // Fostered Youngsters
          BirdUpsertFosterYoungstersView(),

          // Space before button
          const Gap(20),

          // Button
          BirdUpsertButtonView(),

          const Gap(20),
        ],
      ),
    );
  }
}
