import 'package:bird_matching_app/app/features/@application/login/presentation/register/providers/register_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

TextEditingController useRegisterConfirmPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterConfirmPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterConfirmPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterConfirmPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterConfirmPasswordHookState();
}

class _RegisterConfirmPasswordHookState extends HookState<TextEditingController, _RegisterConfirmPasswordHook> {
  late final TextEditingController _registerConfirmPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerConfirmPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerConfirmPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerConfirmPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterConfirmPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerConfirmPasswordTextEditingController.removeListener(
      listener,
    );
    _registerConfirmPasswordTextEditingController.dispose();

    'registerConfirmPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          registerControllerProvider.notifier,
        )
        .updateConfirmPassword(
          confirmPassword: _registerConfirmPasswordTextEditingController.text,
        );
  }
}
