import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/account_update/providers/account_update_controller_provider.dart';

import '../providers/product_upsert_controller_provider.dart';

TextEditingController useProductUpsertColor({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProductUpsertColorHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductUpsertColorHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductUpsertColorHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductUpsertColorHookState();
}

class _ProductUpsertColorHookState extends HookState<TextEditingController, _ProductUpsertColorHook> {
  late final TextEditingController _productUpsertColorTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productUpsertColorTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productUpsertColorTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productUpsertColorTextEditingController;
  }

  @override
  void didUpdateHook(_ProductUpsertColorHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productUpsertColorTextEditingController.removeListener(
      listener,
    );
    _productUpsertColorTextEditingController.dispose();

    'productUpsertColorTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      productUpsertControllerProvider,
    );

    if (_productUpsertColorTextEditingController.text == state.product.color) {
      return;
    }

    final controller = hook.ref.read(
      productUpsertControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        product: state.product.copyWith(
          color: _productUpsertColorTextEditingController.text,
        ),
      ),
    );
  }
}
