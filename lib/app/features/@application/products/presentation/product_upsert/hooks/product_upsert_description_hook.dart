import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/product_upsert_controller_provider.dart';

TextEditingController useProductUpsertDescription({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProductUpsertDescriptionHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductUpsertDescriptionHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductUpsertDescriptionHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductUpsertDescriptionHookState();
}

class _ProductUpsertDescriptionHookState extends HookState<TextEditingController, _ProductUpsertDescriptionHook> {
  late final TextEditingController _productUpsertDescriptionTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productUpsertDescriptionTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productUpsertDescriptionTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productUpsertDescriptionTextEditingController;
  }

  @override
  void didUpdateHook(_ProductUpsertDescriptionHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productUpsertDescriptionTextEditingController.removeListener(
      listener,
    );
    _productUpsertDescriptionTextEditingController.dispose();

    'productUpsertDescriptionTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      productUpsertControllerProvider,
    );

    if (_productUpsertDescriptionTextEditingController.text == state.product.description) {
      return;
    }

    final controller = hook.ref.read(
      productUpsertControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        product: state.product.copyWith(
          description: _productUpsertDescriptionTextEditingController.text,
        ),
      ),
    );
  }
}
