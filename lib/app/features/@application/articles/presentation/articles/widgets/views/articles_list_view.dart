import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/articles_scroll_controller_hook.dart';
import '../../providers/articles_controller_provider.dart';
import '../../providers/articles_index_provider.dart';
import '../article_widget.dart';

class ArticlesListView extends HookConsumerWidget {
  const ArticlesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      articlesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );
    if (isLoading) {
      return AppProgressWidget();
    }

    final viewModels = ref.watch(
      articlesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isEmpty) {
      return AppNoDataFoundWidget(
        onRefresh: () {
          final controller = ref.read(
            articlesControllerProvider.notifier,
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

    final scrollController = useScrollController();

    useArticlesScrollController(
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

    final isPaging = ref.watch(
      articlesControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final paging = ref.watch(
      articlesControllerProvider.select(
        (value) => value.paging,
      ),
    );

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          articlesControllerProvider.notifier,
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
        padding: const EdgeInsetsDirectional.only(
          bottom: AppDimensions.marginOrPadding16,
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        controller: scrollController,
        itemCount: viewModels.length + (isPaging || paging.nextPage == -1 ? 1 : 0),
        physics: const AlwaysScrollableScrollPhysics(),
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
              articleIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: AppEntrance(
              index: index % 6,
              child: const ArticleWidget(),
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
