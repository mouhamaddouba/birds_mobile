import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/password_update/providers/password_update_controller_provider.dart';

TextEditingController usePasswordUpdateConfirmNewPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ConfirmPasswordUpdateConfirmNewPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ConfirmPasswordUpdateConfirmNewPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ConfirmPasswordUpdateConfirmNewPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ConfirmPasswordUpdateConfirmNewPasswordHookState();
}

class _ConfirmPasswordUpdateConfirmNewPasswordHookState extends HookState<TextEditingController, _ConfirmPasswordUpdateConfirmNewPasswordHook> {
  late final TextEditingController _passwordUpdateConfirmNewPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _passwordUpdateConfirmNewPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _passwordUpdateConfirmNewPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _passwordUpdateConfirmNewPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_ConfirmPasswordUpdateConfirmNewPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _passwordUpdateConfirmNewPasswordTextEditingController.removeListener(
      listener,
    );
    _passwordUpdateConfirmNewPasswordTextEditingController.dispose();

    'passwordUpdateConfirmNewPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      passwordUpdateControllerProvider.notifier,
    );
    controller.updateConfirmNewPassword(
      value: _passwordUpdateConfirmNewPasswordTextEditingController.text,
    );
  }
}
