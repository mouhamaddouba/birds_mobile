import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/colors_sheet_controller_provider.dart';

TextEditingController useColorsSheetSearch({
  required WidgetRef ref,
  required String initialText,
}) {
  return use(
    _ColorsSheetSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ColorsSheetSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ColorsSheetSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ColorsSheetSearchHookState();
}

class _ColorsSheetSearchHookState extends HookState<TextEditingController, _ColorsSheetSearchHook> {
  late final TextEditingController _colorsSheetSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _colorsSheetSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _colorsSheetSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _colorsSheetSearchTextEditingController;
  }

  @override
  void didUpdateHook(_ColorsSheetSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _colorsSheetSearchTextEditingController.removeListener(
      listener,
    );
    _colorsSheetSearchTextEditingController.dispose();

    'colorsSheetSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          colorsSheetControllerProvider.notifier,
        )
        .updateSearchText(
          searchText: _colorsSheetSearchTextEditingController.text,
        );
  }
}
