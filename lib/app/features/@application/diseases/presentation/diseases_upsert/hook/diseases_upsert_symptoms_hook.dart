import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import '../providers/diseases_upsert_controller_provider.dart';

TextEditingController useDiseaseUpsertSymptoms({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _DiseaseUpsertSymptomsHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _DiseaseUpsertSymptomsHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _DiseaseUpsertSymptomsHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _DiseaseUpsertSymptomsHookState();
}

class _DiseaseUpsertSymptomsHookState extends HookState<TextEditingController, _DiseaseUpsertSymptomsHook> {
  late final TextEditingController _diseaseUpsertSymptomsTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _diseaseUpsertSymptomsTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _diseaseUpsertSymptomsTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _diseaseUpsertSymptomsTextEditingController;
  }

  @override
  void didUpdateHook(_DiseaseUpsertSymptomsHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _diseaseUpsertSymptomsTextEditingController.removeListener(
      listener,
    );
    _diseaseUpsertSymptomsTextEditingController.dispose();

    'diseaseUpsertNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          diseaseUpsertControllerProvider.notifier,
        )
        .updateSymptoms(
          value: _diseaseUpsertSymptomsTextEditingController.text,
        );
  }
}
