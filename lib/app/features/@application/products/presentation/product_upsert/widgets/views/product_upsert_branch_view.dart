import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../../../../dashboard/presentation/dashboard/widgets/branch_drop_down_widget.dart';
import '../../providers/product_upsert_controller_provider.dart';

class ProductUpsertBranchView extends HookConsumerWidget {
  const ProductUpsertBranchView({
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
      label: 'الفرع الذي يتواجد فيه'.hardcoded,
      isRequired: true,
      valueWidget: MarkingDropDownWidget(
        marking: product.marking,
        onChange: (
          MarkingModel? marking,
        ) {
          final state = ref.read(
            productUpsertControllerProvider,
          );

          final newState = state.copyWith(
            product: state.product.copyWith(
              markingId: marking?.id,
              marking: marking,
              clearColor: true,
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
