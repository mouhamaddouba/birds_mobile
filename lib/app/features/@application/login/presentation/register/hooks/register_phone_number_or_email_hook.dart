import 'package:bird_matching_app/app/features/@application/login/presentation/register/providers/register_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

TextEditingController useRegisterPhoneNumberOrEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterPhoneNumberOrEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterPhoneNumberOrEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterPhoneNumberOrEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterPhoneNumberOrEmailHookState();
}

class _RegisterPhoneNumberOrEmailHookState extends HookState<TextEditingController, _RegisterPhoneNumberOrEmailHook> {
  late final TextEditingController _registerPhoneNumberOrEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerPhoneNumberOrEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerPhoneNumberOrEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerPhoneNumberOrEmailTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterPhoneNumberOrEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerPhoneNumberOrEmailTextEditingController.removeListener(
      listener,
    );
    _registerPhoneNumberOrEmailTextEditingController.dispose();

    'loginPhoneNumberOrEmailTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          registerControllerProvider.notifier,
        )
        .updatePhoneNumberOrEmail(
          phoneNumberOrEmail: _registerPhoneNumberOrEmailTextEditingController.text,
        );
  }
}
