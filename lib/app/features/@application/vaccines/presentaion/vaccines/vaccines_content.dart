import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/providers/vaccines_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/vaccines_list_view.dart';

class VaccinesContent extends ConsumerWidget {
  const VaccinesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(
            start: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
            bottom: AppDimensions.marginOrPadding10,
          ),
          child: AppLabelValueWidget(
            label: context.localization.theBird,
            valueWidget: ChooseBirdsWidget(
              isEnabled: true,
              isSingleSelectionMode: true,
              onChanged: (
                birds,
              ) {
                final controller = ref.read(
                  vaccinesControllerProvider.notifier,
                );
                controller.updateBirdFilter(
                  birdId: birds?.firstOrNull?.id,
                  onFailure: (
                    message,
                    dialogTypeEnum,
                  ) async {
                    context.showAlertDialog(
                      message: message,
                      dialogTypeEnum: dialogTypeEnum,
                    );
                  },
                );
              },
            ),
          ),
        ),

        //
        Expanded(
          child: const VaccinesListView(),
        ),
      ],
    );
  }
}
