import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../global_widgets/app_profile_info_widget.dart';

class UserWidget extends ConsumerWidget {
  final String name;
  final String? address;
  final String? image;

  const UserWidget({
    super.key,
    required this.name,
    required this.address,
    required this.image,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userAsyncValue = ref.watch(
      userProvider,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Image
        AppImageWidget(
          path: image ?? AppAssets.profileTest,
          width: AppDimensions.width40,
          height: AppDimensions.height40,
          isCircle: true,
          fit: BoxFit.cover,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Info
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name
            AppTextWidget(
              name,
              textColor: AppColors.black07,
              fontSize: AppDimensions.fontSize18,
              fontWeight: FontWeight.w700,
            ),

            // Address
            if (address != null)
              AppTextWidget(
                address!,
                textColor: AppColors.black06,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w400,
              ),
          ],
        )
      ],
    );
  }
}
