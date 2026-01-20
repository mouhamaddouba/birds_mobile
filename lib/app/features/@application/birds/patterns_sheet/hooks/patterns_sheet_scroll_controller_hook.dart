import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../providers/patterns_sheet_controller_provider.dart';

ScrollController usePatternsSheetScrollController({
  required WidgetRef ref,
  required Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onError,
}) {
  return use(
    _PatternsSheetScrollControllerHook(
      ref: ref,
      onFailure: onError,
    ),
  );
}

class _PatternsSheetScrollControllerHook extends Hook<ScrollController> {
  final WidgetRef ref;
  final Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onFailure;

  const _PatternsSheetScrollControllerHook({
    required this.ref,
    required this.onFailure,
  });

  @override
  HookState<ScrollController, Hook<ScrollController>> createState() => _PatternsSheetScrollControllerHookState();
}

class _PatternsSheetScrollControllerHookState extends HookState<ScrollController, _PatternsSheetScrollControllerHook> {
  late final ScrollController _scrollController;

  @override
  void initHook() {
    super.initHook();

    _scrollController = ScrollController();
    _scrollController.addListener(
      listener,
    );
  }

  @override
  ScrollController build(
    BuildContext context,
  ) {
    return _scrollController;
  }

  @override
  void didUpdateHook(_PatternsSheetScrollControllerHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _scrollController.removeListener(
      listener,
    );
    _scrollController.dispose();

    super.dispose();
  }

  void listener() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      hook.ref
          .read(
            patternsSheetControllerProvider.notifier,
          )
          .getPage(
            onFailure: hook.onFailure,
          );
    }
  }
}
