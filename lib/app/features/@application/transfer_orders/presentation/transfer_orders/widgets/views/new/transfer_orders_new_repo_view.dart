import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/repo_drop_down_widget.dart';
import 'package:bird_matching_app/app/features/@application/transfer_orders/presentation/transfer_orders/providers/transfer_orders_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../dashboard/presentation/dashboard/models/color/color_model.dart' show ColorModel;

class TransferOrdersNewRepoView extends ConsumerWidget {
  const TransferOrdersNewRepoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final newTransferOrder = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.newTransferOrder,
      ),
    );

    return AppLabelValueWidget(
      label: 'اختيار المستودع المتوجه إليه'.hardcoded,
      isRequired: true,
      valueWidget: ColorDropDownWidget(
        color: newTransferOrder.color,
        onChange: (
          ColorModel? color,
        ) {
          final state = ref.read(
            transferOrdersControllerProvider,
          );

          final newState = state.copyWith(
            newTransferOrder: state.newTransferOrder.copyWith(
              colorId: color?.id,
              color: color,
              clearMarkingId: true,
            ),
          );

          final controller = ref.read(
            transferOrdersControllerProvider.notifier,
          );
          controller.updateState(
            newState: newState,
          );
        },
      ),
    );
  }
}
