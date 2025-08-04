import 'package:bird_matching_app/app/features/@application/auth/presentation/login/routing/login_routing.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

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
            color: Colors.black38,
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
                AppImageWidget(
                  path: AppAssets.slogan,
                  width: AppDimensions.width250,
                  height: AppDimensions.height100,
                  fit: BoxFit.contain,
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding50,
                ),

                // Info 01
                Center(
                  child: AppTextWidget(
                    'مرحبًا بك في تطبيق الطيور'.hardcoded,
                    textColor: context.theme.colorScheme.onPrimary,
                    fontSize: AppDimensions.fontSize24,
                    fontWeight: FontWeight.w700,
                    textAlign: TextAlign.center,
                  ),
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Info 02
                Center(
                  child: AppTextWidget(
                    'انطلق معنا في رحلة ممتعة وسجّل دخولك الآن لتجربة فريدة!'.hardcoded,
                    textColor: context.theme.colorScheme.onPrimary,
                    fontSize: AppDimensions.fontSize16,
                    fontWeight: FontWeight.w500,
                    textAlign: TextAlign.center,
                  ),
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding50,
                ),

                // Fields
                LoginFieldsView(),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                // Submit view
                const Center(
                  child: LoginSubmitView(),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                Center(
                  child: AppTextWidget(
                    'هل نسيت كلمة المرور'.hardcoded,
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
                      'ليس لديك حساب ؟'.hardcoded,
                      textColor: context.theme.colorScheme.onPrimary,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w500,
                    ),
                    const Gap(
                      AppDimensions.marginOrPadding16,
                    ),
                    AppTextWidget(
                      'إنشاء حساب'.hardcoded,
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
