import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';

class AppBorderedContainerWidget extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final Color? color;
  final EdgeInsetsDirectional padding;
  final void Function()? onTap;

  const AppBorderedContainerWidget({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.color,
    this.padding = EdgeInsetsDirectional.zero,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? context.theme.scaffoldBackgroundColor,
          border: Border.all(
            color: AppColors.white05,
            width: AppDimensions.thickness01,
          ),
          borderRadius: BorderRadius.circular(
            AppDimensions.radius14,
          ),
        ),
        child: child,
      ),
    );
  }
}
