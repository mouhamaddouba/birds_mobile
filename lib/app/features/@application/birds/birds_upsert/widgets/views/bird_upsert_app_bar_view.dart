import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdUpsertAppBarView extends ConsumerWidget {
  final String titleAppBar;

  const BirdUpsertAppBarView({
    super.key,
    required this.titleAppBar,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              // Back
              AppBackWidget(),

              /// Logo
              AppIconWidget(
                iconPath: AppAssets.bird,
                color: context.theme.colorScheme.primary,
              ),

              /// Space
              Gap(AppDimensions.width08),

              /// title
              AppTextWidget(
                titleAppBar,
                textColor: context.theme.colorScheme.primary,
                fontSize: AppDimensions.fontSize18,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
        ),
        AppIconWidget(
          iconData: isEditingMode ? Icons.edit_off_rounded : Icons.edit,
          color: context.theme.colorScheme.primary,
          onTap: () {
            final controller = ref.read(
              birdUpsertControllerProvider.notifier,
            );

            controller.toggleIsEditingMode();
          },
        )
      ],
    );
  }
}
