import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import '../providers/diseases_upsert_controller_provider.dart';

TextEditingController useDiseaseUpsertNotes({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _DiseaseUpsertNotesHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _DiseaseUpsertNotesHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _DiseaseUpsertNotesHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _DiseaseUpsertNotesHookState();
}

class _DiseaseUpsertNotesHookState extends HookState<TextEditingController, _DiseaseUpsertNotesHook> {
  late final TextEditingController _diseaseUpsertNotesTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _diseaseUpsertNotesTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _diseaseUpsertNotesTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _diseaseUpsertNotesTextEditingController;
  }

  @override
  void didUpdateHook(_DiseaseUpsertNotesHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _diseaseUpsertNotesTextEditingController.removeListener(
      listener,
    );
    _diseaseUpsertNotesTextEditingController.dispose();

    'diseaseUpsertNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          diseaseUpsertControllerProvider.notifier,
        )
        .updateNotes(
          value: _diseaseUpsertNotesTextEditingController.text,
        );
  }
}
