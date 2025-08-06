import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/login_password_hook.dart';
import '../../hooks/login_phone_number_or_email_hook.dart';
import '../../providers/login_controller_provider.dart';

class LoginFieldsView extends HookConsumerWidget {
  const LoginFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberOrEmail = ref.watch(
      loginControllerProvider.select(
        (value) => value.phoneNumberOrEmail,
      ),
    );

    final password = ref.watch(
      loginControllerProvider.select(
        (value) => value.password,
      ),
    );

    final phoneNumberOrEmailTextEditingController = useLoginPhoneNumberOrEmail(
      initialText: phoneNumberOrEmail,
      ref: ref,
    );

    final passwordTextEditingController = useLoginPassword(
      initialText: password,
      ref: ref,
    );

    useEffect(
      () {
        if (phoneNumberOrEmailTextEditingController.text != phoneNumberOrEmail) {
          phoneNumberOrEmailTextEditingController.text = phoneNumberOrEmail;
        }

        if (passwordTextEditingController.text != password) {
          passwordTextEditingController.text = password;
        }

        return () {};
      },
      [
        phoneNumberOrEmail,
        password,
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Phone number or email
        AppLabelValueWidget(
          label: '',
          valueWidget: AppTextFieldWidget(
            textAlign: TextAlign.start,
            textController: phoneNumberOrEmailTextEditingController,
            text: phoneNumberOrEmail,
            prefixIconData: MdiIcons.account,
            hintText:  context.localization.email,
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
                loginControllerProvider.select(
                  (value) => value.isPasswordShown,
                ),
              );

              return AppTextFieldWidget(
                textAlign: TextAlign.start,
                enableSuggestions: false,
                autocorrect: false,
                textController: passwordTextEditingController,
                text: password,
                hintText:  context.localization.password,
                obscureText: !isPasswordShown,
                maxLines: 1,
                prefixIconData: Icons.lock,
                suffixIconData: isPasswordShown ? Icons.visibility : Icons.visibility_off,
                onSuffixIconTap: () {
                  widgetRef
                      .read(
                        loginControllerProvider.notifier,
                      )
                      .isEnabledPasswordVisibility();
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
