import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/views/birds_action_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/views/birds_field_search_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../l10n/app_localization.dart';
import '../../../../../../../l10n/providers/app_localization_provider.dart';

class BirdsAppBarView extends ConsumerWidget {
  const BirdsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    final showBirds = ref.watch(
      birdsControllerProvider.select(
        (value) => value.showBirds,
      ),
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppTextWidget(
              getTitle(
                context: context,
                isFoster: isFoster,
                showBirds: showBirds,
              ),
              textColor: context.theme.colorScheme.primary,
              fontSize: AppDimensions.fontSize18,
              fontWeight: FontWeight.w700,
              onTap: () {},
            ),
          ],
        ),

        Gap(
          AppDimensions.height10,
        ),

        /// Search field
        if (showBirds) BirdsFieldSearchView(),
      ],
    );
  }

  String getTitle({
    required BuildContext context,
    required bool isFoster,
    required bool showBirds,
  }) {
    var title = '';

    if (showBirds && isFoster) return title = context.localization.fosterBirds;
    if (showBirds && !isFoster) return title = context.localization.theBirds;
    if (!showBirds) return title = context.localization.birdsManagement;

    return title;
  }
}
