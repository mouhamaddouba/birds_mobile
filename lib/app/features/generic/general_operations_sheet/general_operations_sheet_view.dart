import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'general_operations_sheet_content.dart';
import 'providers/general_operations_sheet_controller_provider.dart';

class GeneralOperationSheetView extends ConsumerWidget {
  final bool withDelete;
  final bool withEdit;
  final void Function()? onDelete;
  final void Function()? onEdit;

  const GeneralOperationSheetView({
    super.key,
    this.withDelete = false,
    this.withEdit = false,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          generalOperationSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          withDelete: withDelete,
          withEdit: withEdit,
        );
      },
    );

    return AppBottomSheetTemplateWidget(
      content: GeneralOperationSheetContent(
        onDelete: onDelete,
        onEdit: onEdit,
      ),
      // header: GeneralOperationsHeaderView(),
    );
  }
}
