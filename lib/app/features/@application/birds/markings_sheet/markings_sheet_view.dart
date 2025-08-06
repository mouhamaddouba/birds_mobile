import 'package:bird_matching_app/app/features/@application/birds/markings_sheet/widgets/view/birds_sheet_header_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import 'providers/markings_sheet_controller_provider.dart';
import 'markings_sheet_content.dart';

class MarkingsSheetView extends ConsumerStatefulWidget {
  final String? title;
  final List<int> selectedIds;
  final bool isSingleSelectionMode;

  const MarkingsSheetView({
    super.key,
    this.title,
    required this.selectedIds,
    this.isSingleSelectionMode = false,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MarkingsSheetViewState();
}

class _MarkingsSheetViewState extends ConsumerState<MarkingsSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      header: MarkingsSheetHeaderView(
        title: widget.title,
      ),
      content: const MarkingsSheetContent(),
    );
  }

  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          markingsSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          selectedIds: widget.selectedIds,
          isSingleSelectionMode: widget.isSingleSelectionMode,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );
  }
}
