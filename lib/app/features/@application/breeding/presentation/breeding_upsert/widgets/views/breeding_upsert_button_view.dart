import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import '../../providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertButtonView extends ConsumerWidget {
  const BreedingUpsertButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isUpserting = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.isUpserting,
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          AppButtonWidget(
            text: context.localization.save,
            isLoading: isUpserting,
            onPressed: isUpserting
                ? null
                : () {
                    final controller = ref.read(
                      breedingUpsertControllerProvider.notifier,
                    );
                    controller.upsert(
                      onSuccess: () async {
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      onFailure: (
                        message,
                        dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                        );
                      },
                    );
                  },
          ),
          const Gap(AppDimensions.marginOrPadding16),
          AppButtonWidget(
            text: context.localization.cancel,
            color: Colors.grey,
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
