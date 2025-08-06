import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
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
  final String? sex;
  final bool? isTester;
  final List<int> selectedIds;
  final bool isSingleSelectionMode;

  const ColorsSheetView({
    super.key,
    this.title,
    this.sex,
    this.isTester,
    required this.selectedIds,
    this.isSingleSelectionMode = false,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ColorsSheetViewState();
}

class _ColorsSheetViewState extends ConsumerState<ColorsSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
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

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          colorsSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          sex: widget.sex,
          isTester: widget.isTester,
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
