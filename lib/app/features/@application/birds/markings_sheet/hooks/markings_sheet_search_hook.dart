import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/markings_sheet_controller_provider.dart';

TextEditingController useMarkingsSheetSearch({
  required WidgetRef ref,
  required String initialText,
}) {
  return use(
    _MarkingsSheetSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _MarkingsSheetSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _MarkingsSheetSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _MarkingsSheetSearchHookState();
}

class _MarkingsSheetSearchHookState extends HookState<TextEditingController, _MarkingsSheetSearchHook> {
  late final TextEditingController _markingsSheetSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _markingsSheetSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _markingsSheetSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _markingsSheetSearchTextEditingController;
  }

  @override
  void didUpdateHook(_MarkingsSheetSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _markingsSheetSearchTextEditingController.removeListener(
      listener,
    );
    _markingsSheetSearchTextEditingController.dispose();

    'markingsSheetSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          markingsSheetControllerProvider.notifier,
        )
        .updateSearchText(
          searchText: _markingsSheetSearchTextEditingController.text,
        );
  }
}
