import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseaseUpsertSubmitView extends HookConsumerWidget {
  const DiseaseUpsertSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    if (!isEditingMode) {
      return SizedBox.shrink();
    }

    final disease = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.disease,
      ),
    );

    final birdIds = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.birdIds,
      ),
    );

    // Validation based on API requirements
    // Required: bird_ids, disease_type_id, diagnosed_at, symptoms, treatment
    final birdsAreEmpty = birdIds.isEmpty;
    final diseaseTypeIsNull = disease.diseaseTypeId == null;
    final diagnosedAtIsNull = disease.diagnosedAt == null;
    final symptomsIsEmpty = disease.symptoms == null || disease.symptoms!.isEmpty;
    final treatmentIsEmpty = disease.treatment == null || disease.treatment!.isEmpty;

    final buttonIsDisabled = birdsAreEmpty || diseaseTypeIsNull || diagnosedAtIsNull || symptomsIsEmpty || treatmentIsEmpty;

    return AppButtonWidget(
      text: context.localization.save,
      disabled: buttonIsDisabled,
      isGradient: true,
      onPressed: () async {
        final controller = ref.read(
          diseaseUpsertControllerProvider.notifier,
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
            // await context.showtost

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
