import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/account_update/providers/account_update_controller_provider.dart';

TextEditingController useAccountUpdateName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AccountUpdateNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AccountUpdateNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AccountUpdateNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _AccountUpdateNameHookState();
}

class _AccountUpdateNameHookState extends HookState<TextEditingController, _AccountUpdateNameHook> {
  late final TextEditingController _accountUpdateNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _accountUpdateNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _accountUpdateNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _accountUpdateNameTextEditingController;
  }

  @override
  void didUpdateHook(_AccountUpdateNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _accountUpdateNameTextEditingController.removeListener(
      listener,
    );
    _accountUpdateNameTextEditingController.dispose();

    'accountUpdateNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      accountUpdateControllerProvider,
    );

    if (_accountUpdateNameTextEditingController.text == state.userData?.name) {
      return;
    }

    final controller = hook.ref.read(
      accountUpdateControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        userData: state.userData?.copyWith(
          name: _accountUpdateNameTextEditingController.text,
        ),
      ),
    );
  }
}
