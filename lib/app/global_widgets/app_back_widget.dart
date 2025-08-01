import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import '../routing/app_router_provider.dart';
import 'app_icon_button_widget.dart';

class AppBackWidget extends ConsumerWidget {
  final bool isConfirmDialogShown;
  final Future<void> Function()? onOk;
  final Future<void> Function()? onCancel;
  final Function()? onClose;
  final Future<void> Function()? onTap;
  final String? textConfirm;
  final String? textCancel;
  final Color? backgroundColor;
  final Color? color;

  const AppBackWidget({
    super.key,
    this.isConfirmDialogShown = false,
    this.onOk,
    this.onCancel,
    this.onClose,
    this.onTap,
    this.textConfirm,
    this.textCancel,
    this.backgroundColor,
    this.color,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppIconButtonWidget(
      iconData: Icons.arrow_back_ios_rounded,
      iconSize: AppDimensions.iconSize16,
      backgroundColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
      color: color ?? AppColors.black00,
      onTap: () async {
        if (onTap != null) {
          onTap!();

          return;
        }

        _back(
          ref: ref,
        );
      },
    );
  }

  void _back({
    required WidgetRef ref,
  }) {
    ref
        .read(
          goRouterProvider,
        )
        .pop();
  }
}
