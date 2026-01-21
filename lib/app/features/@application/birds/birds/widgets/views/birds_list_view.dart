import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../core/values/app_colors.dart';
import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../global_widgets/app_no_data_found_widget.dart';
import '../../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../../global_widgets/app_progress_widget.dart';
import '../../providers/birds_controller_provider.dart';
import '../bird/bird_widget.dart';

/// Birds list as Sliver widgets for CustomScrollView
class BirdsSliverList extends ConsumerWidget {
  const BirdsSliverList({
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
            return Padding(
              padding: EdgeInsets.only(
                bottom: index < viewModels.length - 1 ? AppDimensions.marginOrPadding16 : 0,
              ),
              child: BirdWidget(
                index: index,
              ),
            );
          },
          childCount: viewModels.length,
        ),
      ),
    );
  }
}
