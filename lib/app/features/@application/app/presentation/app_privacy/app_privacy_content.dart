import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/features/@application/settings/providers/settings_service_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_html_widget.dart';

class AppPrivacyContent extends ConsumerWidget {
  const AppPrivacyContent({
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

    final privacyPolicy = generalSettings.privacyPolicy.isNotEmpty ? generalSettings.privacyPolicy : AppConstants.defaultPrivacy;

    return Column(
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Content
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppDimensions.radius14,
            ),
          ),
          elevation: AppDimensions.elevation04,
          child: Ink(
            width: double.infinity,
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              top: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
              bottom: AppDimensions.marginOrPadding16,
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
                  html: privacyPolicy,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
