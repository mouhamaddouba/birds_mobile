import 'package:bird_matching_app/app/features/@application/account/presentation/app_contact/providers/app_contact_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

TextEditingController useAppContactMessage({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AppContactMessageHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AppContactMessageHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AppContactMessageHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _AppContactMessageHookState();
}

class _AppContactMessageHookState extends HookState<TextEditingController, _AppContactMessageHook> {
  late final TextEditingController _appContactMessageTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _appContactMessageTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _appContactMessageTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _appContactMessageTextEditingController;
  }

  @override
  void didUpdateHook(_AppContactMessageHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _appContactMessageTextEditingController.removeListener(
      listener,
    );
    _appContactMessageTextEditingController.dispose();

    'appContactMessageTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          appContactControllerProvider.notifier,
        )
        .updateMessage(
          value: _appContactMessageTextEditingController.text,
        );
  }
}
