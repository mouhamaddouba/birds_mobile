import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'providers/breeding_list_controller_provider.dart';
import 'widgets/views/breeding_list_app_bar_view.dart';
import 'widgets/views/breeding_list_filter_view.dart';
import 'widgets/views/breeding_list_stats_view.dart';
import 'widgets/views/breeding_list_view.dart';
import 'widgets/views/best_pairs_view.dart';

class BreedingListContent extends ConsumerWidget {
  const BreedingListContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          breedingListControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            message,
            dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      child: CustomScrollView(
        slivers: [
          // App bar title
          const SliverPadding(
            padding: EdgeInsets.all(
              AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BreedingListAppBarView(),
            ),
          ),
          // Season filter (right below title, like website)
          const SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BreedingListFilterView(),
            ),
          ),
          const SliverToBoxAdapter(
            child: Gap(AppDimensions.marginOrPadding16),
          ),
          // Stats cards row
          const SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BreedingListStatsView(),
            ),
          ),
          const SliverToBoxAdapter(
            child: Gap(AppDimensions.marginOrPadding16),
          ),
          // Best pairs section
          const SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BestPairsWidget(),
            ),
          ),
          const SliverToBoxAdapter(
            child: Gap(AppDimensions.marginOrPadding10),
          ),
          // Breeding list
          const SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.zero,
            ),
            sliver: BreedingListView(),
          ),
        ],
      ),
    );
  }
}
