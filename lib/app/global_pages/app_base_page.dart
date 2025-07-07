import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/themes/providers/app_themes_provider.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';

import '../core/themes/providers/is_dark_mode_provider.dart';
import '../core/utils/app_ui_utils.dart';

class AppBasePage extends ConsumerWidget {
  final Widget? appBar;
  final Widget? drawer;
  final Widget content;
  final bool withHorizontalPadding;
  final Color? backgroundColor;
  final String? backgroundImagePath;
  final Widget? backgroundWidget;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final bool withGestureDetector;
  final bool unFocusOnTap;
  final bool unFocusOnVerticalDragDown;

  final bool overlapSystemBars;
  final Color? systemNavigationBarColor;

  const AppBasePage({
    super.key,
    this.appBar,
    this.drawer,
    required this.content,
    this.withHorizontalPadding = true,
    this.backgroundColor,
    this.backgroundImagePath,
    this.backgroundWidget,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.withGestureDetector = true,
    this.unFocusOnTap = true,
    this.unFocusOnVerticalDragDown = true,
    this.overlapSystemBars = false,
    this.systemNavigationBarColor,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (!withGestureDetector) {
      return _getPageWidget(
        context: context,
        ref: ref,
      );
    }

    return GestureDetector(
      onTap: () {
        if (!unFocusOnTap) {
          return;
        }

        AppUiUtils.unFocusAll(
          context,
        );
      },
      onVerticalDragDown: (
        DragDownDetails details,
      ) {
        if (!unFocusOnVerticalDragDown) {
          return;
        }

        AppUiUtils.unFocusAll(
          context,
        );
      },
      child: _getPageWidget(
        context: context,
        ref: ref,
      ),
    );
  }

  Widget _getPageWidget({
    required BuildContext context,
    required WidgetRef ref,
  }) {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    final appThemes = ref.read(
      appThemesProvider,
    );

    final systemUiOverlayStyle = appThemes.systemUiOverlayStyle(
      isDarkMode: isDarkMode,
      context: context,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemUiOverlayStyle.copyWith(
        statusBarColor: overlapSystemBars ? Colors.transparent : null,
        systemNavigationBarColor: overlapSystemBars ? systemNavigationBarColor : null,
        systemNavigationBarDividerColor: systemNavigationBarColor,
      ),
      child: Scaffold(
        key: key,
        backgroundColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
        extendBodyBehindAppBar: overlapSystemBars,
        extendBody: overlapSystemBars,
        body: SafeArea(
          top: !overlapSystemBars,
          bottom: !overlapSystemBars,
          child: Stack(
            children: [
              // Background image path
              if (backgroundImagePath != null)
                Positioned.fill(
                  child: AppImageWidget(
                    path: backgroundImagePath,
                    fit: BoxFit.cover,
                  ),
                ),

              // Background widget
              if (backgroundWidget != null)
                Positioned.fill(
                  child: backgroundWidget!,
                ),

              // Content
              Column(
                children: [
                  // App bar
                  if (appBar != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.all(
                        AppDimensions.marginOrPadding16,
                      ),
                      child: appBar!,
                    ),

                  // Content
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: withHorizontalPadding ? AppDimensions.marginOrPadding16 : AppDimensions.zero,
                      ),
                      child: content,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        drawer: drawer,
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
      ),
    );
  }
}
