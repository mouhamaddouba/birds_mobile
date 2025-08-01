import 'package:bird_matching_app/app/core/extensions/colors_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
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

    return Stack(
      children: [
        AppImageWidget(
          path: path,
          width: double.infinity,
          height: AppDimensions.height400,
          isRounded: true,
          radius: AppDimensions.radius08,
          disablePreview: false,
          fit: BoxFit.cover,
          fileWithPlaceholder: false,
        ),
        PositionedDirectional(
          top: AppDimensions.marginOrPadding10,
          start: AppDimensions.marginOrPadding10,
          child: AppBackWidget(
            backgroundColor: AppColors.white01.applyOpacity(),
          ),
        ),
      ],
    );
  }
}
