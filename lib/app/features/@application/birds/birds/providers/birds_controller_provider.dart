import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../birds_controller.dart';
import '../ui/birds_ui_state.dart';

final birdsControllerProvider = NotifierProvider.autoDispose<BirdsController, BirdsUiState>(
  () {
    return BirdsController();
  },
);
