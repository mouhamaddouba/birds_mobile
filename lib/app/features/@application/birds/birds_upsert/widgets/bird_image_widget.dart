import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:gap/gap.dart';

class BirdImageWidget extends StatelessWidget {
  final String? image;
  final double? width;
  final double? height;
  final double radius;
  final void Function()? onTap;
  final void Function()? onClearTap;
  final Color? backgroundColor;
  final bool isSelected;
  final bool isPrimary;
  final void Function()? onSetPrimary;

  const BirdImageWidget({
    super.key,
    this.image,
    this.width,
    this.height,
    this.radius = AppDimensions.radius14,
    this.onTap,
    this.onClearTap,
    this.backgroundColor,
    this.isSelected = false,
    this.isPrimary = false,
    this.onSetPrimary,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(
            radius,
          ),
          child: Container(
            padding: EdgeInsets.all(
              AppDimensions.zero,
            ),
            width: width ?? AppDimensions.width80,
            height: height ?? AppDimensions.width80,
            decoration: BoxDecoration(
              color: AppColors.white01,
              borderRadius: BorderRadius.circular(
                radius,
              ),
              border: !isSelected
                  ? null
                  : Border.all(
                      color: AppColors.black00,
                      width: AppDimensions.thickness01,
                    ),
            ),
            child: Stack(
              children: [
                // Image
                AppImageWidget(
                  path: image ?? AppAssets.product,
                  width: width ?? AppDimensions.width80,
                  height: height ?? AppDimensions.width80,
                  isRounded: true,
                  radius: radius,
                  onPressed: onTap,
                  disablePreview: onTap != null,
                  backgroundColor: backgroundColor,
                  fit: BoxFit.cover,
                ),

                // Overlay
                // Positioned.fill(
                //   child: Container(
                //     color: Colors.black12,
                //   ),
                // ),

                // Remove
                if (onClearTap != null)
                  PositionedDirectional(
                    end: AppDimensions.marginOrPadding06,
                    top: AppDimensions.marginOrPadding06,
                    child: AppIconWidget(
                      iconData: Icons.clear_rounded,
                      size: AppDimensions.iconSize20,
                      color: AppColors.red03,
                      onTap: () {
                        onClearTap?.call();
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Set as Primary Radio
        if (onSetPrimary != null) ...[
          // Space
          Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Set as Primary
          AppTextWidget(
            context.localization.setAsPrimary,
            withBackground: true,
            onWidgetTap: onSetPrimary,
            fontSize: AppDimensions.fontSize10,
            textColor: isPrimary ? AppColors.green01 : AppColors.gray03,
          ),
        ],
      ],
    );
  }
}
