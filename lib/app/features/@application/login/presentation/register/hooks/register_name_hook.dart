import 'package:bird_matching_app/app/features/@application/login/presentation/register/providers/register_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

TextEditingController useRegisterName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterNameHookState();
}

class _RegisterNameHookState extends HookState<TextEditingController, _RegisterNameHook> {
  late final TextEditingController _registerNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerNameTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerNameTextEditingController.removeListener(
      listener,
    );
    _registerNameTextEditingController.dispose();

    'registerNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          registerControllerProvider.notifier,
        )
        .updateName(
          name: _registerNameTextEditingController.text,
        );
  }
}
