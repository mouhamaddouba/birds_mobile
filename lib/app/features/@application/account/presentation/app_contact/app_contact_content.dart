import 'package:bird_matching_app/app/features/@application/account/presentation/app_contact/providers/app_contact_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_launcher_utils.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/features/@application/settings/providers/settings_service_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../global_widgets/app_default_dialog_widget.dart' show DialogTypeEnum;
import '../../../../../routing/app_router_utils.dart';
import 'hooks/app_contact_message_hook.dart';

class AppContactContent extends HookConsumerWidget {
  const AppContactContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final message = ref.watch(
      appContactControllerProvider.select(
        (value) => value.message,
      ),
    );

    final messageTextEditingController = useAppContactMessage(
      ref: ref,
      initialText: message,
    );

    useEffect(
      () {
        if (message != messageTextEditingController.text) {
          messageTextEditingController.text = message;
        }
        return null;
      },
      [
        message,
      ],
    );

    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final generalSettings = settingsService.general;

    final contactUsEmail = generalSettings.contactUsEmail.isNotEmpty ? generalSettings.contactUsEmail : AppConstants.defaultContactUsEmail;
    final contactUsTechEmail =
        generalSettings.contactUsTechEmail.isNotEmpty ? generalSettings.contactUsTechEmail : AppConstants.defaultContactUsTechEmail;
    final contactUsPhoneNumber =
        generalSettings.contactUsPhoneNumber.isNotEmpty ? generalSettings.contactUsPhoneNumber : AppConstants.defaultContactUsPhoneNumber;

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
                  // Title
                  AppTextWidget(
                    context.localization.contactInfo,
                    textAlign: TextAlign.start,
                    fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
                    textColor: context.theme.textTheme.headlineSmall!.color,
                    fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Email
                  _getContactItemWidget(
                    label: context.localization.consultationService,
                    value: contactUsEmail,
                    onTap: () {
                      AppLauncherUtils.launchEmail(
                        contactUsEmail,
                      );
                    },
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // TechEmail
                  _getContactItemWidget(
                    label: context.localization.technicalService,
                    value: contactUsTechEmail,
                    onTap: () {
                      AppLauncherUtils.launchEmail(
                        contactUsTechEmail,
                      );
                    },
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // PhoneNumber
                  _getContactItemWidget(
                    label: context.localization.phoneNumber,
                    value: contactUsPhoneNumber,
                    onTap: () {
                      AppLauncherUtils.launchPhone(
                        contactUsPhoneNumber,
                      );
                    },
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding24,
                  ),

                  // Title
                  AppTextWidget(
                    context.localization.sendDirectMessage,
                    textAlign: TextAlign.start,
                    fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
                    textColor: context.theme.textTheme.headlineSmall!.color,
                    fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Contact message
                  AppTextFieldWidget(
                    textController: messageTextEditingController,
                    fontSize: AppDimensions.fontSize16,
                    hintText: context.localization.typeHere,
                    maxLines: 10,
                    minLines: 6,
                    textInputAction: TextInputAction.unspecified,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Submit
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: AppButtonWidget(
                      text: context.localization.send,
                      width: AppDimensions.width80,
                      height: AppDimensions.height40,
                      color: AppColors.black05,
                      onPressed: () {
                        final controller = ref.read(
                          appContactControllerProvider.notifier,
                        );
                        controller.send(
                          onSuccess: (
                            String message,
                          ) async {
                            await context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: DialogTypeEnum.success,
                              onOk: () {
                                AppRouterUtils.router.pop();
                              },
                            );
                          },
                          onFailure: (
                            String message,
                            DialogTypeEnum dialogTypeEnum,
                          ) async {
                            await context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: dialogTypeEnum,
                              onOk: () {
                                AppRouterUtils.router.pop();
                              },
                            );
                          },
                        );
                      },
                      isGradient: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getContactItemWidget({
    required String label,
    required String value,
    required void Function() onTap,
  }) {
    return AppRippleWidget(
      onTap: onTap,
      child: Ink(
        width: double.infinity,
        padding: EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding08,
          top: AppDimensions.marginOrPadding08,
          end: AppDimensions.marginOrPadding08,
          bottom: AppDimensions.marginOrPadding08,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
          border: Border.all(
            color: AppColors.gray10,
            width: AppDimensions.thickness01,
          ),
        ),
        child: AppLabelValueWidget(
          label: label,
          labelFontSize: AppDimensions.fontSize14,
          labelFontWeight: FontWeight.w500,
          value: value,
          valueFontSize: AppDimensions.fontSize14,
          valueFontWeight: FontWeight.w500,
          isVertical: true,
        ),
      ),
    );
  }
}
