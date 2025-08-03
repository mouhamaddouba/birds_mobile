import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import '../../../../../../../routing/app_router_utils.dart';
import '../../providers/prevention_upsert_controller_provider.dart';

class PreventionUpsertSubmitView extends HookConsumerWidget {
  const PreventionUpsertSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    if (!isEditingMode) {
      return SizedBox.shrink();
    }

    final prevention = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.prevention,
      ),
    );

    final vaccineNameIsNull = prevention.bird == null;
    final nextDueDateIsNull = prevention.nextDueDate == null;
    final administeredAtIsNull = prevention.administeredAt == null;
    final notesIsNull = prevention.notes == null || prevention.notes?.isEmpty == true;
    final dosageIsNull = prevention.dosage.isEmpty == true;
    final preventionTypeIsNull = prevention.preventionType == null;

    final buttonIsDisabled = vaccineNameIsNull || preventionTypeIsNull || dosageIsNull || nextDueDateIsNull || administeredAtIsNull || notesIsNull;

    return AppButtonWidget(
      text: context.localization.save,
      disabled: buttonIsDisabled,
      isGradient: true,
      onPressed: () async {
        final controller = ref.read(
          preventionUpsertControllerProvider.notifier,
        );

        await controller.upsert(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
          onSuccess: (String message) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: DialogTypeEnum.success,
              onOk: () {
                AppRouterUtils.router.pop();
                AppRouterUtils.router.pop();
              },
            );
          },
        );
      },
    );
  }
}
