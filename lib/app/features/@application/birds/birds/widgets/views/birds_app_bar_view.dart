import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/views/birds_field_search_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BirdsAppBarView extends StatelessWidget {
  final String titleAppBar;

  const BirdsAppBarView({
    super.key,
    required this.titleAppBar,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        Row(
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
              iconData: Icons.filter_list,
              color: AppColors.gray01,
              onTap: () {},
            ),
          ],
        ),

        /// space gap
        Gap(
          AppDimensions.height20,
        ),

        /// Search field
        BirdsSearchWidget(),
      ],
    );
  }
}
