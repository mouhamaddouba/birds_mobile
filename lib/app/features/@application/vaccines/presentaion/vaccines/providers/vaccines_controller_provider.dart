import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../vaccines_controller.dart';
import '../ui/vaccines_ui_state.dart';

final vaccinesControllerProvider = NotifierProvider.autoDispose<VaccinesController, VaccinesUiState>(
  () {
    return VaccinesController();
  },
);
