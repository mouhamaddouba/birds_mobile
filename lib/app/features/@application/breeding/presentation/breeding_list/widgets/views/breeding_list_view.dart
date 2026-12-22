import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import '../../providers/breeding_list_controller_provider.dart';
import '../breeding_card_widget.dart';

class BreedingListView extends ConsumerWidget {
  const BreedingListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      breedingListControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppProgressWidget(),
        ),
      );
    }

    final breedingRecords = ref.watch(
      breedingListControllerProvider.select(
        (value) => value.breedingRecords,
      ),
    );

    if (breedingRecords.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppNoDataFoundWidget(),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.only(
        left: AppDimensions.marginOrPadding16,
        top: AppDimensions.marginOrPadding16,
        right: AppDimensions.marginOrPadding16,
        bottom: AppDimensions.marginOrPadding60,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (
            context,
            index,
          ) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: AppDimensions.marginOrPadding16,
              ),
              child: AppEntrance(
                index: index % 6,
                child: BreedingCardWidget(
                  viewModel: breedingRecords[index],
                ),
              ),
            );
          },
          childCount: breedingRecords.length,
        ),
      ),
    );
  }
}
