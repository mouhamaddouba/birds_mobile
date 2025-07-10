import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

class AppNotificationsWidget extends StatelessWidget {
  const AppNotificationsWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SizedBox(
      height: AppDimensions.height40,
      width: AppDimensions.width40,
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
        color: context.theme.scaffoldBackgroundColor,
        elevation: AppDimensions.appElevation,
        child: AppIconWidget(
          iconPath: AppAssets.notification,
          color: context.theme.colorScheme.primary,
          withBackground: true,
          backgroundColor: context.theme.scaffoldBackgroundColor,
          backgroundRadius: AppDimensions.radius08,
          backgroundSize: AppDimensions.iconSize24,
          onTap: () {
            // context.pushNamed(
            //   AppRouterEnum.notifications.name,
            // );
          },
        ),
      ),
    );
  }
}
