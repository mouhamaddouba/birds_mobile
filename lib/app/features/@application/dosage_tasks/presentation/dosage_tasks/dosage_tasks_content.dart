import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_refresh_indicator_widget.dart';

import 'providers/dosage_tasks_controller_provider.dart';
import 'widgets/views/dosage_tasks_app_bar_view.dart';
import 'widgets/views/dosage_tasks_filter_view.dart';
import 'widgets/views/dosage_tasks_stats_view.dart';
import 'widgets/views/dosage_tasks_list_view.dart';

class DosageTasksContent extends ConsumerStatefulWidget {
  const DosageTasksContent({
    super.key,
  });

  @override
  ConsumerState<DosageTasksContent> createState() => _DosageTasksContentState();
}

class _DosageTasksContentState extends ConsumerState<DosageTasksContent> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;

    // Trigger when within 200px of the bottom
    if (current >= maxScroll - 200) {
      ref.dosageTasksController.loadNextPage(
        onFailure: (message, dialogTypeEnum) async {
          context.showAlertDialog(
            message: message,
            dialogTypeEnum: dialogTypeEnum,
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        ref.dosageTasksController.refresh(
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
        controller: _scrollController,
        slivers: [
          // App bar
          const SliverPadding(
            padding: EdgeInsets.all(
              AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: DosageTasksAppBarView(),
            ),
          ),

// Stats row
          const SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: DosageTasksStatsView(),
            ),
          ),

          const SliverToBoxAdapter(
            child: Gap(AppDimensions.marginOrPadding10),
          ),

          // Filter row
          const SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
            ),
            sliver: SliverToBoxAdapter(
              child: DosageTasksFilterView(),
            ),
          ),

          const SliverToBoxAdapter(
            child: Gap(AppDimensions.marginOrPadding16),
          ),

          // Tasks list (handles loading / empty / paged list)
          const DosageTasksListView(),
        ],
      ),
    );
  }
}
