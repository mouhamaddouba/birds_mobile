import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/prevention_upsert_controller_provider.dart';

TextEditingController usePreventionUpsertDosage({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PreventionUpsertDosageHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PreventionUpsertDosageHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PreventionUpsertDosageHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _PreventionUpsertDosageHookState();
}

class _PreventionUpsertDosageHookState extends HookState<TextEditingController, _PreventionUpsertDosageHook> {
  late final TextEditingController _preventionUpsertDosageTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _preventionUpsertDosageTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _preventionUpsertDosageTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _preventionUpsertDosageTextEditingController;
  }

  @override
  void didUpdateHook(_PreventionUpsertDosageHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _preventionUpsertDosageTextEditingController.removeListener(
      listener,
    );
    _preventionUpsertDosageTextEditingController.dispose();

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
            dosage: _preventionUpsertDosageTextEditingController.text,
          ),
        );
  }
}
