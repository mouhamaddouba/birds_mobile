import 'package:flutter/material.dart';

import 'app_notifications_widget.dart';
import 'app_profile_info_widget.dart';

class AppProfileAppBarWidget extends StatelessWidget {
  final bool withNotifications;

  const AppProfileAppBarWidget({
    super.key,
    this.withNotifications = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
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
    );
  }
}
