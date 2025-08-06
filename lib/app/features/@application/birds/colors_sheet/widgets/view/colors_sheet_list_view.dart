import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../global_widgets/app_no_data_found_widget.dart';
import '../../../../../../global_widgets/app_refresh_indicator_widget.dart';
import '../../hooks/colors_sheet_scroll_controller_hook.dart';
import '../../providers/colors_sheet_controller_provider.dart';
import '../../providers/colors_sheet_user_index_provider.dart';
import '../../widgets/color_sheet_widget.dart';

class ColorsSheetListView extends HookConsumerWidget {
  const ColorsSheetListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scrollController = useColorsSheetScrollController(
      ref: ref,
      onError: (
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

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          colorsSheetControllerProvider.notifier,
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
      child: Consumer(
        builder: (
          BuildContext context,
          WidgetRef ref,
          Widget? child,
        ) {
          final searchViewModels = ref.watch(
            colorsSheetControllerProvider.select(
              (value) => value.searchViewModels,
            ),
          );

          if (searchViewModels.isEmpty) {
            AppNoDataFoundWidget(
              onRefresh: () {
                final controller = ref.read(
                  colorsSheetControllerProvider.notifier,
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
            );
          }

          final isPaging = ref.watch(
            colorsSheetControllerProvider.select(
              (value) => value.isPaging,
            ),
          );

          final paging = ref.watch(
            colorsSheetControllerProvider.select(
              (value) => value.paging,
            ),
          );

          return ListView.separated(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            controller: scrollController,
            itemCount: searchViewModels.length + (isPaging || paging.nextPage == -1 ? 1 : 0),
            physics: const AlwaysScrollableScrollPhysics(),
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              if (isPaging && index == searchViewModels.length) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: AppDimensions.marginOrPadding10,
                    ),
                    child: AppProgressWidget(),
                  ),
                );
              }

              if (paging.nextPage == -1 && index == searchViewModels.length) {
                return Center(
                  child: AppTextWidget(
                    context.localization.noMoreData,
                    textColor: context.theme.textTheme.labelMedium!.color,
                  ),
                );
              }

              return ProviderScope(
                overrides: [
                  colorsSheetColorIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: ColorSheetWidget(),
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
          );
        },
      ),
    );
  }
}
