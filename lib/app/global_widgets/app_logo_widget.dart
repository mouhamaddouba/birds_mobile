import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/colors_extensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_assets.dart';
import 'app_image_widget.dart';

class AppLogoWidget extends StatelessWidget {
  final Color? color;
  final double? width;
  final double? height;

  const AppLogoWidget({
    super.key,
    this.color,
    this.width,
    this.height,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppImageWidget(
      path: AppAssets.logo,
      color: color ??
          AppColors.black05.applyOpacity(
            value: AppConstants.opacity_02,
          ),
      width: width ?? AppDimensions.width36,
      height: height ?? AppDimensions.height48,
    );
  }
}
