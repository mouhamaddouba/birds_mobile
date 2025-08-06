import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../l10n/app_localization.dart';
import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../core/storage/app_storage.dart';
import '../../../../../../core/storage/app_storage_provider.dart';
import '../providers/articles_controller_provider.dart';
import '../providers/articles_type_topic_index_provider.dart';

class CategoryWidget extends ConsumerWidget {
  const CategoryWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final categoriesViewModels = ref.watch(
      articlesControllerProvider.select(
        (value) => value.categoriesViewModels,
      ),
    );

    final index = ref.watch(
      articlesTypeTopicIndexProvider,
    );

    final isLoading = ref.watch(
      articlesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final isPaging = ref.watch(
      articlesControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final viewModel = categoriesViewModels?[index];

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    return AppTextWidget(
      viewModel?.data.name[locale] ?? '',
      fontSize: AppDimensions.fontSize14,
      isChip: true,
      withBackground: true,
      withBorder: viewModel?.isSelected ?? false,
      borderColor: viewModel?.isSelected == true ? context.theme.colorScheme.primary : context.theme.colorScheme.surface,
      onWidgetTap: isPaging || isLoading
          ? null
          : () {
              final controller = ref.read(
                articlesControllerProvider.notifier,
              );
              controller.select(
                index: index,
                viewModel: viewModel,
                onFailure: (message, dialogTypeEnum) async {
                  context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            },
    );
  }
}
