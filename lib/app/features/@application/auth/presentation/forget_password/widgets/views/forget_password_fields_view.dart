import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/forget_password_email_hook.dart';
import '../../providers/forget_password_controller_provider.dart';

class ForgetPasswordFieldsView extends HookConsumerWidget {
  const ForgetPasswordFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberOrEmail = ref.watch(
      forgetPasswordControllerProvider.select(
        (value) => value.phoneNumberOrEmail,
      ),
    );

    final phoneNumberOrEmailTextEditingController = useForgetPasswordPhoneNumberOrEmail(
      initialText: phoneNumberOrEmail,
      ref: ref,
    );

    useEffect(
      () {
        if (phoneNumberOrEmailTextEditingController.text != phoneNumberOrEmail) {
          phoneNumberOrEmailTextEditingController.text = phoneNumberOrEmail;
        }

        return () {};
      },
      [
        phoneNumberOrEmail,
      ],
    );

    return AppLabelValueWidget(
      label: '',
      valueWidget: AppTextFieldWidget(
        textAlign: TextAlign.start,
        textController: phoneNumberOrEmailTextEditingController,
        text: phoneNumberOrEmail,
        prefixIconData: MdiIcons.account,
        hintText: context.localization.email,
      ),
      isRequired: true,
    );
  }
}
