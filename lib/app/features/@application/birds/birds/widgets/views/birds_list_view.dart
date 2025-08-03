import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_switch_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:flutter/widgets.dart';

import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../global_widgets/app_progress_widget.dart';
import '../../../../../../global_widgets/app_refresh_indicator_widget.dart';
import '../../providers/birds_controller_provider.dart';
import '../bird_card_widget.dart';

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
      return Center(
        child: AppProgressWidget(),
      );
    }

    final viewModels = ref.watch(
      birdsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    // if (viewModels.isEmpty) {
    //   return Center(
    //     child: AppNotFoundPage(),
    //   );
    // }

    /// List birds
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
      child: ListView.separated(
        padding: EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding10,
          end: AppDimensions.marginOrPadding10,
          bottom: AppDimensions.marginOrPadding100,
        ),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: viewModels.length,
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          return BirdCardWidget(
            index: index,
            // viewModel: birds[index],
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return Gap(
            AppDimensions.marginOrPadding20,
          );
        },
      ),
    );
  }
}
