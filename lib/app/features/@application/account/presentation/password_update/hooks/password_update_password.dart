import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/password_update/providers/password_update_controller_provider.dart';

TextEditingController usePasswordUpdatePassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PasswordUpdatePasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PasswordUpdatePasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PasswordUpdatePasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _PasswordUpdatePasswordHookState();
}

class _PasswordUpdatePasswordHookState extends HookState<TextEditingController, _PasswordUpdatePasswordHook> {
  late final TextEditingController _passwordUpdatePasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _passwordUpdatePasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _passwordUpdatePasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _passwordUpdatePasswordTextEditingController;
  }

  @override
  void didUpdateHook(_PasswordUpdatePasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _passwordUpdatePasswordTextEditingController.removeListener(
      listener,
    );
    _passwordUpdatePasswordTextEditingController.dispose();

    'passwordUpdatePasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      passwordUpdateControllerProvider.notifier,
    );
    controller.updatePassword(
      value: _passwordUpdatePasswordTextEditingController.text,
    );
  }
}
