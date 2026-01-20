import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertEggDatesView extends HookConsumerWidget {
  const BirdUpsertEggDatesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    // Only show for foster birds
    if (!isFoster) {
      return const SizedBox.shrink();
    }

    final bird = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    final eggDates = bird.eggDates;
    final hasEggDates = eggDates != null && eggDates.isNotEmpty;

    // Egg dates display section
    return AppLabelValueWidget(
      label: context.localization.eggDates,
      valueWidget: hasEggDates
          ? Wrap(
              spacing: AppDimensions.marginOrPadding08,
              runSpacing: AppDimensions.marginOrPadding08,
              children: eggDates
                  .map(
                    (
                      date,
                    ) =>
                        AppTextWidget(
                      date,
                      withBackground: true,
                      backgroundColor: AppColors.green07.applyOpacity(
                        value: 0.1,
                      ),
                      textColor: AppColors.green07,
                      fontSize: AppDimensions.fontSize14,
                      fontWeight: FontWeight.w500,
                      backgroundRadius: AppDimensions.radius04,
                    ),
                  )
                  .toList(),
            )
          : AppTextWidget(
              AppConstants.dashToken,
              textColor: context.disabledColor,
            ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
