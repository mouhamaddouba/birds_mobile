import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';

class NotificationDetailsImageView extends ConsumerWidget {
  final String imageUrl;

  const NotificationDetailsImageView({
    required this.imageUrl,
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppImageWidget(
      width: context.width,
      isRounded: true,
      radius: AppDimensions.radius08,
      disablePreview: false,
      path: imageUrl.toUrl,
    );
  }
}
