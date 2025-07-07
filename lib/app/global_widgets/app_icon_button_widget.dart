import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';

class AppIconButtonWidget extends StatelessWidget {
  final IconData iconData;
  final Color? color;
  final Color? backgroundColor;
  final void Function()? onTap;
  final double iconSize;
  final double width;
  final double height;

  const AppIconButtonWidget({
    super.key,
    required this.iconData,
    this.color,
    this.backgroundColor,
    required this.onTap,
    this.iconSize = AppDimensions.iconSize24,
    this.width = AppDimensions.width40,
    this.height = AppDimensions.height40,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SizedBox(
      height: height,
      width: width,
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
        color: backgroundColor ?? context.theme.colorScheme.surface,
        elevation: AppDimensions.appElevation,
        child: AppIconWidget(
          iconData: iconData,
          color: color ?? context.theme.colorScheme.primary,
          withBackground: true,
          backgroundColor: backgroundColor ?? context.theme.colorScheme.surface,
          backgroundRadius: AppDimensions.radius08,
          backgroundSize: AppDimensions.iconSize24,
          onTap: onTap,
          size: iconSize,
        ),
      ),
    );
  }
}
