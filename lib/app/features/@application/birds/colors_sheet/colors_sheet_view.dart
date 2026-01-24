import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/utils/app_function_utils.dart';
import '../../../../global_widgets/app_bottom_sheet_template_widget.dart';
import '../../../../global_widgets/app_default_dialog_widget.dart';
import 'providers/colors_sheet_controller_provider.dart';
import 'colors_sheet_content.dart';
import 'widgets/view/colors_sheet_header_view.dart';

class ColorsSheetView extends ConsumerStatefulWidget {
  final String? title;
  final List<int> selectedIds;
  final bool isSingleSelectionMode;
  final bool isColorModifier;

  const ColorsSheetView({
    super.key,
    this.title,
    required this.selectedIds,
    this.isSingleSelectionMode = false,
    this.isColorModifier = false,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ColorsSheetViewState();
}

class _ColorsSheetViewState extends ConsumerState<ColorsSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
    // Sheet template
    return AppBottomSheetTemplateWidget(
      header: ColorsSheetHeaderView(
        title: widget.title,
      ),
      content: const ColorsSheetContent(),
    );
  }

  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () async {
        final controller = ref.read(
          colorsSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          selectedIds: widget.selectedIds,
          isSingleSelectionMode: widget.isSingleSelectionMode,
          isColorModifier: widget.isColorModifier,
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
