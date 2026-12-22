import 'package:birds_mobile/app/features/@application/auth/presentation/login/routing/login_routing.dart';
import 'dart:ui';

import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import 'widgets/views/login_fields_view.dart';
import 'widgets/views/login_submit_view.dart';

class LoginContent extends ConsumerWidget {
  const LoginContent({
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
            color: Colors.black26,
          ),
        ),

        Positioned.fill(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.marginOrPadding16,
              ),
              children: [
                // Space
                Gap(
                  AppDimensions.marginOrPadding120,
                ),

                // Slogan
                AppEntrance(
                  tilt: false,
                  child: AppImageWidget(
                    path: AppAssets.slogan,
                    width: AppDimensions.width250,
                    height: AppDimensions.height100,
                    fit: BoxFit.contain,
                  ),
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding50,
                ),

                // Info 01
                AppEntrance(
                  index: 1,
                  tilt: false,
                  child: Center(
                    child: AppTextWidget(
                      context.localization.welcomeToBirdsApp,
                      textColor: context.theme.colorScheme.onPrimary,
                      fontSize: AppDimensions.fontSize24,
                      fontWeight: FontWeight.w800,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Info 02
                AppEntrance(
                  index: 2,
                  tilt: false,
                  child: Center(
                    child: AppTextWidget(
                      context.localization.loginJourney,
                      textColor: context.theme.colorScheme.onPrimary,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding50,
                ),

                // Frosted panel: fields + submit
                AppEntrance(
                  index: 3,
                  tilt: false,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 16,
                        sigmaY: 16,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(
                          AppDimensions.marginOrPadding16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.22),
                          ),
                        ),
                        child: Column(
                          children: [
                            LoginFieldsView(),

                            // Space
                            const Gap(
                              AppDimensions.marginOrPadding20,
                            ),

                            // Submit view
                            const Center(
                              child: LoginSubmitView(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                Center(
                  child: AppTextWidget(
                    context.localization.forgotPassword,
                    isUnderlineShown: true,
                    onTap: () {
                      context.loginToForgetPassword();
                    },
                    textColor: context.theme.colorScheme.onPrimary,
                    fontSize: AppDimensions.fontSize16,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding32,
                ),

                // Info 02
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppTextWidget(
                      context.localization.dontHaveAccount,
                      textColor: context.theme.colorScheme.onPrimary,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w500,
                    ),
                    const Gap(
                      AppDimensions.marginOrPadding16,
                    ),
                    AppTextWidget(
                      context.localization.createAccount,
                      isUnderlineShown: true,
                      onTap: () {
                        context.loginToRegister();
                      },
                      textColor: context.theme.colorScheme.onPrimary,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w900,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
