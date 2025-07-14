import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdUpsertTypeView extends HookConsumerWidget {
  const BirdUpsertTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SizedBox.shrink();

    // return AppLabelValueWidget(
    //   label: 'نوع المنتج'.hardcoded,
    //   isRequired: true,
    //   valueWidget: CollectionDropDownWidget(
    //     collection: product.collection,
    //     onChange: (
    //       ProductCollection? collection,
    //     ) {
    //       final state = ref.read(
    //         birdUpsertControllerProvider,
    //       );
    //
    //       final newState = state.copyWith(
    //         product: state.product.copyWith(
    //           collectionId: collection?.id,
    //           collection: collection,
    //         ),
    //       );
    //
    //       final controller = ref.read(
    //         birdUpsertControllerProvider.notifier,
    //       );
    //       controller.updateState(
    //         newState: newState,
    //       );
    //     },
    //   ),
    // );
  }
}
