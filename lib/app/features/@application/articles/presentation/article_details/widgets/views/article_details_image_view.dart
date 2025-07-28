import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import '../../providers/article_details_controller_provider.dart';

class ArticleDetailsImageView extends ConsumerWidget {
  const ArticleDetailsImageView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final article = ref.watch(
      articleDetailsControllerProvider.select(
        (value) => value.article,
      ),
    );

    if (article.imageUrl.isEmpty) {
      return SizedBox.shrink();
    }

    final path = article.imageUrl;

    return AppImageWidget(
      path: path,
      width: double.infinity,
      height: AppDimensions.height400,
      isRounded: true,
      radius: AppDimensions.radius08,
      disablePreview: false,
      fit: BoxFit.cover,
      fileWithPlaceholder: false,
    );
  }
}
