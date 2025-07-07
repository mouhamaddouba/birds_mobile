import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/collection_drop_down_widget.dart';
import 'package:bird_matching_app/app/features/models/product_collection.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../providers/products_controller_provider.dart';

class ProductsTypeView extends ConsumerWidget {
  const ProductsTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppLabelValueWidget(
      label: 'اختر الصنف'.hardcoded,
      // isRequired: true,
      valueWidget: CollectionDropDownWidget(
        collection: null,
        onChange: (
          ProductCollection? collection,
        ) {
          final state = ref.read(
            productsControllerProvider,
          );

          final newState = state.copyWith(
            typeId: collection?.id,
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
