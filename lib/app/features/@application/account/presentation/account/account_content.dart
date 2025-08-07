import 'package:bird_matching_app/app/features/@application/account/presentation/account/widgets/views/account_languages_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/account/routing/account_routing.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_divider_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_utils.dart';

import '../../../auth/providers/auth_service_provider.dart';

class AccountContent extends ConsumerWidget {
  const AccountContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Space
          Gap(
            AppDimensions.height16,
          ),

          // Content
          Container(
            decoration: BoxDecoration(
              color: AppColors.white01,
              borderRadius: BorderRadius.circular(
                AppDimensions.radius10,
              ),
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
                  // Update account
                  _getAccountItemWidget(
                    iconPath: AppAssets.account,
                    title: context.localization.editAccount,
                    onTap: () {
                      context.accountToAccountUpdate();
                    },
                  ),

                  // Divider
                  AppDividerWidget(),

                  // Update password
                  _getAccountItemWidget(
                    iconPath: null,
                    iconData: Icons.password_rounded,
                    title: context.localization.editPassword,
                    onTap: () {
                      context.accountToPasswordUpdate();
                    },
                  ),

                  // Divider
                  AppDividerWidget(),

                  // About
                  _getAccountItemWidget(
                    iconPath: AppAssets.mobile,
                    title: context.localization.appAbout,
                    onTap: () {
                      context.accountToAppAbout();
                    },
                  ),

                  // Divider
                  AppDividerWidget(),

                  // Privacy
                  _getAccountItemWidget(
                    iconPath: AppAssets.clipboard,
                    title: context.localization.appPrivacy,
                    onTap: () {
                      context.accountToAppPrivacy();
                    },
                  ),

                  // Divider
                  AppDividerWidget(),

                  // Contact
                  _getAccountItemWidget(
                    iconPath: AppAssets.call,
                    title: context.localization.contactUs,
                    onTap: () {
                      context.accountToAppContact();
                    },
                  ),

                  // Divider
                  AppDividerWidget(),

                  AppSettingsLanguagesView(),

                  AppDividerWidget(),

                  // Logout
                  _getAccountItemWidget(
                    iconPath: AppAssets.logout,
                    title: context.localization.logout,
                    color: AppColors.red01,
                    onTap: () {
                      context.showAlertDialog(
                        message: context.localization.logoutConfirmation,
                        dialogTypeEnum: DialogTypeEnum.error,
                        onOk: () {
                          final authServices = ref.read(
                            authServiceProvider,
                          );
                          authServices.logout(
                            onSuccess: () {},
                            onFailure: (
                              String message,
                            ) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: DialogTypeEnum.error,
                                onOk: () {
                                  AppRouterUtils.router.pop();
                                },
                              );
                            },
                          );
                        },
                        onCancel: () {
                          context.pop();
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getAccountItemWidget({
    required String? iconPath,
    IconData? iconData,
    required String title,
    Color color = AppColors.black06,
    required void Function() onTap,
  }) {
    return Ink(
      width: double.infinity,
      child: AppTextWidget(
        title,
        textColor: color,
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.w500,
        withBackground: true,
        backgroundColor: AppColors.white01,
        isCenterVertical: true,
        backgroundVerticalPadding: AppDimensions.marginOrPadding10,
        onWidgetTap: onTap,
        prefixSpace: AppDimensions.marginOrPadding20,
        prefix: AppIconWidget(
          iconPath: iconPath,
          iconData: iconData,
          color: color,
        ),
      ),
    );
  }
}
