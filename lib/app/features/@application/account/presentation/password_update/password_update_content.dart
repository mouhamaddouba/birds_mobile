import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../../../../global_widgets/app_default_dialog_widget.dart';
import 'hooks/password_update_confirm_new_password.dart';
import 'hooks/password_update_new_password.dart';
import 'hooks/password_update_password.dart';
import 'providers/password_update_controller_provider.dart';

class PasswordUpdateContent extends ConsumerWidget {
  const PasswordUpdateContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Password
                HookBuilder(
                  builder: (
                    BuildContext context,
                  ) {
                    final passwordTextEditingController = usePasswordUpdatePassword(
                      ref: ref,
                      initialText: '',
                    );

                    final newPasswordTextEditingController = usePasswordUpdateNewPassword(
                      ref: ref,
                      initialText: '',
                    );

                    final confirmNewPasswordTextEditingController = usePasswordUpdateConfirmNewPassword(
                      ref: ref,
                      initialText: '',
                    );

                    return Column(
                      children: [
                        AppLabelValueWidget(
                          label: context.localization.password,
                          valueWidget: AppTextFieldWidget(
                            textController: passwordTextEditingController,
                            textAlign: TextAlign.start,
                            hintText: context.localization.password,
                          ),
                          isRequired: true,
                        ),

                        // Space
                        const Gap(
                          AppDimensions.marginOrPadding16,
                        ),

                        // New password
                        AppLabelValueWidget(
                          label: context.localization.newPassword,
                          valueWidget: AppTextFieldWidget(
                            textController: newPasswordTextEditingController,
                            textAlign: TextAlign.start,
                            hintText: context.localization.newPassword,
                          ),
                          isRequired: true,
                        ),

                        // Space
                        const Gap(
                          AppDimensions.marginOrPadding16,
                        ),

                        // New password confirmation
                        AppLabelValueWidget(
                          label:  context.localization.confirmPassword,
                          valueWidget: AppTextFieldWidget(
                            textController: confirmNewPasswordTextEditingController,
                            textAlign: TextAlign.start,
                            hintText:   context.localization.confirmPassword,
                          ),
                          isRequired: true,
                        ),
                      ],
                    );
                  },
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                // Submit
                AppButtonWidget(
                  text:   context.localization.save,
                  width: AppDimensions.width80,
                  height: AppDimensions.height40,
                  color: AppColors.black05,
                  onPressed: () {
                    final controller = ref.read(
                      passwordUpdateControllerProvider.notifier,
                    );
                    controller.update(
                      onSuccess: (
                        String message,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: DialogTypeEnum.success,
                        );
                      },
                      onFailure: (
                        String message,
                        DialogTypeEnum dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                        );
                      },
                    );
                  },
                  isGradient: false,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
