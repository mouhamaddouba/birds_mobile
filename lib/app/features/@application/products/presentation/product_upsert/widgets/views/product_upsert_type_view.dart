import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/collection_drop_down_widget.dart';
import 'package:bird_matching_app/app/features/models/product_collection.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../providers/product_upsert_controller_provider.dart';

class ProductUpsertTypeView extends HookConsumerWidget {
  const ProductUpsertTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final product = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.product,
      ),
    );

    return AppLabelValueWidget(
      label: 'نوع المنتج'.hardcoded,
      isRequired: true,
      valueWidget: CollectionDropDownWidget(
        collection: product.collection,
        onChange: (
          ProductCollection? collection,
        ) {
          final state = ref.read(
            productUpsertControllerProvider,
          );

          final newState = state.copyWith(
            product: state.product.copyWith(
              collectionId: collection?.id,
              collection: collection,
            ),
          );

          final controller = ref.read(
            productUpsertControllerProvider.notifier,
          );
          controller.updateState(
            newState: newState,
          );
        },
      ),
    );
  }
}
