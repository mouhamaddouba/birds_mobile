import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../spotlight_controller.dart';
import '../ui/spotlight_ui_state.dart';

final spotlightControllerProvider = NotifierProvider.autoDispose<SpotlightController, SpotlightUiState>(
  () {
    return SpotlightController();
  },
);
