import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/account_update/providers/account_update_controller_provider.dart';

import '../providers/product_upsert_controller_provider.dart';

TextEditingController useProductUpsertName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProductUpsertNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductUpsertNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductUpsertNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductUpsertNameHookState();
}

class _ProductUpsertNameHookState extends HookState<TextEditingController, _ProductUpsertNameHook> {
  late final TextEditingController _productUpsertNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productUpsertNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productUpsertNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productUpsertNameTextEditingController;
  }

  @override
  void didUpdateHook(_ProductUpsertNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productUpsertNameTextEditingController.removeListener(
      listener,
    );
    _productUpsertNameTextEditingController.dispose();

    'productUpsertNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      productUpsertControllerProvider,
    );

    if (_productUpsertNameTextEditingController.text == state.product.name) {
      return;
    }

    final controller = hook.ref.read(
      productUpsertControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        product: state.product.copyWith(
          name: _productUpsertNameTextEditingController.text,
        ),
      ),
    );
  }
}
