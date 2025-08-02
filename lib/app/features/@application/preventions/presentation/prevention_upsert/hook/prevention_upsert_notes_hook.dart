import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/prevention_upsert_controller_provider.dart';

TextEditingController usePreventionUpsertNotes({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PreventionUpsertNotesHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PreventionUpsertNotesHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PreventionUpsertNotesHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _PreventionUpsertNotesHookState();
}

class _PreventionUpsertNotesHookState extends HookState<TextEditingController, _PreventionUpsertNotesHook> {
  late final TextEditingController _preventionUpsertNotesTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _preventionUpsertNotesTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _preventionUpsertNotesTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _preventionUpsertNotesTextEditingController;
  }

  @override
  void didUpdateHook(_PreventionUpsertNotesHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _preventionUpsertNotesTextEditingController.removeListener(
      listener,
    );
    _preventionUpsertNotesTextEditingController.dispose();

    'preventionUpsertNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    var prevention = hook.ref
        .read(
          preventionUpsertControllerProvider,
        )
        .prevention;

    hook.ref
        .read(
          preventionUpsertControllerProvider.notifier,
        )
        .updatePrevention(
          value: prevention.copyWith(
            notes: _preventionUpsertNotesTextEditingController.text,
          ),
        );
  }
}
