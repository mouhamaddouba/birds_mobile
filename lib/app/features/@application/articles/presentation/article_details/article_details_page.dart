import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'article_details_content.dart';
import 'providers/article_details_controller_provider.dart';
import 'widgets/views/article_details_app_bar_view.dart';

class ArticleDetailsPage extends ConsumerStatefulWidget {
  final int id;

  const ArticleDetailsPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ArticleDetailsPage> createState() => _ArticleDetailsPageState();
}

class _ArticleDetailsPageState extends ConsumerState<ArticleDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          articleDetailsControllerProvider.notifier,
        );

        controller.afterViewReady(
          id: widget.id,
        );

        controller.get(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      // appBar: ArticleDetailsAppBarView(),
      content: ArticleDetailsContent(),
    );
  }
}
