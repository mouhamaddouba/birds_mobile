import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_back_widget.dart';
import 'package:gap/gap.dart';
import '../../providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertAppBarView extends ConsumerWidget {
  const BreedingUpsertAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final id = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.id,
      ),
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                const AppBackWidget(),
                const Gap(AppDimensions.marginOrPadding12),
                AppTextWidget(
                  id == null ? context.localization.addBreeding : context.localization.editBreeding,
                  textColor: context.theme.colorScheme.primary,
                  fontSize: AppDimensions.fontSize18,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
