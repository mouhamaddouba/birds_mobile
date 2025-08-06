import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../hooks/colors_sheet_search_hook.dart';
import '../../providers/colors_sheet_controller_provider.dart';

class ColorsSheetSearchFieldView extends HookConsumerWidget {
  const ColorsSheetSearchFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final searchTextEditingController = useColorsSheetSearch(
      ref: ref,
      initialText: '',
    );

    final searchText = ref.watch(
      colorsSheetControllerProvider.select(
        (value) => value.search,
      ),
    );

    return AppTextFieldWidget(
      height: AppDimensions.height40,
      hintText: context.localization.search,
      textController: searchTextEditingController,
      maxLines: 1,
      textInputAction: TextInputAction.search,
      onFieldSubmitted: (String text) {
        ref
            .read(
          colorsSheetControllerProvider.notifier,
        )
            .search(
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
      prefixIconData: Icons.search,
      suffixIconData: searchText == null || searchText.isEmpty == true ? null : Icons.clear,
      onSuffixIconTap: () {
        ref
            .read(
              colorsSheetControllerProvider.notifier,
            )
            .clearSearch(
              controller: searchTextEditingController,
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
      textAlign: TextAlign.start,
    );
  }
}
