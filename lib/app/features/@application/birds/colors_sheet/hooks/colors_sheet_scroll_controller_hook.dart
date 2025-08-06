import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../providers/colors_sheet_controller_provider.dart';

ScrollController useColorsSheetScrollController({
  required WidgetRef ref,
  required Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onError,
}) {
  return use(
    _ColorsSheetScrollControllerHook(
      ref: ref,
      onFailure: onError,
    ),
  );
}

class _ColorsSheetScrollControllerHook extends Hook<ScrollController> {
  final WidgetRef ref;
  final Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onFailure;

  const _ColorsSheetScrollControllerHook({
    required this.ref,
    required this.onFailure,
  });

  @override
  HookState<ScrollController, Hook<ScrollController>> createState() => _ColorsSheetScrollControllerHookState();
}

class _ColorsSheetScrollControllerHookState extends HookState<ScrollController, _ColorsSheetScrollControllerHook> {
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
  void didUpdateHook(_ColorsSheetScrollControllerHook oldHook) {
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
            colorsSheetControllerProvider.notifier,
          )
          .getPage(
            onFailure: hook.onFailure,
          );
    }
  }
}
