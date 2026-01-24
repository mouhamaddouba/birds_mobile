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
}
