import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import '../providers/diseases_upsert_controller_provider.dart';

TextEditingController useDiseaseUpsertTreatment({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _DiseaseUpsertTreatmentHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _DiseaseUpsertTreatmentHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _DiseaseUpsertTreatmentHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _DiseaseUpsertTreatmentHookState();
}

class _DiseaseUpsertTreatmentHookState extends HookState<TextEditingController, _DiseaseUpsertTreatmentHook> {
  late final TextEditingController _diseaseUpsertTreatmentTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _diseaseUpsertTreatmentTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _diseaseUpsertTreatmentTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _diseaseUpsertTreatmentTextEditingController;
  }

  @override
  void didUpdateHook(_DiseaseUpsertTreatmentHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _diseaseUpsertTreatmentTextEditingController.removeListener(
      listener,
    );
    _diseaseUpsertTreatmentTextEditingController.dispose();

    'diseaseUpsertNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          diseaseUpsertControllerProvider.notifier,
        )
        .updateTreatment(
          value: _diseaseUpsertTreatmentTextEditingController.text,
        );
  }
}
