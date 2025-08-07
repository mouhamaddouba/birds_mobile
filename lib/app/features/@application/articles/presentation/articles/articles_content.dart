import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'widgets/views/articles_list_view.dart';
import 'widgets/views/categories_list_view.dart';

class ArticlesContent extends StatelessWidget {
  const ArticlesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Type topic list
        const CategoriesListView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Articles list
        Expanded(
          child: ArticlesListView(),
        ),
      ],
    );
  }
}
