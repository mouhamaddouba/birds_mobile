import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/repo_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../providers/products_controller_provider.dart';

class ProductsRepoView extends ConsumerWidget {
  const ProductsRepoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppLabelValueWidget(
      label: 'اختر المستودع'.hardcoded,
      // isRequired: true,
      valueWidget: ColorDropDownWidget(
        color: null,
        onChange: (
          ColorModel? repo,
        ) {
          final state = ref.read(
            productsControllerProvider,
          );

          final newState = state.copyWith(
            repoId: repo?.id,
          );

          final controller = ref.read(
            productsControllerProvider.notifier,
          );
          controller.updateState(
            newState: newState,
          );
          controller.getAll(
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {
              await context.showAlertDialog(
                message: message,
              );
            },
          );
        },
      ),
    );
  }
}
