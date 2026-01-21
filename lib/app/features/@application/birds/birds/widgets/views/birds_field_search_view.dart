import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/hooks/birds_search_hook.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdsFieldSearchView extends HookConsumerWidget {
  const BirdsFieldSearchView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final searchText = ref.watch(
      birdsControllerProvider.select(
        (value) => value.search,
      ),
    );

    final searchTextEditingController = useBirdsSearch(
      ref: ref,
      initialText: searchText,
    );

    useEffect(
      () {
        if (searchText != searchTextEditingController.text) {
          searchTextEditingController.text = searchText;
        }

        return null;
      },
      [
        searchText,
      ],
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
          birdsControllerProvider.notifier,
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
              birdsControllerProvider.notifier,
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
