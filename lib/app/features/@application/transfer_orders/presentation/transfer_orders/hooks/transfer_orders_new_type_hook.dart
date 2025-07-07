import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/transfer_orders_controller_provider.dart';

TextEditingController useTransferOrdersNewType({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _TransferOrdersNewTypeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _TransferOrdersNewTypeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _TransferOrdersNewTypeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _TransferOrdersNewTypeHookState();
}

class _TransferOrdersNewTypeHookState extends HookState<TextEditingController, _TransferOrdersNewTypeHook> {
  late final TextEditingController _transferOrdersNewTypeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _transferOrdersNewTypeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _transferOrdersNewTypeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _transferOrdersNewTypeTextEditingController;
  }

  @override
  void didUpdateHook(_TransferOrdersNewTypeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _transferOrdersNewTypeTextEditingController.removeListener(
      listener,
    );
    _transferOrdersNewTypeTextEditingController.dispose();

    'transferOrdersNewTypeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      transferOrdersControllerProvider,
    );

    if (_transferOrdersNewTypeTextEditingController.text == state.newTransferOrder.type) {
      return;
    }

    final controller = hook.ref.read(
      transferOrdersControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        newTransferOrder: state.newTransferOrder.copyWith(
          type: _transferOrdersNewTypeTextEditingController.text,
        ),
      ),
    );
  }
}
