import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class BreedingListAppBarView extends ConsumerWidget {
  const BreedingListAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextWidget(
          context.localization.breedingRecords,
          textColor: context.theme.colorScheme.primary,
          fontSize: AppDimensions.fontSize24,
          fontWeight: FontWeight.w700,
        ),
        // Space
        const Gap(AppDimensions.marginOrPadding04),
        AppTextWidget(
          context.localization.breedingRecordsDescription,
          fontSize: AppDimensions.fontSize14,
          textColor: AppColors.black05,
        ),
      ],
    );
  }
}
