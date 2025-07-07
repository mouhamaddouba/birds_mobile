import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/features/@application/account/presentation/account_update/providers/account_update_controller_provider.dart';

import '../providers/product_upsert_controller_provider.dart';

TextEditingController useProductUpsertCode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProductUpsertCodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductUpsertCodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductUpsertCodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductUpsertCodeHookState();
}

class _ProductUpsertCodeHookState extends HookState<TextEditingController, _ProductUpsertCodeHook> {
  late final TextEditingController _productUpsertCodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productUpsertCodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productUpsertCodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productUpsertCodeTextEditingController;
  }

  @override
  void didUpdateHook(_ProductUpsertCodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productUpsertCodeTextEditingController.removeListener(
      listener,
    );
    _productUpsertCodeTextEditingController.dispose();

    'productUpsertCodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      productUpsertControllerProvider,
    );

    if (_productUpsertCodeTextEditingController.text == state.product.code) {
      return;
    }

    final controller = hook.ref.read(
      productUpsertControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        product: state.product.copyWith(
          code: _productUpsertCodeTextEditingController.text,
        ),
      ),
    );
  }
}
