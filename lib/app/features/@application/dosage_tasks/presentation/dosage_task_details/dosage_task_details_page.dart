import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_back_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import 'dosage_task_details_content.dart';
import 'providers/dosage_task_details_controller_provider.dart';

class DosageTaskDetailsPage extends ConsumerStatefulWidget {
  final int taskId;

  const DosageTaskDetailsPage({
    super.key,
    required this.taskId,
  });

  @override
  ConsumerState<DosageTaskDetailsPage> createState() => _DosageTaskDetailsPageState();
}

class _DosageTaskDetailsPageState extends ConsumerState<DosageTaskDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          dosageTaskDetailsControllerProvider(widget.taskId).notifier,
        );
        controller.afterViewReady(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
              },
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
    final isStatusChanging = ref.watch(
      dosageTaskDetailsControllerProvider(widget.taskId).select(
        (s) => s.isStatusChanging,
      ),
    );

    return AppBasePage(
      appBar: Row(
        children: [
          AppBackWidget(),
          const Gap(AppDimensions.marginOrPadding10),
          AppTextWidget(
            context.localization.taskDetails,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w600,
          ),
          if (isStatusChanging) ...[
            const Gap(AppDimensions.marginOrPadding12),
            const SizedBox(
              width: AppDimensions.iconSize16,
              height: AppDimensions.iconSize16,
              child: AppProgressWidget(),
            ),
          ],
        ],
      ),
      content: DosageTaskDetailsContent(
        taskId: widget.taskId,
      ),
      withHorizontalPadding: false,
    );
  }
}
