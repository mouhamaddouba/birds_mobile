import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import 'providers/notification_details_controller_provider.dart';
import 'widgets/views/notification_details_image_view.dart';

class NotificationDetailsContent extends ConsumerWidget {
  const NotificationDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      notificationDetailsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    final notification = ref.watch(
      notificationDetailsControllerProvider.select(
        (value) => value.notification,
      ),
    );

    return ListView(
      children: [
        // Title
        AppTextWidget(
          notification.title,
          fontSize: AppDimensions.fontSize16,
          textColor: context.theme.textTheme.titleLarge!.color,
          fontWeight: FontWeight.w600,
          textDirection: notification.title.textDirection,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding02,
        ),

        // Created at
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final isRtl = true;

            return AppTextWidget(
              notification.createdAt.toString().toDate(),
              fontSize: AppDimensions.fontSize14,
              textColor: context.theme.textTheme.titleMedium!.color,
              fontWeight: FontWeight.w300,
              textDirection: TextDirection.ltr,
              textAlign: isRtl ? TextAlign.end : TextAlign.start,
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding04,
        ),

        // Content
        AppTextWidget(
          notification.description,
          fontSize: AppDimensions.fontSize16,
          textColor: context.theme.textTheme.titleMedium!.color,
          fontWeight: FontWeight.w500,
          textDirection: notification.description.textDirection,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Image
        if (notification.image != null)
          NotificationDetailsImageView(
            imageUrl: notification.image!.toUrl,
          ),
      ],
    );
  }
}
