import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/providers/pedigree_list_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/widgets/pedigree_bird_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PedigreeListView extends ConsumerWidget {
  const PedigreeListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pedigreeListControllerProvider);

    if (state.isLoading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppProgressWidget(),
        ),
      );
    }

    final viewModels = state.viewModels;

    if (viewModels.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppNoDataFoundWidget(),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsetsDirectional.only(
        start: AppDimensions.marginOrPadding16,
        end: AppDimensions.marginOrPadding16,
        bottom: AppDimensions.marginOrPadding100,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            if (index == viewModels.length) {
              if (state.isLoadingMore) {
                return const Padding(
                  padding: EdgeInsets.all(AppDimensions.marginOrPadding16),
                  child: Center(child: AppProgressWidget()),
                );
              }
              return const SizedBox.shrink();
            }

            // Pagination logic
            if (index >= viewModels.length - 1 && !state.isLoadingMore && state.hasMore && !state.isLoading) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ref.read(pedigreeListControllerProvider.notifier).loadNextPage(onFailure: (m, d) async {});
              });
            }

            return Padding(
              padding: EdgeInsets.only(
                bottom: index < viewModels.length - 1 ? AppDimensions.marginOrPadding16 : 0,
              ),
              child: AppEntrance(
                index: index % 6,
                child: PedigreeBirdWidget(index: index),
              ),
            );
          },
          childCount: viewModels.length + (state.hasMore || state.isLoadingMore ? 1 : 0),
        ),
      ),
    );
  }
}
