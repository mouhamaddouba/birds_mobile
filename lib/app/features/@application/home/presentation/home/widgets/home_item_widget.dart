import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_logo_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class HomeItemWidget extends StatelessWidget {
  final String text;
  final String iconPath;
  final int count;
  final void Function() onTap;

  const HomeItemWidget({
    super.key,
    required this.text,
    required this.iconPath,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius16,
        ),
      ),
      elevation: AppDimensions.elevation04,
      child: AppRippleWidget(
        onTap: onTap,
        radius: AppDimensions.radius16,
        child: Ink(
          padding: EdgeInsetsDirectional.only(
            start: AppDimensions.marginOrPadding10,
            top: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
            bottom: AppDimensions.marginOrPadding10,
          ),
          decoration: BoxDecoration(
            color: context.theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(
              AppDimensions.radius16,
            ),
          ),
          child: Stack(
            children: [
              // Info
              Row(
                children: [
                  // Icon
                  AppImageWidget(
                    path: iconPath,
                    width: AppDimensions.width80,
                    height: AppDimensions.width80,
                  ),

                  // Space
                  Gap(
                    AppDimensions.marginOrPadding20,
                  ),

                  // Text
                  Expanded(
                    child: AppTextWidget(
                      text,
                      textColor: AppColors.black05,
                      fontSize: AppDimensions.fontSize18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              // Logo
              PositionedDirectional(
                end: AppDimensions.zero,
                bottom: AppDimensions.zero,
                child: AppLogoWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
