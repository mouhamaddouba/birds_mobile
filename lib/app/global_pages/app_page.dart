import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../core/values/constants/app_assets.dart';
import 'app_base_page.dart';

class AppPage extends ConsumerWidget {
  final String title;
  final Widget? appBar;
  final Widget content;
  final Gradient? gradientBackground;
  final double appBarSpace;
  final double headerSpace;
  final double titleSpace;
  final String? headerBackgroundImagePath;
  final Widget? headerBackgroundWidget;
  final double? pageHorizontalPadding;
  final bool withBackgroundLogo;
  final double backgroundLogoBottomPadding;

  const AppPage({
    super.key,
    required this.title,
    this.appBar,
    required this.content,
    this.gradientBackground,
    this.appBarSpace = AppDimensions.marginOrPadding60,
    this.headerSpace = AppDimensions.marginOrPadding280,
    this.titleSpace = AppDimensions.marginOrPadding24,
    this.headerBackgroundImagePath,
    this.headerBackgroundWidget,
    this.pageHorizontalPadding = AppDimensions.pageHorizontalPadding,
    this.withBackgroundLogo = false,
    this.backgroundLogoBottomPadding = AppDimensions.marginOrPadding60,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppBasePage(
      content: Stack(
        children: [
          // Gradient background
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: gradientBackground ?? AppColors.linearGradientBlackFromStart,
              ),
            ),
          ),

          // Header background image path
          if (headerBackgroundImagePath != null)
            PositionedDirectional(
              top: 0.0,
              end: 0.0,
              child: AppImageWidget(
                path: headerBackgroundImagePath,
                fit: BoxFit.fitHeight,
                width: AppDimensions.height300,
                height: AppDimensions.height400,
              ),
            ),

          // Header background
          if (headerBackgroundWidget != null)
            PositionedDirectional(
              start: 0.0,
              top: 0.0,
              end: 0.0,
              child: headerBackgroundWidget!,
            ),

          // Header background widget
          if (headerBackgroundWidget != null)
            Positioned.fill(
              child: headerBackgroundWidget!,
            ),

          // White board
          PositionedDirectional(
            start: 0.0,
            top: headerSpace,
            end: 0.0,
            bottom: 0.0,
            child: Container(
              decoration: BoxDecoration(
                color: context.theme.scaffoldBackgroundColor,
                borderRadius: BorderRadiusDirectional.only(
                  topStart: Radius.circular(
                    AppDimensions.radius20,
                  ),
                  topEnd: Radius.circular(
                    AppDimensions.radius20,
                  ),
                ),
              ),
            ),
          ),

          // Background logo
          if (withBackgroundLogo)
            PositionedDirectional(
              end: AppDimensions.zero,
              bottom: backgroundLogoBottomPadding,
              child: AppImageWidget(
                path: AppAssets.logo,
                color: AppColors.gray11,
                width: 100,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),

          // Content
          PositionedDirectional(
            start: pageHorizontalPadding,
            top: Platform.isIOS ? AppDimensions.marginOrPadding50 : AppDimensions.marginOrPadding30,
            end: pageHorizontalPadding,
            bottom: 0.0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // App bar
                if (appBar != null) appBar!,

                // Space
                if (appBar != null)
                  Gap(
                    appBarSpace,
                  ),

                // Title
                if (title.isNotEmpty)
                  AppTextWidget(
                    title,
                    textColor: context.theme.colorScheme.onPrimary,
                    fontSize: AppDimensions.fontSize18,
                    fontWeight: FontWeight.w800,
                  ).addMargin(
                    bottom: titleSpace,
                  ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.zero,
                    physics: BouncingScrollPhysics(),
                    child: content,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      withHorizontalPadding: false,
      overlapSystemBars: true,
      systemNavigationBarColor: AppColors.black00,
    );
  }
}
