import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/object_extensions.dart';

import '../providers/patterns_sheet_controller_provider.dart';

TextEditingController usePatternsSheetSearch({
  required WidgetRef ref,
  required String initialText,
}) {
  return use(
    _PatternsSheetSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PatternsSheetSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PatternsSheetSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _PatternsSheetSearchHookState();
}

class _PatternsSheetSearchHookState extends HookState<TextEditingController, _PatternsSheetSearchHook> {
  late final TextEditingController _patternsSheetSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _patternsSheetSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _patternsSheetSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _patternsSheetSearchTextEditingController;
  }

  @override
  void didUpdateHook(_PatternsSheetSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _patternsSheetSearchTextEditingController.removeListener(
      listener,
    );
    _patternsSheetSearchTextEditingController.dispose();

    'patternsSheetSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          patternsSheetControllerProvider.notifier,
        )
        .updateSearchText(
          searchText: _patternsSheetSearchTextEditingController.text,
        );
  }
}
