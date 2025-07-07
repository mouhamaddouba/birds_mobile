import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';

import 'providers/splash_controller_provider.dart';

class SplashContent extends ConsumerWidget {
  const SplashContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Stack(
      children: [
        // Overlay
        Positioned.fill(
          child: Container(
            color: Colors.black38,
          ),
        ),

        // Image
        PositionedDirectional(
          start: 0.0,
          end: 0.0,
          child: Center(
            child: AppImageWidget(
              path: AppAssets.slogan,
              width: AppDimensions.width250,
              fit: BoxFit.contain,
            ),
          ),
        ),

        // Progress
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final isLoading = ref.watch(
              splashControllerProvider.select(
                (value) => value.isLoading,
              ),
            );

            if (!isLoading) {
              return const SizedBox.shrink();
            }

            return PositionedDirectional(
              start: 0.0,
              end: 0.0,
              bottom: AppDimensions.marginOrPadding26,
              child: AppProgressWidget(),
            );
          },
        ),
      ],
    );
  }
}
