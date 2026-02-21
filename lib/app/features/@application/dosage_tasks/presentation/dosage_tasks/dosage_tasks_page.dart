import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import 'dosage_tasks_content.dart';
import 'providers/dosage_tasks_controller_provider.dart';

class DosageTasksPage extends ConsumerStatefulWidget {
  const DosageTasksPage({
    super.key,
  });

  @override
  ConsumerState<DosageTasksPage> createState() => _DosageTasksPageState();
}

class _DosageTasksPageState extends ConsumerState<DosageTasksPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        ref.dosageTasksController.afterViewReady(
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
    return const AppBasePage(
      content: DosageTasksContent(),
      withHorizontalPadding: false,
    );
  }
}
