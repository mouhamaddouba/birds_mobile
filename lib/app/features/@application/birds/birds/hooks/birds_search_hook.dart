import 'package:bird_matching_app/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

TextEditingController useBirdsSearch({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _BirdsSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _BirdsSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _BirdsSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _BirdsSearchHookState();
}

class _BirdsSearchHookState extends HookState<TextEditingController, _BirdsSearchHook> {
  late final TextEditingController _birdsSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _birdsSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _birdsSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _birdsSearchTextEditingController;
  }

  @override
  void didUpdateHook(_BirdsSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _birdsSearchTextEditingController.removeListener(
      listener,
    );
    _birdsSearchTextEditingController.dispose();

    'productsSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final state = hook.ref.read(
      birdsControllerProvider,
    );

    if (_birdsSearchTextEditingController.text == state.search) {
      return;
    }

    final controller = hook.ref.read(
      birdsControllerProvider.notifier,
    );
    controller.updateState(
      newState: state.copyWith(
        search: _birdsSearchTextEditingController.text,
      ),
    );
  }
}
