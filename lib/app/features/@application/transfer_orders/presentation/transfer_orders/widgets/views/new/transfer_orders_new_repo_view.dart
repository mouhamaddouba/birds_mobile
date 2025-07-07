import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/repo_drop_down_widget.dart';

import '../../../../../../../../global_widgets/app_label_value_widget.dart';
import '../../../../../../../models/repo.dart';
import '../../../providers/transfer_orders_controller_provider.dart';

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
      valueWidget: RepoDropDownWidget(
        repo: newTransferOrder.repo,
        onChange: (
          Repo? repo,
        ) {
          final state = ref.read(
            transferOrdersControllerProvider,
          );

          final newState = state.copyWith(
            newTransferOrder: state.newTransferOrder.copyWith(
              repoId: repo?.id,
              repo: repo,
              clearBranchId: true,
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
