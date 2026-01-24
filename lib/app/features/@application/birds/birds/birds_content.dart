import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/bird/bird_of_the_day_card_widget.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/bird/birds_stats_cards_widget.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_filters_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_list_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_toggle_view.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Birds content with CustomScrollView combining filters and list
class BirdsContent extends ConsumerWidget {
  const BirdsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final birdOfTheDay = ref.watch(
      birdsControllerProvider.select(
        (value) => value.birdOfTheDay,
      ),
    );

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          birdsControllerProvider.notifier,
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
          // Bird of the Day Card
          if (birdOfTheDay != null)
            SliverToBoxAdapter(
              child: BirdOfTheDayCardWidget(
                viewModel: birdOfTheDay,
              ),
            ),

          // Stats Cards
          SliverPadding(
            padding: const EdgeInsetsDirectional.only(
              top: AppDimensions.marginOrPadding10,
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BirdsStatsCardsWidget(),
            ),
          ),

          // Toggle Widget
          SliverPadding(
            padding: const EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BirdsToggleView(),
            ),
          ),

          // Spacing
          SliverToBoxAdapter(
            child: Gap(
              AppDimensions.marginOrPadding10,
            ),
          ),

          // Filter Section
          SliverPadding(
            padding: const EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: BirdsFiltersView(),
            ),
          ),

          // Spacing
          SliverToBoxAdapter(
            child: Gap(
              AppDimensions.marginOrPadding16,
            ),
          ),

          // Birds List
          BirdsListView(),

          // Spacing
          SliverToBoxAdapter(
            child: Gap(
              AppDimensions.marginOrPadding16,
            ),
          ),
        ],
      ),
    );
  }
}
