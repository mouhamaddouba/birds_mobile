import 'package:flutter/material.dart';

abstract class AppFunctionUtils {
  static Future<void> afterViewReady({
    required void Function() callback,
  }) async {
    WidgetsBinding.instance.addPostFrameCallback(
      (Duration timeStamp) {
        callback.call();
      },
    );
  }

  static Future<void> delay({
    required void Function() callback,
    Duration duration = const Duration(
      seconds: 1,
    ),
  }) async =>
      Future.delayed(
        duration,
        callback,
      );
}
