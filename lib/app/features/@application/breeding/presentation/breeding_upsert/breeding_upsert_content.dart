import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'providers/breeding_upsert_controller_provider.dart';
import 'widgets/views/breeding_upsert_form_view.dart';
import 'widgets/views/breeding_upsert_button_view.dart';

class BreedingUpsertContent extends ConsumerWidget {
  const BreedingUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Form Section
          BreedingUpsertFormView(),

          // Button Section
          BreedingUpsertButtonView(),
        ],
      ),
    );
  }
}
