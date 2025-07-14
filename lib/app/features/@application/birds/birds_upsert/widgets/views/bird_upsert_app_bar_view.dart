import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BirdUpsertAppBarView extends StatelessWidget {
  final String titleAppBar;

  const BirdUpsertAppBarView({
    super.key,
    required this.titleAppBar,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// name with logo
        Row(
          children: [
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

        /// Filter
        AppIconWidget(
          iconData: Icons.arrow_forward,
          color: AppColors.gray01,
          onTap: () {},
        ),
      ],
    );
  }
}
