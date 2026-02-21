import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import '../../providers/foster_schedule_controller_provider.dart';
import '../foster_schedule_card_widget.dart';

class FosterScheduleListView extends ConsumerWidget {
  const FosterScheduleListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      fosterScheduleControllerProvider.select((value) => value.isLoading),
    );

    if (isLoading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppProgressWidget(),
        ),
      );
    }

    final fosterBirds = ref.watch(
      fosterScheduleControllerProvider.select((value) => value.fosterBirds),
    );

    if (fosterBirds.isEmpty) {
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
          (context, index) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: AppDimensions.marginOrPadding16,
              ),
              child: FosterScheduleCardWidget(
                item: fosterBirds[index],
              ),
            );
          },
          childCount: fosterBirds.length,
        ),
      ),
    );
  }
}
