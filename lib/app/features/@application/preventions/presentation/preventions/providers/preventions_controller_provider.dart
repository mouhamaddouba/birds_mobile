import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../preventions_controller.dart';
import '../ui/preventions_ui_state.dart';

final preventionsControllerProvider = NotifierProvider.autoDispose<PreventionsController, PreventionsUiState>(
  () {
    return PreventionsController();
  },
);
