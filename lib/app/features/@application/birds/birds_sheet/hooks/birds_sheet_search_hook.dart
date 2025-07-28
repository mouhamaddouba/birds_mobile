import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/birds_sheet_controller_provider.dart';

TextEditingController useBirdsSheetSearch({
  required WidgetRef ref,
  required String initialText,
}) {
  return use(
    _BirdsSheetSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _BirdsSheetSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _BirdsSheetSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _BirdsSheetSearchHookState();
}

class _BirdsSheetSearchHookState extends HookState<TextEditingController, _BirdsSheetSearchHook> {
  late final TextEditingController _birdsSheetSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _birdsSheetSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _birdsSheetSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _birdsSheetSearchTextEditingController;
  }

  @override
  void didUpdateHook(_BirdsSheetSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _birdsSheetSearchTextEditingController.removeListener(
      listener,
    );
    _birdsSheetSearchTextEditingController.dispose();

    'birdsSheetSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          birdsSheetControllerProvider.notifier,
        )
        .updateSearchText(
          searchText: _birdsSheetSearchTextEditingController.text,
        );
  }
}
