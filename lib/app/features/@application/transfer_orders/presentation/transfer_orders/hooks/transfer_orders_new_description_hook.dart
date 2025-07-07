import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/transfer_orders_controller_provider.dart';

TextEditingController useTransferOrdersNewDescription({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _TransferOrdersNewDescriptionHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _TransferOrdersNewDescriptionHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _TransferOrdersNewDescriptionHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _TransferOrdersNewDescriptionHookState();
}

class _TransferOrdersNewDescriptionHookState extends HookState<TextEditingController, _TransferOrdersNewDescriptionHook> {
  late final TextEditingController _transferOrdersNewDescriptionTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _transferOrdersNewDescriptionTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _transferOrdersNewDescriptionTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _transferOrdersNewDescriptionTextEditingController;
  }

  @override
  void didUpdateHook(_TransferOrdersNewDescriptionHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _transferOrdersNewDescriptionTextEditingController.removeListener(
      listener,
    );
    _transferOrdersNewDescriptionTextEditingController.dispose();

    'transferOrdersNewDescriptionTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      transferOrdersControllerProvider,
    );

    if (_transferOrdersNewDescriptionTextEditingController.text == state.newTransferOrder.description) {
      return;
    }

    final controller = hook.ref.read(
      transferOrdersControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        newTransferOrder: state.newTransferOrder.copyWith(
          description: _transferOrdersNewDescriptionTextEditingController.text,
        ),
      ),
    );
  }
}
