import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../core/values/constants/app_assets.dart';
import '../../../../../../global_widgets/app_icon_widget.dart';
import '../providers/notification_index_provider.dart';
import '../providers/notifications_controller_provider.dart';

class NotificationWidget extends ConsumerWidget {
  const NotificationWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      notificationIndexProvider,
    );

    final viewModel = viewModels[index];

    return AppRippleWidget(
      // onTap: () {
      //   context.toNotificationDetails(
      //     id: viewModel.data.id,
      //   );
      // },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          AppBorderedContainerWidget(
            padding: const EdgeInsetsDirectional.all(
              AppDimensions.marginOrPadding14,
            ),
            child: AppIconWidget(
              iconPath: AppAssets.notification,
              color: context.theme.colorScheme.primary,
              withBackground: true,
              backgroundColor: context.theme.scaffoldBackgroundColor,
              backgroundRadius: AppDimensions.radius08,
              backgroundSize: AppDimensions.iconSize24,
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: AppTextWidget(
                    viewModel.data.createdAt.toString().toDate(),
                    fontSize: AppDimensions.fontSize14,
                    fontWeight: FontWeight.w400,
                    textColor: AppColors.black05,
                  ),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding06,
                ),

                // Title
                AppTextWidget(
                  viewModel.data.title,
                  fontSize: AppDimensions.fontSize16,
                  fontWeight: FontWeight.w600,
                  textColor: AppColors.black05,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding06,
                ),

                // Description
                AppTextWidget(
                  viewModel.data.description,
                  fontSize: AppDimensions.fontSize14,
                  fontWeight: FontWeight.w400,
                  textColor: AppColors.black05,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
