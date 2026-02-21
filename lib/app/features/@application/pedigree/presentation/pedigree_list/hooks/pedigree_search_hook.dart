import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController usePedigreeSearch({
  required WidgetRef ref,
  required String initialText,
}) {
  final controller = useTextEditingController(text: initialText);

  useEffect(() {
    void listener() {
      // Logic for debounced search could go here if needed,
      // but for now we follow the birds search pattern.
    }
    controller.addListener(listener);
    return () => controller.removeListener(listener);
  }, [controller]);

  return controller;
}
