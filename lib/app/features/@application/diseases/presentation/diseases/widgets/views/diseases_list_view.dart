import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_progress_widget.dart';
import '../../../../../../../global_widgets/app_refresh_indicator_widget.dart';
import '../../providers/diseases_controller_provider.dart';
import '../../providers/diseases_index_provider.dart';
import '../disease_widget.dart';

class DiseasesListView extends HookConsumerWidget {
  const DiseasesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final isPaging = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final paging = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.paging,
      ),
    );

    if (!isPaging && isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    if (viewModels.isEmpty) {
      return Center(
        child: AppNoDataFoundWidget(
          onRefresh: () {
            final controller = ref.read(
              diseasesControllerProvider.notifier,
            );

            controller.refresh(
              onFailure: (
                String message,
                DialogTypeEnum dialogTypeEnum,
              ) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: dialogTypeEnum,
                  onOk: () {
                    context.pop();
                  },
                );
              },
            );
          },
        ),
      );
    }

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          diseasesControllerProvider.notifier,
        );

        controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
              },
            );
          },
        );
      },
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        padding: const EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
        itemCount: viewModels.length + (isPaging || paging.nextPage == -1 ? 1 : 0),
        physics: AlwaysScrollableScrollPhysics(),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          if (isPaging && index == viewModels.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  top: AppDimensions.marginOrPadding10,
                ),
                child: AppProgressWidget(),
              ),
            );
          }

          if (paging.nextPage == -1 && index == viewModels.length) {
            return Center(
              child: AppTextWidget(
                context.localization.noMoreData,
                textColor: context.theme.textTheme.labelMedium!.color,
              ),
            );
          }

          return ProviderScope(
            overrides: [
              diseasesIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: AppEntrance(
              index: index % 6,
              child: const DiseaseWidget(),
            ),
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return const Gap(
            AppDimensions.marginOrPadding10,
          );
        },
      ),
    );
  }
}
