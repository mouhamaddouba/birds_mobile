import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/password_update/providers/password_update_controller_provider.dart';

TextEditingController usePasswordUpdateNewPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PasswordUpdateNewPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PasswordUpdateNewPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PasswordUpdateNewPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _PasswordUpdateNewPasswordHookState();
}

class _PasswordUpdateNewPasswordHookState extends HookState<TextEditingController, _PasswordUpdateNewPasswordHook> {
  late final TextEditingController _passwordUpdateNewPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _passwordUpdateNewPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _passwordUpdateNewPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _passwordUpdateNewPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_PasswordUpdateNewPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _passwordUpdateNewPasswordTextEditingController.removeListener(
      listener,
    );
    _passwordUpdateNewPasswordTextEditingController.dispose();

    'passwordUpdateNewPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      passwordUpdateControllerProvider.notifier,
    );
    controller.updateNewPassword(
      value: _passwordUpdateNewPasswordTextEditingController.text,
    );
  }
}
