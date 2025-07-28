import 'package:collection/collection.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../model/category.dart';
import '../../providers/articles_controller_provider.dart';
import '../../providers/articles_type_topic_index_provider.dart';
import '../../view_models/category_view_model.dart';
import '../category_widget.dart';

class CategoriesListView extends ConsumerWidget {
  const CategoriesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Consumer(
      builder: (
        BuildContext context,
        WidgetRef ref,
        Widget? widget,
      ) {
        final categoriesViewModels = ref.watch(
          articlesControllerProvider.select(
            (value) => value.categoriesViewModels,
          ),
        );

        return Row(
          children: [
            // Space
            const Gap(
              AppDimensions.marginOrPadding16,
            ),

            // List
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                alignment: WrapAlignment.start,
                spacing: AppDimensions.marginOrPadding10,
                children: categoriesViewModels!.mapIndexed(
                  (
                    int index,
                      CategoryViewModel category,
                  ) {
                    return ProviderScope(
                      overrides: [
                        articlesTypeTopicIndexProvider.overrideWithValue(
                          index,
                        ),
                      ],
                      child: const CategoryWidget(),
                    );
                  },
                ).toList(),
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding16,
            ),
          ],
        );
      },
    );
  }
}
