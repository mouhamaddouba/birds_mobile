import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';

class AppDividerWidget extends StatelessWidget {
  final double? height;
  final Color color;
  final double? indent;
  final double? endIndent;
  final double thickness;
  final double topValue;
  final double bottomValue;

  const AppDividerWidget({
    super.key,
    this.height = AppDimensions.zero,
    this.color = AppColors.gray10,
    this.indent,
    this.endIndent,
    this.thickness = AppDimensions.thickness01,
    this.topValue = AppDimensions.marginOrPadding10,
    this.bottomValue = AppDimensions.marginOrPadding10,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    // Divider
    return Divider(
      height: height,
      color: color,
      indent: indent,
      endIndent: endIndent,
      thickness: thickness,
    ).addMargin(
      top: topValue,
      bottom: bottomValue,
    );
  }
}
