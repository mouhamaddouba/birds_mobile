import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';

import '../../../../../../../../global_widgets/app_label_value_widget.dart';
import '../../../../../../dashboard/presentation/dashboard/widgets/branch_drop_down_widget.dart';
import '../../../providers/transfer_orders_controller_provider.dart';

class TransferOrdersNewBranchView extends ConsumerWidget {
  const TransferOrdersNewBranchView({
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
      label: 'اختيار الفرع المتوجه إليه'.hardcoded,
      isRequired: true,
      valueWidget: MarkingDropDownWidget(
        marking: newTransferOrder.marking,
        onChange: (
          MarkingModel? marking,
        ) {
          final state = ref.read(
            transferOrdersControllerProvider,
          );

          final newState = state.copyWith(
            newTransferOrder: state.newTransferOrder.copyWith(
              markingId: marking?.id,
              marking: marking,
              clearColorId: true,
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
