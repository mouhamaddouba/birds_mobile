import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'app_notifications_widget.dart';
import 'app_profile_info_widget.dart';

class AppProfileAppBarWidget extends StatelessWidget {
  final bool withNotifications;
  final String titleAppBar;

  const AppProfileAppBarWidget({
    super.key,
    this.withNotifications = true,
    required this.titleAppBar,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile info
            Expanded(
              child: AppProfileInfoWidget(),
            ),

            // Notifications
            if (withNotifications) AppNotificationsWidget(),
          ],
        ),

        // space gap
        Gap(
          AppDimensions.height20,
        ),

        // title
        Center(
          child: AppTextWidget(
            titleAppBar.hardcoded,
            textColor: AppColors.black01,
            fontSize: AppDimensions.fontSize20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
