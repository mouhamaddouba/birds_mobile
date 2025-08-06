import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/auth/presentation/register/hooks/register_confirm_password_hook.dart';
import 'package:bird_matching_app/app/features/@application/auth/presentation/register/hooks/register_name_hook.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/register_password_hook.dart';
import '../../hooks/register_phone_number_or_email_hook.dart';
import '../../providers/register_controller_provider.dart';

class RegisterFieldsView extends HookConsumerWidget {
  const RegisterFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final name = ref.watch(
      registerControllerProvider.select(
        (value) => value.name,
      ),
    );

    final phoneNumberOrEmail = ref.watch(
      registerControllerProvider.select(
        (value) => value.phoneNumberOrEmail,
      ),
    );

    final password = ref.watch(
      registerControllerProvider.select(
        (value) => value.password,
      ),
    );

    final confirmPassword = ref.watch(
      registerControllerProvider.select(
        (value) => value.confirmPassword,
      ),
    );

    final nameTextEditingController = useRegisterName(
      initialText: name,
      ref: ref,
    );

    final phoneNumberOrEmailTextEditingController = useRegisterPhoneNumberOrEmail(
      initialText: phoneNumberOrEmail,
      ref: ref,
    );

    final passwordTextEditingController = useRegisterPassword(
      initialText: password,
      ref: ref,
    );

    final passwordConfirmTextEditingController = useRegisterConfirmPassword(
      initialText: confirmPassword,
      ref: ref,
    );

    useEffect(
      () {
        if (nameTextEditingController.text != name) {
          nameTextEditingController.text = name;
        }

        if (phoneNumberOrEmailTextEditingController.text != phoneNumberOrEmail) {
          phoneNumberOrEmailTextEditingController.text = phoneNumberOrEmail;
        }

        if (passwordTextEditingController.text != password) {
          passwordTextEditingController.text = password;
        }

        if (passwordConfirmTextEditingController.text != confirmPassword) {
          passwordConfirmTextEditingController.text = confirmPassword;
        }

        return () {};
      },
      [
        name,
        phoneNumberOrEmail,
        password,
        confirmPassword,
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name
        AppLabelValueWidget(
          label: '',
          valueWidget: AppTextFieldWidget(
            textAlign: TextAlign.start,
            textController: nameTextEditingController,
            text: name,
            prefixIconData: MdiIcons.faceMan,
            hintText:  context.localization.name,
          ),
          isRequired: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Phone number or email
        AppLabelValueWidget(
          label: '',
          valueWidget: AppTextFieldWidget(
            textAlign: TextAlign.start,
            textController: phoneNumberOrEmailTextEditingController,
            text: phoneNumberOrEmail,
            prefixIconData: MdiIcons.account,
            hintText:   context.localization.email,
          ),
          isRequired: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password
        AppLabelValueWidget(
          label: '',
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef widgetRef,
              Widget? widget,
            ) {
              final isPasswordShown = widgetRef.watch(
                registerControllerProvider.select(
                  (value) => value.isPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                textAlign: TextAlign.start,
                enableSuggestions: false,
                autocorrect: false,
                textController: passwordTextEditingController,
                text: password,
                hintText:   context.localization.password,
                obscureText: !isPasswordShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  widgetRef
                      .read(
                        registerControllerProvider.notifier,
                      )
                      .isEnabledPasswordVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Confirm Password
        AppLabelValueWidget(
          label: '',
          valueWidget: Consumer(
            builder: (
              BuildContext context,
              WidgetRef widgetRef,
              Widget? widget,
            ) {
              final isConfirmPasswordShown = widgetRef.watch(
                registerControllerProvider.select(
                  (value) => value.isConfirmPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                textAlign: TextAlign.start,
                enableSuggestions: false,
                autocorrect: false,
                textController: passwordConfirmTextEditingController,
                text: confirmPassword,
                hintText:   context.localization.confirmPassword,
                obscureText: !isConfirmPasswordShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isConfirmPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  widgetRef
                      .read(
                        registerControllerProvider.notifier,
                      )
                      .isEnabledPasswordConfirmVisibility();
                },
                textInputAction: TextInputAction.done,
              );
            },
          ),
          isRequired: true,
        ),
      ],
    );
  }
}
