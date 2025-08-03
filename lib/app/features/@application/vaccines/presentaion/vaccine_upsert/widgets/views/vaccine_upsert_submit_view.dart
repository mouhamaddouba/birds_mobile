import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import '../../providers/vaccine_upsert_controller_provider.dart';

class VaccineUpsertSubmitView extends HookConsumerWidget {
  const VaccineUpsertSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    if (!isEditingMode) {
      return SizedBox.shrink();
    }

    final vaccine = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.vaccine,
      ),
    );

    final vaccineNameIsNull = vaccine.bird == null;
    final nextDueDateIsNull = vaccine.nextDueDate == null;
    final administeredAtIsNull = vaccine.dateAdministered == null;
    final notesIsNull = vaccine.notes == null || vaccine.notes?.isEmpty == true;
    final vaccineTypeIsNull = vaccine.vaccineType == null;
    final buttonIsDisabled = vaccineNameIsNull || vaccineTypeIsNull || nextDueDateIsNull || administeredAtIsNull || notesIsNull;

    return AppButtonWidget(
      text: context.localization.save,
      disabled: buttonIsDisabled,
      isGradient: true,
      onPressed: () async {
        final controller = ref.read(
          vaccineUpsertControllerProvider.notifier,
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
                context.pop();
                context.pop();
              },
            );
          },
        );
      },
    );
  }
}
