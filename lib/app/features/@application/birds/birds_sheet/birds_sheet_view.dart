import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import 'providers/birds_sheet_controller_provider.dart';
import 'birds_sheet_content.dart';
import 'widgets/view/birds_sheet_header_view.dart';

class BirdsSheetView extends ConsumerStatefulWidget {
  final String? title;
  final String? sex;
  final bool? isTester;
  final List<int> selectedIds;
  final bool isSingleSelectionMode;
  final bool? isFoster;

  const BirdsSheetView({
    super.key,
    this.title,
    this.sex,
    this.isTester,
    required this.selectedIds,
    this.isSingleSelectionMode = false,
    this.isFoster,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BirdsSheetViewState();
}

class _BirdsSheetViewState extends ConsumerState<BirdsSheetView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () async {
        final controller = ref.read(
          birdsSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          sex: widget.sex,
          isTester: widget.isTester,
          selectedIds: widget.selectedIds,
          isSingleSelectionMode: widget.isSingleSelectionMode,
          isFoster: widget.isFoster,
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

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      header: BirdsSheetHeaderView(
        title: widget.title,
      ),
      content: const BirdsSheetContent(),
    );
  }
}
