import 'package:birds_mobile/app/features/@application/birds/patterns_sheet/widgets/view/patterns_sheet_header_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import 'providers/patterns_sheet_controller_provider.dart';
import 'patterns_sheet_content.dart';

class PatternsSheetView extends ConsumerStatefulWidget {
  final String? title;
  final List<int> selectedIds;
  final bool isSingleSelectionMode;

  const PatternsSheetView({
    super.key,
    this.title,
    required this.selectedIds,
    this.isSingleSelectionMode = false,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PatternsSheetViewState();
}

class _PatternsSheetViewState extends ConsumerState<PatternsSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      header: PatternsSheetHeaderView(
        title: widget.title,
      ),
      content: const PatternsSheetContent(),
    );
  }

  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () async {
        final controller = ref.read(
          patternsSheetControllerProvider.notifier,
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
