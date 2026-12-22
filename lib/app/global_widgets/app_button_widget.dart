import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_constants.dart';
import '../core/motion/app_iridescence.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppButtonWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final double? width;
  final double? height;
  final double? radius;
  final Function()? onPressed;
  final Color? color;
  final Color? borderColor;
  final Color? textColor;
  final bool isBordered;
  final bool disabled;
  final Widget? icon;
  final bool isaAfterTextIconExpanded;
  final Widget? afterTextIcon;
  final EdgeInsetsDirectional? padding;
  final Gradient? gradient;
  final bool isGradient;
  final bool isLoading;

  const AppButtonWidget({
    super.key,
    required this.text,
    this.fontSize = AppDimensions.fontSize16,
    this.width,
    this.height,
    this.radius,
    this.fontWeight = FontWeight.w500,
    this.isBordered = false,
    required this.onPressed,
    this.color,
    this.borderColor,
    this.textColor,
    this.disabled = false,
    this.icon,
    this.isaAfterTextIconExpanded = false,
    this.afterTextIcon,
    this.padding = EdgeInsetsDirectional.zero,
    this.gradient,
    this.isGradient = false,
    this.isLoading = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      radius: radius ?? AppDimensions.radius50,
      onTap: (disabled || isLoading) ? null : onPressed,
      onPressedColor: AppColors.gray01.withOpacity(
        AppConstants.opacity_02,
      ),
      child: _isSignature
          ? AppAmbientLoop(
              builder: (context, t, _) => _buildInk(
                context: context,
                signatureGradient: AppIridescence.linear(t),
              ),
            )
          : _buildInk(
              context: context,
            ),
    );
  }

  /// Plain primary buttons wear the shifting plumage gradient.
  bool get _isSignature => color == null && !isBordered && !disabled && !isGradient && gradient == null;

  Widget _buildInk({
    required BuildContext context,
    Gradient? signatureGradient,
  }) {
    return Ink(
      padding: padding,
      width: width,
      height: height ?? AppDimensions.fieldHeight48,
      decoration: BoxDecoration(
        border: Border.all(
          color: _getBorderColor(
            context: context,
          ),
          width: AppDimensions.borderWidth,
        ),
        color: _getColor(
          context: context,
        ),
        boxShadow: signatureGradient != null
            ? [
                BoxShadow(
                  color: AppIridescence.teal.withValues(alpha: 0.28),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                  spreadRadius: -6,
                ),
              ]
            : null,
        gradient: signatureGradient ??
            (gradient != null && !disabled ? gradient : null) ??
            (isGradient && !disabled && !isBordered
                ? LinearGradient(
                    colors: [
                      context.theme.colorScheme.primary,
                      AppColors.black00,
                    ],
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                  )
                : null),
        borderRadius: BorderRadius.circular(
          radius ?? AppDimensions.radius50,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: isLoading
            ? [
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              ]
            : [
                // Space
                if (icon == null && isaAfterTextIconExpanded)
                  Gap(
                    AppDimensions.marginOrPadding40,
                  ),

                // Icon
                if (icon != null) icon!,

                // Space
                SizedBox(
                  width: icon != null ? AppDimensions.marginOrPadding08 : AppDimensions.zero,
                ),

                // Spacer
                if (isaAfterTextIconExpanded) Spacer(),

                // Text
                AppTextWidget(
                  text,
                  textColor: _getTextColor(
                    context: context,
                  ),
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                ),

                // Space
                if (afterTextIcon != null && !isaAfterTextIconExpanded)
                  SizedBox(
                    width: AppDimensions.marginOrPadding08,
                  ),

                // Spacer
                if (isaAfterTextIconExpanded) Spacer(),

                // Icon
                if (afterTextIcon != null) afterTextIcon!,

                // Space
                if (isaAfterTextIconExpanded)
                  Gap(
                    AppDimensions.marginOrPadding16,
                  ),
              ],
      ),
    );
  }

  Color _getColor({
    required BuildContext context,
  }) {
    if (color != null) {
      return color!;
    }

    return disabled
        ? AppColors.onLight300
        : isBordered
            ? context.theme.scaffoldBackgroundColor
            : color ?? context.theme.colorScheme.primary;
  }

  Color _getBorderColor({
    required BuildContext context,
  }) {
    return disabled
        ? AppColors.disabled
        : isBordered
            ? borderColor ?? Colors.transparent
            : Colors.transparent;
  }

  Color _getTextColor({
    required BuildContext context,
  }) {
    return textColor ?? context.theme.colorScheme.onPrimary;
  }
}
