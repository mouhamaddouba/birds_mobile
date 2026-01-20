import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/health_dashboard_controller_provider.dart';

class HealthDashboardFilterView extends ConsumerWidget {
  const HealthDashboardFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      healthDashboardControllerProvider,
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: AppLabelValueWidget(
        label: context.localization.theBirds,
        valueWidget: ChooseBirdsWidget(
          title: context.localization.theBirds,
          isSingleSelectionMode: true,
          birds: state.bird == null
              ? null
              : [
                  state.bird!,
                ],
          isEnabled: true,
          onChanged: (
            List<Bird>? values,
          ) {
            ref
                .read(
                  healthDashboardControllerProvider.notifier,
                )
                .updateBird(
                  bird: values?.firstOrNull,
                  onFailure: (
                    message,
                    type,
                  ) async {},
                );
          },
        ),
      ),
    );
  }
}
