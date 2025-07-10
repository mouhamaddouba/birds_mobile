import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/features/@application/settings/providers/settings_service_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_html_widget.dart';

class AppAboutContent extends ConsumerWidget {
  const AppAboutContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final generalSettings = settingsService.general;

    final about = generalSettings.about.isNotEmpty ? generalSettings.about : AppConstants.defaultAbout;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Space
          Gap(AppDimensions.height16),

          // Content
          Container(
            decoration: BoxDecoration(
              color: AppColors.white01,
              borderRadius: BorderRadius.circular(AppDimensions.radius10),
              boxShadow: [
                BoxShadow(
                  color: AppColors.gray03,
                  blurRadius: AppDimensions.radius08,
                  offset: Offset.zero,
                ),
              ],
            ),
            child: Ink(
              width: double.infinity,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding16,
                vertical: AppDimensions.marginOrPadding24,
              ),
              decoration: BoxDecoration(
                color: context.theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius16,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // About
                  AppHtmlWidget(
                    html: AppConstants.defaultAbout,
                    // html: about, // this is true
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
