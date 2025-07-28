import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/article_details_controller_provider.dart';
import 'widgets/views/article_details_image_view.dart';
import 'widgets/views/article_details_info_view.dart';

class ArticleDetailsContent extends ConsumerWidget {
  const ArticleDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      articleDetailsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return AppProgressWidget();
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ArticleDetailsImageView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),
          // Info
          ArticleDetailsInfoView(),
        ],
      ),
    );
  }
}
