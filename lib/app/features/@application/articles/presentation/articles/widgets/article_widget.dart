import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:bird_matching_app/app/features/@application/articles/presentation/articles/routing/articles_routing.dart';
import 'package:bird_matching_app/app/global_widgets/app_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../l10n/app_localization.dart';
import '../../../../../../core/storage/app_storage.dart';
import '../../../../../../core/storage/app_storage_provider.dart';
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

    final localeKey = ref
        .read(
          appStorageProvider,
        )
        .read(
          key: AppStorageKeys.localeKey,
          defaultValue: AppLocalization.arabicLocale,
        );

    final locale = localeKey.split('_').first;

    // return AppListTileWidget(
    //   title: viewModel.data.title[locale],
    //   subtitle: viewModel.data.createdAt.toString().toDate(),
    //   prefix: AppImageWidget(
    //     path: path,
    //     width: AppDimensions.width50,
    //     height: AppDimensions.height50,
    //     fit: BoxFit.cover,
    //   ),
    //   onTap: () {
    //     context.articlesToArticleDetails(
    //       id: viewModel.data.id,
    //     );
    //   },
    // );

    return AppContainerWidget(
      padding: EdgeInsets.zero,
      shadowBottom: true,
      onTap: () {
        context.articlesToArticleDetails(
          id: viewModel.data.id,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImageWidget(
            // path: path,
            path: AppAssets.imageTest,
            width: context.width,
            height: AppDimensions.height150,
            fit: BoxFit.cover,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Title
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding10,
            ),
            child: AppTextWidget(
              viewModel.data.title[locale] ?? '',
              fontWeight: FontWeight.w600,
            ),
          ),

          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
              bottom: AppDimensions.marginOrPadding10,
            ),
            child: AppTextWidget(
              viewModel.data.createdAt.toDate(
                formatType: DateTimeTypeEnum.dateFormat06,
              ),
              fontWeight: FontWeight.w400,
            ),
          )
          // Content
        ],
      ),
    );
  }
}
