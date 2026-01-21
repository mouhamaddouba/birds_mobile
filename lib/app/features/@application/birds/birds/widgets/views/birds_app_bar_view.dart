import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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

            // Actions
            // if (showBirds) const BirdsActionView(),
          ],
        ),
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
