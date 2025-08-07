import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../core/values/app_colors.dart';
import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../global_pages/app_not_found_page.dart';
import '../../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../../global_widgets/app_progress_widget.dart';
import '../../../../../../global_widgets/app_refresh_indicator_widget.dart';
import '../../providers/birds_controller_provider.dart';
import '../bird/bird_widget.dart';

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

    if (viewModels.isEmpty) {
      return Center(
        child: AppNotFoundPage(),
      );
    }

    final isFoster = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    // List birds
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
      child: Stack(
        children: [
          ListView.separated(
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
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
              return BirdWidget(
                index: index,
                // viewModel: birds[index],
              );
            },
            separatorBuilder: (
              BuildContext context,
              int index,
            ) {
              return Gap(
                AppDimensions.marginOrPadding10,
              );
            },
          ),
          PositionedDirectional(
            end: AppDimensions.marginOrPadding16,
            bottom: AppDimensions.marginOrPadding16,
            child: FloatingActionButton(
              backgroundColor: context.theme.primaryColor,
              clipBehavior: Clip.hardEdge,
              child: AppIconWidget(
                iconData: Icons.add,
                color: AppColors.white01,
              ),
              onPressed: () {
                context.birdsToUpsertBird(
                  id: null,
                  isFoster: isFoster ? true : false,
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
