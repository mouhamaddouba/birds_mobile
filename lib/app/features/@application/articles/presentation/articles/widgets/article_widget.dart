import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_list_tile_widget.dart';
import '../providers/articles_controller_provider.dart';
import '../providers/articles_index_provider.dart';

class ArticleWidget extends ConsumerWidget {
  const ArticleWidget({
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

    final viewModels = ref.watch(
      articlesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      articleIndexProvider,
    );

    final viewModel = viewModels[index];
    final path = viewModel.data.imageUrl;

    return AppListTileWidget(
      title: viewModel.data.title['ar'],
      subtitle: viewModel.data.createdAt.toString().toDate(),
      prefix: AppImageWidget(
        path: path,
        width: AppDimensions.width50,
        height: AppDimensions.height50,
        fit: BoxFit.cover,
      ),
      onTap: () {
        // context.articlesToArticleDetails(
        //   id: viewModel.data.id,
        // );
      },
    );
  }
}
