import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/view_models/bird_view_model.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdYearMarkingsWidget extends HookConsumerWidget {
  final int index;
  // final BirdViewModel viewModel;

  const BirdYearMarkingsWidget({
    super.key,
    required this.index,
    // required this.viewModel,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        /// Sex and hatchYear
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            /// hatchYear
            AppTextWidget(
              // bird.hatchYear.toString(),
              '2023',
              textColor: AppColors.black07,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.w500,
              maxLines: AppConstants.maxLines1,
            ),

            /// Space
            Gap(AppDimensions.marginOrPadding08),

            /// Sex
            Container(
              width: AppDimensions.width18,
              height: AppDimensions.height18,
              decoration: BoxDecoration(
                border: Border.all(
                  width: AppDimensions.width02,
                  // color: viewModel.bird.sex == 'Hen' ? AppColors.required : AppColors.required,
                  color: context.theme.primaryColor,
                ),
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius50,
                ),
              ),
            ),
          ],
        ),

        /// Space
        Gap(AppDimensions.marginOrPadding20),

        /// Color
        Row(
          children: [
            /// Color const
            AppTextWidget(
              // 'Color:\t${bird.color.toString()}',
              'العلامة:',
              textColor: AppColors.black03,
              fontSize: AppDimensions.fontSize14,
              fontWeight: FontWeight.w400,
              maxLines: AppConstants.maxLines1,
            ),

            /// Space
            Gap(AppDimensions.marginOrPadding04),

            /// Color from api
            AppTextWidget(
              // 'Color:\t${bird.color.toString()}',
              'خط مرقع',
              textColor: AppColors.black03,
              fontSize: AppDimensions.fontSize14,
              fontWeight: FontWeight.w700,
              maxLines: AppConstants.maxLines1,
            ),
          ],
        ),
      ],
    );
  }
}
