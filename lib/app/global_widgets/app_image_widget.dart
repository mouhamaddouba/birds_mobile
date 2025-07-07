import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';

import '../core/values/app_dimensions.dart';
import 'app_progress_widget.dart';

class AppImageWidget extends ConsumerWidget {
  final String? path;
  final String? pathWithoutCompressing;
  final dynamic tag;
  final String? secondPath;
  final Color? color;
  final Color? backgroundColor;
  final bool? keepOriginalColor;
  final bool deleteCashAfter1Day;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double scale;
  final bool fileWithPlaceholder;
  final bool isCircle;
  final bool isRounded;
  final double radius;
  final bool isPadding;
  final bool isCenter;
  final Border? border;
  final EdgeInsetsDirectional? borderPadding;
  final bool disablePreview;
  final Function? onPressed;
  final Widget Function(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  )? errorBuilder;
  final bool withOverlay;

  const AppImageWidget({
    super.key,
    this.path,
    this.pathWithoutCompressing,
    this.tag,
    this.secondPath,
    this.fit = BoxFit.contain,
    this.keepOriginalColor,
    this.color,
    this.backgroundColor,
    this.width,
    this.height,
    this.scale = 1.0,
    this.fileWithPlaceholder = false,
    this.border,
    this.borderPadding,
    this.onPressed,
    this.isCircle = false,
    this.isRounded = false,
    this.radius = AppDimensions.radius08,
    this.disablePreview = true,
    this.isPadding = true,
    this.isCenter = true,
    this.errorBuilder,
    this.deleteCashAfter1Day = false,
    this.withOverlay = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final heroTag = tag ?? UniqueKey();

    Widget? child;

    if (path?.contains("http") == true) {
      child = CachedNetworkImage(
        cacheManager: CacheManager(
          Config(
            'cacheImages',
            stalePeriod: Duration(
              days: deleteCashAfter1Day ? 1 : 90,
            ),
          ),
        ),
        imageUrl: path!,
        fit: fit,
        height: height,
        width: width,
        color: color,
        placeholder: (
          BuildContext context,
          String url,
        ) {
          return LayoutBuilder(
            builder: (
              BuildContext context,
              constraints,
            ) {
              return Padding(
                padding: isPadding
                    ? EdgeInsets.only(
                        bottom: isCenter ? 0 : 70,
                      )
                    : EdgeInsets.zero,
                child: const Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.all(
                      AppDimensions.marginOrPadding08,
                    ),
                    child: AppProgressWidget(),
                  ),
                ),
              );
            },
          );
        },
        errorWidget: (
          BuildContext context,
          String url,
          Object error,
        ) {
          return AppIconWidget(
            iconData: Icons.error_outline_rounded,
            color: AppColors.red01,
          );
        },
      );
    } else if (path?.split(".").last == "svg") {
      child = SvgPicture.asset(
        path!,
        // colorFilter: color != null
        //     ? ColorFilter.mode(
        //         color!,
        //         BlendMode.clear,
        //       )
        //     : null,
        theme: SvgTheme(
          currentColor: color != null ? color! : Colors.black,
        ),
        color: color,
        width: width,
        height: height,
        fit: BoxFit.scaleDown,
      );
    } else if (path?.startsWith("asset") == true) {
      child = Image.asset(
        path!,
        color: color,
        width: width,
        height: height,
        fit: fit,
        scale: scale,
      );
    } else {
      child = Image.file(
        File(
          path!,
        ),
        color: color,
        width: width,
        height: height,
        fit: fit,
        scale: scale,
        errorBuilder: errorBuilder,
      );
    }

    final borderRadius = isCircle
        ? null
        : isRounded
            ? BorderRadius.all(
                Radius.circular(
                  radius,
                ),
              )
            : null;

    return GestureDetector(
      onTap: (disablePreview && onPressed == null)
          ? null
          : () {
              if (onPressed != null) {
                onPressed!();
                return;
              }
              if (pathWithoutCompressing?.isEmpty == true || path?.isEmpty == true) {
                return;
              }
              //   context.pushNamed(
              //     AppRouterEnum.imagePreview.name,
              //     extra: {
              //       AppRouterKeys.path: pathWithoutCompressing ?? path!,
              //       AppRouterKeys.heroTag: heroTag,
              //       AppRouterKeys.color: color,
              //     },
              //   );
            },
      child: Container(
        width: width,
        height: height,
        padding: borderPadding,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: borderRadius,
          border: border,
        ),
        foregroundDecoration: BoxDecoration(
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: borderRadius,
          border: border,
        ),
        clipBehavior: Clip.antiAlias,
        child: Hero(
          tag: heroTag,
          child: SizedBox(
            width: width ?? context.width,
            height: height ?? context.height,
            child: Stack(
              children: [
                // Image
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      radius,
                    ),
                    child: Container(
                      child: child,
                    ),
                  ),
                ),

                // Overlay
                if (withOverlay)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding10,
                          vertical: AppDimensions.marginOrPadding10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black38,
                          borderRadius: borderRadius,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
