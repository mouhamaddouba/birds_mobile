import 'package:bird_matching_app/app/features/@application/login/presentation/forget_password/providers/forget_password_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

TextEditingController useForgetPasswordPhoneNumberOrEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgetPasswordPhoneNumberOrEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgetPasswordPhoneNumberOrEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgetPasswordPhoneNumberOrEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgetPasswordPhoneNumberOrEmailHookState();
}

class _ForgetPasswordPhoneNumberOrEmailHookState extends HookState<TextEditingController, _ForgetPasswordPhoneNumberOrEmailHook> {
  late final TextEditingController _forgetPasswordPhoneNumberOrEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgetPasswordPhoneNumberOrEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgetPasswordPhoneNumberOrEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgetPasswordPhoneNumberOrEmailTextEditingController;
  }

  @override
  void didUpdateHook(_ForgetPasswordPhoneNumberOrEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgetPasswordPhoneNumberOrEmailTextEditingController.removeListener(
      listener,
    );
    _forgetPasswordPhoneNumberOrEmailTextEditingController.dispose();

    'forgetPasswordPhoneNumberOrEmailTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgetPasswordControllerProvider.notifier,
        )
        .updateEmailForForgetPassword(
          phoneNumberOrEmail: _forgetPasswordPhoneNumberOrEmailTextEditingController.text,
        );
  }
}
