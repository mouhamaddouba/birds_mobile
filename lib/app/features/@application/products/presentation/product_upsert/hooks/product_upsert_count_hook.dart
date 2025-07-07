import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/product_upsert_controller_provider.dart';

TextEditingController useProductUpsertCount({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProductUpsertCountHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductUpsertCountHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductUpsertCountHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductUpsertCountHookState();
}

class _ProductUpsertCountHookState extends HookState<TextEditingController, _ProductUpsertCountHook> {
  late final TextEditingController _productUpsertCountTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productUpsertCountTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productUpsertCountTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productUpsertCountTextEditingController;
  }

  @override
  void didUpdateHook(_ProductUpsertCountHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productUpsertCountTextEditingController.removeListener(
      listener,
    );
    _productUpsertCountTextEditingController.dispose();

    'productUpsertCountTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      productUpsertControllerProvider,
    );

    if (_productUpsertCountTextEditingController.text == state.product.count) {
      return;
    }

    final controller = hook.ref.read(
      productUpsertControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        product: state.product.copyWith(
          count: _productUpsertCountTextEditingController.text,
        ),
      ),
    );
  }
}
