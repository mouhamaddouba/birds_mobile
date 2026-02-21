import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_back_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class DosageTasksAppBarView extends ConsumerWidget {
  const DosageTasksAppBarView({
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
        Row(
          children: [
            AppBackWidget(),
            const Gap(AppDimensions.marginOrPadding10),
            Expanded(
              child: AppTextWidget(
                context.localization.dosageTasks,
                textColor: context.theme.colorScheme.primary,
                fontSize: AppDimensions.fontSize24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const Gap(AppDimensions.marginOrPadding04),
        Padding(
          padding: const EdgeInsets.only(
            left: AppDimensions.marginOrPadding40,
          ),
          child: AppTextWidget(
            context.localization.dosageTasksDescription,
            fontSize: AppDimensions.fontSize14,
            textColor: AppColors.black05,
          ),
        ),
      ],
    );
  }
}
