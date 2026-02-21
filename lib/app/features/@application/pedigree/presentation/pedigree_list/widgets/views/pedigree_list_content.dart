import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/pedigree_list_controller_provider.dart';
import 'pedigree_filters_view.dart';
import 'pedigree_list_view.dart';

class PedigreeListContent extends ConsumerWidget {
  const PedigreeListContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(pedigreeListControllerProvider.notifier);
        controller.refresh(
          onFailure: (message, dialogTypeEnum) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      child: CustomScrollView(
        slivers: [
          // Header info or stats could go here if needed
          const SliverGap(AppDimensions.marginOrPadding16),

          // Filters
          const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.marginOrPadding16),
            sliver: SliverToBoxAdapter(
              child: PedigreeFiltersView(),
            ),
          ),

          const SliverGap(AppDimensions.marginOrPadding16),

          // Pedigree List
          const PedigreeListView(),

          const SliverGap(AppDimensions.marginOrPadding16),
        ],
      ),
    );
  }
}
