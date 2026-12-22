import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../global_widgets/app_no_data_found_widget.dart';
import '../../../../../../global_widgets/app_progress_widget.dart';
import '../../providers/birds_controller_provider.dart';
import '../bird/bird_widget.dart';

/// Birds list as Sliver widgets for CustomScrollView
class BirdsListView extends ConsumerWidget {
  const BirdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppProgressWidget(),
        ),
      );
    }

    final viewModels = ref.watch(
      birdsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppNoDataFoundWidget(),
        ),
      );
    }

    final isLoadingMore = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isLoadingMore,
      ),
    );

    final hasMore = ref.watch(
      birdsControllerProvider.select(
        (value) => value.hasMore,
      ),
    );

    // List birds using SliverList
    return SliverPadding(
      padding: const EdgeInsetsDirectional.only(
        start: AppDimensions.marginOrPadding16,
        end: AppDimensions.marginOrPadding16,
        bottom: AppDimensions.marginOrPadding100,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (
            BuildContext context,
            int index,
          ) {
            if (index == viewModels.length) {
              if (isLoadingMore) {
                return Padding(
                  padding: const EdgeInsets.all(
                    AppDimensions.marginOrPadding16,
                  ),
                  child: Center(
                    child: AppProgressWidget(),
                  ),
                );
              } else {
                return SizedBox.shrink();
              }
            }

            if (index >= viewModels.length - 1 && !isLoadingMore && hasMore && !isLoading) {
              WidgetsBinding.instance.addPostFrameCallback(
                (_) {
                  final controller = ref.read(
                    birdsControllerProvider.notifier,
                  );
                  controller.loadNextPage(
                    onFailure: (
                      message,
                      dialogTypeEnum,
                    ) async {
                      // Fail silently or show toast/dialog if crucial
                    },
                  );
                },
              );
            }

            return Padding(
              padding: EdgeInsets.only(
                bottom: index < viewModels.length - 1 ? AppDimensions.marginOrPadding16 : 0,
              ),
              child: AppEntrance(
                key: ValueKey(viewModels[index].bird.id),
                index: index % 8,
                child: BirdWidget(
                  index: index,
                ),
              ),
            );
          },
          childCount: viewModels.length + (hasMore || isLoadingMore ? 1 : 0),
        ),
      ),
    );
  }
}
