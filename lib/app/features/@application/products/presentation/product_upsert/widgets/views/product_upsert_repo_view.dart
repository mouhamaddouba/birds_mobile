import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/repo_drop_down_widget.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_upsert/providers/product_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

class ProductUpsertRepoView extends HookConsumerWidget {
  const ProductUpsertRepoView({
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
      label: 'المستودع الذي يتواجد فيه'.hardcoded,
      isRequired: true,
      valueWidget: ColorDropDownWidget(
        color: product.colorModel,
        onChange: (
          ColorModel? color,
        ) {
          final state = ref.read(
            productUpsertControllerProvider,
          );

          final newState = state.copyWith(
            product: state.product.copyWith(
              clearBranch: true,
              colorId: color?.id,
              colorModel: color,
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
